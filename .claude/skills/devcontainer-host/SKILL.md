---
name: devcontainer-host
description: Use when running on the HOST, outside the SDK devcontainer (no /.dockerenv, cwd not under /workspaces), and about to run anything in the container (a build, a check script), when host git fails with "insufficient permission for adding an object to repository database" or another permission error under .git, when files in the checkout are owned by root, or when adb or a serial port fails in the container. Inside the container, use devcontainer instead; its "Why not root" section has the background.
---

# The SDK devcontainer, from the host

The container bind-mounts this checkout at `/workspaces/luckfox-pico-sdk`
and runs as `dev`, remapped to your uid/gid at start-up, so files it creates
belong to you. Background: the devcontainer skill, "Why not root".

## Starting the workspace without VS Code

From the SDK root, look for its running container:

```bash
docker ps --filter "label=devcontainer.local_folder=$PWD" --format '{{.ID}}'
```

Reuse a single running container. If several match, ask which one to use.
If none is running, start the workspace yourself with the Dev Container
CLI. Check for it on the host first:

```bash
command -v devcontainer
```

If the command is missing or broken, check `~/.local/bin/devcontainer`
and the VS Code Dev Containers extension's Linux launcher at
`~/.config/Code/User/globalStorage/ms-vscode-remote.remote-containers/cli-bin/devcontainer`.
Verify the executable with `--version`. If it is outside `PATH`, use its
full path in the commands below. If no working CLI turns up, ask the
user for its location or permission to install `@devcontainers/cli`.

```bash
devcontainer up --workspace-folder .
```

This starts a stopped container or creates one from
`.devcontainer/devcontainer.json` and runs the workspace setup commands.
Check the result before continuing. Leave rebuilding or replacing an
existing container to the user.

## Running commands in the container

The CLI uses the configured remote user and workspace directory:

```bash
devcontainer exec --workspace-folder . id -un
devcontainer exec --workspace-folder . project/app/motionsense/ms status
```

Expect `dev` from `id -un`. For a running container you can also use the
ID from `docker ps` above, including when the CLI is unavailable.

`docker exec` defaults to the image's user, root, not `remoteUser`. Always
pass the user:

```bash
docker exec -u dev -w /workspaces/luckfox-pico-sdk <id> ./build.sh
```

Run git on the host; it needs nothing from the container.

## What the container keeps on the host

`~/.MotionSense-identity/` holds `claude`, `codex` and `gh`, bind-mounted
into the container: the logins and the two agents' conversations, apart from
the host's own, so that a rebuild keeps them. Codex's program is in
`codex/packages` as well, because its installer puts program and login under
one folder: about 500 MB a release, with the previous release kept.

Removing the container or its image leaves the folder as it is. When the
user no longer wants Codex in the container, or asks where the space went,
say so and give them the command; the folder is theirs to delete:

```bash
rm -rf ~/.MotionSense-identity/codex/packages
```

The next start of the container installs the program again, since it
installs what is missing. The rest of the folder is the
logins and the conversations.

## Root-owned files

A container from before the switch to `dev` (`id -u` is 0 inside) writes
root-owned files into the checkout, including `.git` objects; host git then
fails. Fix: rebuild the container, then hand the files back. List them, and
ask the user to run the `chown`, since it needs `sudo`:

```bash
find . -user root
sudo chown -R "$(id -un):$(id -gn)" .
```

Narrow the path when only `.git` is affected; a whole-tree `chown` also
hands back build output, which is slow.

Repos that were given `core.sharedRepository=group` as an earlier
workaround keep working; the setting is harmless and need not be undone.

## adb or serial fails in the container

`/dev` is the host's, so device nodes keep the host's group ids. `dev` is in
`plugdev` (46) and `dialout` (20). Compare with the host:

```bash
getent group plugdev dialout
ls -l /dev/ttyUSB* /dev/bus/usb/*/*
```

A mismatch, or a node owned by another group, needs a udev rule or group
change on the host, which is the user's to make.
