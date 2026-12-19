# AGENTS.md

本仓库是 GeoDaoyu 的 macOS dotfiles。每个顶层目录是一个 GNU Stow 包，`$HOME` 下的配置是指向这里的软链；改动都在本仓库里做，保存即生效。

## 包与部署

| 包 | 链接到 |
| --- | --- |
| `fish` | `~/.config/fish/config.fish` |
| `git` | `~/.gitconfig`、`~/.gitconfig-github`、`~/.gitconfig-gitlab` |
| `nvim` | `~/.config/nvim` |
| `starship` | `~/.config/starship.toml` |
| `ghostty` | `~/.config/ghostty` |

部署和同步在仓库根目录执行：

```sh
stow --ignore='\.DS_Store' fish git nvim starship ghostty
```

- 新机器把仓库 clone 到 `~/dotfiles` 并装好 stow；软链是相对路径，换位置会断。
- `--ignore='\.DS_Store'` 每次都带：包目录里的 `.DS_Store` 会和 `$HOME` 下的同名文件冲突，让 stow 整体中止。
- 加 `-n` 预览、`-D` 解除；目标已有同名真实文件时 stow 报冲突，确认要接管就用 `--adopt`，随后检查 `git status` 的差异。
- 新增配置文件按包内 `$HOME` 相对路径放置，再重新执行上面的命令。

## 修改流程

1. 在仓库内编辑对应包的文件；live 路径应当是指向仓库的软链（`ls -l` 可确认），不是就先 stow。新增或删除文件后重新 stow。
2. 按包验证，所有命令零退出且无报错：

| 包 | 验证命令 |
| --- | --- |
| `fish` | `fish -n fish/.config/fish/config.fish` |
| `nvim` | `nvim --headless +qa` |
| `git` | `git config --file git/.gitconfig --list` |
| `starship` | `starship prompt >/dev/null` |
| `ghostty` | `ghostty +validate-config` |

   仓库没有测试套件，这张表就是门槛；`nvim --headless +qa` 加载的是 live 配置。
3. 用 `git diff` 复核后提交。提交信息用 Conventional Commits，英文、小写开头：`feat:`、`fix:`、`chore:`、`docs:`、`refactor:`、`revert:`。

## 约定

- Neovim 基于 LazyVim，个人插件在 `nvim/.config/nvim/lua/plugins/`。`lazy-lock.json` 由 `:Lazy sync` 或 `:Lazy update` 更新后随提交，消息用 `chore: update lazy-lock.json`；手改会在下次更新时被覆盖。
- `git/.gitconfig` 让 `https://github.com` 走本地代理 `http://127.0.0.1:7897`；代理没启动时 clone/fetch/push 会失败，保留这段配置。
- fish 只跟踪 `~/.config/fish/config.fish`；fisher 插件、`fish_variables`、completions 和 functions 都在 `$HOME` 下，不入库。
