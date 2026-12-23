# dotfiles

GNU Stow repository stored inside the NixOS config repo at
`~/nixos/dotfiles`. Each top-level directory is a stow package that
mirrors `$HOME`. If the repo moves, restow from the new path.

## Apply

```sh
(cd "$HOME/nixos/dotfiles" && stow --target="$HOME" --restow */)
systemctl --user daemon-reload
```

## Remove

```sh
(cd "$HOME/nixos/dotfiles" && stow --target="$HOME" --delete */)
```

## Migrating from home-manager

Stow refuses to overwrite existing files/symlinks. Remove the old
home-manager links first, then restow:

```sh
find "$HOME" -maxdepth 6 -type l \
  \( -lname '/nix/store/*home-manager-files*' -o -lname '/nix/store/*-hm_*' \) \
  -delete
(cd "$HOME/nixos/dotfiles" && stow --target="$HOME" --restow */)
systemctl --user daemon-reload
systemctl --user enable --now dms.service dcal.service dms-dnd-audio-mute.service
```
