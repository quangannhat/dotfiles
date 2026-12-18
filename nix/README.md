# NixOS-WSL development environment

Keep the generated NixOS-WSL system configuration, including WSL settings
and system.stateVersion. Install from https://github.com/nix-community/NixOS-WSL.

## System bootstrap

```sh
nix-shell -p git
git clone -b nix https://github.com/quangannhat/dotfiles.git ~/dotfiles
sudo cp ~/dotfiles/nix/configuration.nix /etc/nixos/dotfiles.nix
sudoedit /etc/nixos/configuration.nix
```

Add ./dotfiles.nix to the existing imports list, then run:

```sh
sudo nixos-rebuild build
sudo nixos-rebuild switch
```

## User environment

The standalone Home Manager flake assumes x86_64 Linux and the user quangan
(/home/quangan). Adjust home.nix and the output name in flake.nix if needed.

Back up any existing ~/.config/nvim before activation. Review the upstream
Neovim configuration for embedded database credentials and machine-specific
paths before building: Nix store contents are generally world-readable.

```sh
cd ~/dotfiles/nix
nix flake lock
nix run .#homeConfigurations.quangan.activationPackage
```

Commit the generated flake.lock to pin all inputs. Subsequent changes can be
activated with `home-manager switch --flake .#quangan`.

Neovim nightly is managed by Home Manager, with the existing Lua configuration
pinned to the april_2026 branch revision. vim.pack remains responsible for
plugins; its lockfile is seeded if available and kept writable. Mason and
other external plugin dependencies may need additional Nix packages or
compatibility work.

Neither the flake nor Neovim startup has been tested yet.
