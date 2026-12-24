# Installation

## stow

	brew install stow
	cd ~/.jyny
	stow --no-folding --ignore=gituser --ignore=vimrc_with_vundle git vim tmux zsh htop zed claude gemini codex

`--no-folding` links individual files only, so tool state (e.g. `~/.codex/auth.json`) never lands in this repo.

If stow reports a conflict (e.g. `~/.codex/config.toml` or `~/.gemini/...` already exists as a regular file), back up or remove those files first; stow aborts the whole run on any conflict.

Each package can also be installed on its own, as below. Add `-n -v` to preview without changing anything, or use `-D` to unlink a package.

## git

	stow --no-folding --ignore=gituser git
	cp ~/.jyny/git/gituser ~/.gituser

## vim

	stow --no-folding --ignore=vimrc_with_vundle vim

## tmux

	stow --no-folding tmux

## zsh

	stow --no-folding zsh

## htop

	stow --no-folding htop

## zed

	stow --no-folding zed

## claude

	stow --no-folding claude

## gemini

	stow --no-folding gemini

## codex

	stow --no-folding codex

## vscode

### settings

	ln -s ~/.jyny/vscode/settings.json ~/Library/Application\ Support/Code/User/settings.json
	New-Item -ItemType SymbolicLink -Path "~/.jyny/vscode/settings.json" -Target "%APPDATA%\Code\User\settings.json"

### extensions

	code --list-extensions > ~/.jyny/vscode/extensions.list

	cat ~/.jyny/vscode/extensions.list | xargs -L 1 code --install-extension
	cat ~/.jyny/vscode/extensions.list | % { "code --install-extension $_" }
