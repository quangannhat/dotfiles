{ pkgs, ... }:

{
  # Import this module from the NixOS-WSL generated configuration.
  environment.systemPackages = with pkgs; [
    git
    neovim
    tmux
    ripgrep
    curl
  ];

  programs.bash.enableCompletion = true;
}
