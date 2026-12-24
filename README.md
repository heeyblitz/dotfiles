# dotfiles

My macOS setup for web and mobile development, managed with [chezmoi](https://www.chezmoi.io).

- **Editor:** Doom Emacs with Vim keys, set up for TypeScript, ESLint, Prettier, Biome and Tailwind CSS. A Neovim (NvChad) config is included too.
- **Shell:** zsh and bash with shared aliases and a minimal prompt inspired by [bashbunni](https://github.com/bashbunni/dotfiles).
- **Terminals:** Ghostty and kitty, both with Catppuccin Mocha and Terminess Nerd Font, plus tmux.
- **Tools:** lazygit, Karabiner-Elements and a Brewfile with my packages and apps.

Secrets are kept out of this repo.

## Install

These files replace existing ones, so back up your own config and review the diff first.

```sh
brew install chezmoi
chezmoi init https://github.com/heeyblitz/dotfiles.git
chezmoi diff
chezmoi apply
brew bundle --file=~/.Brewfile
```

Doom Emacs itself is installed separately:

```sh
git clone --depth 1 https://github.com/doomemacs/doomemacs ~/.config/emacs
~/.config/emacs/bin/doom install
```

## Daily use

```sh
chezmoi re-add      # save and commit changes to tracked files
chezmoi add <file>  # track a new file
chezmoi git push    # publish
```
