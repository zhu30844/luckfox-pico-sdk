# Notes for coding agents

English | [简体中文](AGENTS_cn.md)

Last edited: 2026-12-18

Rules for an AI agent working in this SDK fork. `CLAUDE.md` imports this
file, so every tool reads the same text. The skills are kept once too, in
`.claude/skills/`. Codex looks for them in `.agents/skills`, which holds a
link to each, and one to the application's `path-references`: Codex
started here does not look into the submodule. A new skill gets its link
in the same change.

## Where you are

- A fork of the Luckfox Pico SDK. Ours in it: the board configuration under
  `project/cfg/BoardConfig_MotionSense_Pro_Max/`, a device tree, a buildroot
  defconfig, `.devcontainer/`, and the application as a submodule at
  `project/app/motionsense`. The [README](README.md) lists them.
- Most work is in the submodule. It has an `AGENTS.md` of its own; read it
  as well. Its rules on writing things down, on comments and on pull
  requests hold here too, and its `docs/` is where what is known about the
  product is written.
- Everything else is the vendor's. Change a vendor file only when a switch
  cannot be declared in ours, and add the file to the list of such changes
  in the application's build documents.

## Pull requests

- `gh` in this checkout takes upstream as its default repository. Pass
  `--repo zhu30844/luckfox-pico-sdk` to every `gh` command that touches a
  pull request, or it lands on Luckfox's repository.
- Write "upstream pull request N" in plain words. The form `owner/repo#N`,
  or a link, puts a reference to ours on upstream's page.
- A patch from upstream comes over unchanged: fetch `pull/N/head` from
  upstream, `git cherry-pick -x` it, open a pull request on the fork and
  merge it with `--rebase`, so its author stays the author. A fix of ours
  is a later commit. Our own pull requests are squashed.
- When the application's `main` moves, a pull request here moves the
  submodule to it. Mentions of the application's files in this repository
  follow in the same one.
- Do not merge unless the person you work for says so.

## Building and the board

- Builds run in the devcontainer, as its user `dev`. The skills
  `devcontainer` and `devcontainer-host` in `.claude/skills/` say how, from
  inside and from the host.
- Run adb only inside the container. An adb command on the host starts a
  server there, which takes the board from the one in the container, and
  the two versions cannot share a server. If one is running on the host,
  stop it with `adb kill-server`.
- What to type to build, flash, connect to a board and update one is in the
  application's `docs/manual/`.
