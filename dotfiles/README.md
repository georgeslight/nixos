# dotfiles

GNU Stow repository stored inside the NixOS config repo at
`~/nixos_test/dotfiles`. Each top-level directory is a stow package that
mirrors `$HOME`. If the repo moves, restow from the new path.

## Apply

```sh
stow --dir="$HOME/nixos_test/dotfiles" --target="$HOME" --restow \
  ai bat btop ghostty git gtk hypr kitty k9s lazygit librewolf misc niri nvim systemd tmux yazi zed zsh
systemctl --user daemon-reload
```

## Remove

```sh
stow --dir="$HOME/nixos_test/dotfiles" --target="$HOME" --delete \
  ai bat btop ghostty git gtk hypr kitty k9s lazygit librewolf misc niri nvim systemd tmux yazi zed zsh
```

## Migrating from home-manager

Stow refuses to overwrite existing files/symlinks. Remove the old
home-manager links first, then restow:

```sh
find "$HOME" -maxdepth 6 -type l \
  \( -lname '/nix/store/*home-manager-files*' -o -lname '/nix/store/*-hm_*' \) \
  -delete
stow --dir="$HOME/nixos_test/dotfiles" --target="$HOME" --restow \
  ai bat btop ghostty git gtk hypr kitty k9s lazygit librewolf misc niri nvim systemd tmux yazi zed zsh
systemctl --user daemon-reload
systemctl --user enable --now dms.service dcal.service dms-dnd-audio-mute.service
```
