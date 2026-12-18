# NixOS development environment

Start with NixOS-WSL: https://github.com/nix-community/NixOS-WSL

Keep the distribution's generated /etc/nixos/configuration.nix, including its
WSL settings, default user and system.stateVersion. Do not replace it with
the module in this repository.

## Bootstrap

Inside NixOS-WSL:

```sh
nix-shell -p git
git clone -b nix https://github.com/quangannhat/dotfiles.git ~/dotfiles
sudo cp ~/dotfiles/nix/configuration.nix /etc/nixos/dotfiles.nix
sudoedit /etc/nixos/configuration.nix
```

Add `./dotfiles.nix` to the existing imports list (or create an imports list
if none exists). Then:

```sh
sudo nixos-rebuild build
sudo nixos-rebuild switch
```

Verify git, nvim, tmux and rg are available.

After editing the repository module, copy it again before rebuilding.
To roll back an activated system generation, use
`sudo nixos-rebuild switch --rollback`.

## Next steps

- Migrate existing tmux configuration.
- Add development tools only as needed.
- Introduce flakes for pinned inputs when ready.
- Consider Home Manager when user-level configuration becomes repetitive.

This initial module has not been built or tested on NixOS-WSL.

## Neovim configuration

Run as your regular user after rebuilding:

```sh
bash ~/dotfiles/nix/setup-nvim.sh
```

This clones the april_2026 branch of the separate nvim repository and checks
out a pinned revision. Existing configuration is never overwritten.
Plugin installation and external tools are not yet managed by Nix.
Review machine-specific paths and embedded database credentials in the
upstream configuration before use. Neovim startup has not been tested.
