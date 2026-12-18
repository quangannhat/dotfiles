{ pkgs, ... }:

{
  # Import this module from the NixOS-WSL generated configuration.
  environment.systemPackages = with pkgs; [
    git
    tmux
    ripgrep
    curl
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  programs.bash.enableCompletion = true;
}
