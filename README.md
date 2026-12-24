# Welcome to my dotfiles!

This is my macOS setup for web and mobile development. Everything is managed
with [chezmoi][chezmoi], which copies the files in this repo to the right place
in the home directory. Secrets are kept out of this repo.

The format of this README, the prompt and some of the aliases are inspired by
[bashbunni's dotfiles][bashbunni].

## chezmoi

Easiest path to track a config:

1. `chezmoi add ~/.config/ghostty/config` (or whatever file you want to track)
2. Edit the file in its usual place
3. `chezmoi re-add` to save the changes
4. `chezmoi git push` to publish them

chezmoi stores `.zshrc` as `dot_zshrc`, and so on:

```sh
├── dot_Brewfile
├── dot_bashrc
├── dot_gitconfig
├── dot_zshrc
├── dot_claude
│   ├── CLAUDE.md
│   ├── settings.json
│   ├── hooks
│   └── skills
└── dot_config
    ├── doom
    ├── ghostty
    ├── herdr
    ├── kitty
    ├── lazygit
    ├── nvim
    ├── opencode
    ├── private_git
    ├── private_karabiner
    ├── shell
    │   ├── aliases.sh
    │   ├── banner
    │   ├── env.sh
    │   └── pomodoro.sh
    ├── tmux
    └── workmux
```

I have `autoCommit` turned on in `~/.config/chezmoi/chezmoi.toml`, so `add` and
`re-add` also create the commit. That file is not part of this repo:

```toml
[add]
    secrets = "error"    # refuse to add files that contain secrets

[git]
    autoCommit = true
    autoPush = false
```

### Installing on a fresh machine

1. Install [Homebrew][homebrew], then chezmoi: `brew install chezmoi`
2. Clone the repo: `chezmoi init https://github.com/heeyblitz/dotfiles.git`
3. Review what would change: `chezmoi diff`
4. Copy the files: `chezmoi apply`
5. Install the packages and apps: `brew bundle --file=~/.Brewfile`

> [!WARNING]
> `chezmoi apply` replaces your existing files with the ones from this repo.
> Back up your own config first. You should also change the name and email in
> `~/.gitconfig`.

## Terminals

I use two terminals, [Ghostty][ghostty] and [kitty][kitty]. Both have the same
look: Catppuccin Mocha, Terminess Nerd Font and a blurred background.

They are not in the Brewfile yet, so install them separately:

```sh
brew install --cask ghostty kitty
```

Ghostty needs a full restart to pick up transparency changes.

## Shell

zsh and bash share the files in `~/.config/shell`. Some commands I use a lot:

- `e` opens Emacs in the terminal and `em` opens it in a window
- `fz` finds files with a preview and opens them in Emacs
- `ta <name>` attaches to a tmux session, or creates it
- `wm` is short for `workmux`
- `pom` starts a pomodoro timer

Credentials go in `~/.secrets.sh`. The shell loads it if it exists, and chezmoi
ignores it.

## Doom Emacs

My main editor, with Vim keys and support for TypeScript, GraphQL, JSON, YAML,
HTML and CSS.

1. Clone Doom: `git clone --depth 1 https://github.com/doomemacs/doomemacs ~/.config/emacs`
2. Install it: `~/.config/emacs/bin/doom install`
3. After changing `init.el` or `packages.el`, run `doom sync`

## Neovim

A [NvChad][nvchad] config that I keep as a second editor.

1. If you have an existing Neovim config, back up `~/.config/nvim`
2. Run `nvim`. lazy.nvim installs itself and all the plugins the first time

## Tmux

1. [Install tpm][tpm] in `~/.tmux/plugins/tpm`
2. Run tmux
3. Install the plugins with `prefix + I` (capital i)

The prefix is `Ctrl+s`. These are the keys I changed:

- `prefix + v` splits side by side and `prefix + s` splits top and bottom
- `prefix + h/j/k/l` moves between panes and `prefix + H/L` between windows
- `prefix + a` toggles the workmux sidebar
- `prefix + R` reloads the config
- `prefix + c` closes the pane. Careful, in stock tmux it opens a new window!

## AI agents

I run [Claude Code][claude] and [OpenCode][opencode] in the terminal.
[workmux][workmux] gives each agent its own git worktree and tmux window, with
Emacs on the left, the agent on the right and a free shell below Emacs.

They are not in the Brewfile yet, except for Claude Code:

```sh
brew install raine/workmux/workmux opencode herdr
```

> [!NOTE]
> The herdr hook in `~/.claude/settings.json` uses an absolute path. Change it
> if your username is not `heeyblitz`.

[bashbunni]: https://github.com/bashbunni/dotfiles
[chezmoi]: https://www.chezmoi.io
[claude]: https://claude.com/claude-code
[ghostty]: https://ghostty.org
[homebrew]: https://brew.sh
[kitty]: https://sw.kovidgoyal.net/kitty/
[nvchad]: https://nvchad.com
[opencode]: https://opencode.ai
[tpm]: https://github.com/tmux-plugins/tpm#installation
[workmux]: https://github.com/raine/workmux
