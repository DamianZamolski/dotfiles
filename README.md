# dotfiles

Personal configuration for Arch Linux + Hyprland.

## Layout

| Dir          | Contents                                   | Target           |
|--------------|--------------------------------------------|------------------|
| `quickshell` | Quickshell panel (`shell.qml`)             | `~/.config/quickshell` |
| `hypr`       | Hyprland config                            | `~/.config/hypr` |
| `nvim`       | Neovim config                              | `~/.config/nvim` |
| `zsh`        | Zsh sources; generates `~/.zshrc`          | `~/.zshrc`       |
| `git`        | Git config                                 | `~/.config/git`  |
| `x`          | `.xinitrc`                                 | `~/.xinitrc`     |
| `bin`        | Scripts                                    | `/usr/bin/*` (sudo symlinks) |
| `dwm`        | Patched suckless dwm (build from source)   | `/usr/local/bin/dwm` |

## Install

```sh
git clone git@github.com:DamianZamolski/dotfiles.git ~/dz/dotfiles
cd ~/dz/dotfiles
make         # link all + build/install dwm + install bin scripts
```

Or piecemeal:

```sh
make link    # config symlinks only
make bin     # /usr/bin symlinks (sudo)
make dwm     # build + install dwm (sudo)
make format  # qmlformat + stylua
```

Symlink target collisions with real files/dirs abort (safe). Existing symlinks are replaced.
