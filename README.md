# config

## Description

クロス環境向け CLI 設定ファイル（tmux, Neovim, Bash, Starship）。
42 Tokyo・自宅サーバー（水槽）・Omarchy で共通して利用します。

## Structure

```text
.
├── bash/      # ~/.bashrc, ~/.bash_profile (GNU Stow)
├── nvim/      # ~/.config/nvim
├── starship/  # ~/.config/starship.toml (GNU Stow)
└── tmux/      # ~/.config/tmux
```

## Dependencies

### Starship

```sh
# Arch Linux / Omarchy
sudo pacman -S starship

# Debian / Ubuntu / その他（公式インストーラー）
curl -sS https://starship.rs/install.sh | sh
```

### GNU Stow（bash / starship のリンク管理用）

```sh
# Arch Linux / Omarchy
sudo pacman -S stow

# Debian / Ubuntu
sudo apt install stow
```

## Setup

```sh
git clone https://github.com/piku-2/config.git ~/config
cd ~/config

# tmux / nvim
mkdir -p ~/.config
ln -sfn "$PWD/tmux" "$HOME/.config/tmux"
ln -sfn "$PWD/nvim" "$HOME/.config/nvim"

# bash / starship (GNU Stow)
stow --no-folding -t ~ bash starship
```

> 既存の `~/.config/tmux` や `~/.config/nvim`、`~/.bashrc`、`~/.bash_profile`、`~/.config/starship.toml` がある場合は、事前に退避（`mv` 等）してから実行してください。

> `bash/.bashrc` は `/usr/share/omarchy/default/bash/env-bootstrap` と `rc` の存在チェックを行っているため、Omarchy 以外の環境（42 Tokyo・自宅サーバー）でもエラーなく起動し、`starship` がインストールされていれば自動で初期化されます。

## Update

シンボリックリンクで参照しているため、`git pull` するだけで反映されます。

```sh
cd ~/config
git pull

```

