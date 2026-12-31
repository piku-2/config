# config

## Description

tmux と Neovim の設定ファイル

## Structure

```text
.
├── nvim/   # ~/.config/nvim
└── tmux/   # ~/.config/tmux

```
## Setup

```sh

git clone https://github.com/piku-2/config.git ~/config
cd ~/config

mkdir -p ~/.config
ln -sfn "$PWD/tmux" "$HOME/.config/tmux"
ln -sfn "$PWD/nvim" "$HOME/.config/nvim"

```

> 既存の `~/.config/tmux` や `~/.config/nvim` がある場合は、事前に退避（`mv` 等）してから実行してください。

## Update

シンボリックリンクで参照しているため、`git pull` するだけで反映されます。

```sh
cd ~/config
git pull

```

