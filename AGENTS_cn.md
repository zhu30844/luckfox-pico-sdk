# 给编码代理的说明

[English](AGENTS.md) | 简体中文

最后编辑：2026-12-18

AI 代理在这个 SDK fork 里干活要守的规矩。`CLAUDE.md` 引入的是英文那份，所以各家工具读到的是同一份文字。技能也只存一份，在 `.claude/skills/` 里。Codex 到 `.agents/skills` 里找技能，那里给每个技能放了一个链接，另有一个指向应用的 `path-references`：从这里启动的 Codex 不会进 submodule 里去找。新增技能时，在同一个改动里加上它的链接。

## 你在哪里

- 这是 Luckfox Pico SDK 的一个 fork。里面属于我们的：`project/cfg/BoardConfig_MotionSense_Pro_Max/` 下的板级配置、一份设备树、一份 buildroot defconfig、`.devcontainer/`，以及作为 submodule 放在 `project/app/motionsense` 的应用。[README](README_CN.md) 里有清单。
- 大部分工作在 submodule 里。它有自己的 `AGENTS.md`，也要读。它关于把东西写下来、注释和 pull request 的规矩在这里同样适用；关于产品已经知道的东西写在它的 `docs/` 里。
- 其余都是厂商的。只有当一个开关没法在我们自己的文件里声明时才改厂商文件，并且把这个文件加进应用的构建文档里那份清单。

## Pull request

- 在这个检出目录里，`gh` 默认的仓库是上游。凡是碰 pull request 的 `gh` 命令都要带 `--repo zhu30844/luckfox-pico-sdk`，否则会开到 Luckfox 的仓库上。
- 提到上游的 pull request 时用大白话写“upstream pull request N”。`owner/repo#N` 这种写法或者链接，会在上游的页面上留下一条指向我们的引用。
- 上游的补丁原样搬过来：从上游 fetch `pull/N/head`，`git cherry-pick -x`，在 fork 上开 pull request，用 `--rebase` 合并，这样原作者仍然是作者。我们自己的修正放在后面单独的提交里。我们自己的 pull request 用 squash。
- 应用的 `main` 动了之后，由这里的一个 pull request 把 submodule 挪过去。本仓库里提到应用文件的地方，在同一个 pull request 里跟着改。
- 和你一起干活的人没说合并，就不要合并。

## 构建和板子

- 构建在 devcontainer 里以它的用户 `dev` 运行。从容器里和从主机上分别怎么做，见 `.claude/skills/` 里的 `devcontainer` 和 `devcontainer-host` 两个技能。
- adb 只在容器里运行。在主机上敲一条 adb 命令会在主机上起一个 server，它会把板子从容器里的那个手上抢走，而两边的版本不同，没法共用一个 server。主机上已经有一个在跑的话，用 `adb kill-server` 停掉它。
- 构建、烧录、连接板子、升级板子要敲的命令，在应用的 `docs/manual/` 里。
