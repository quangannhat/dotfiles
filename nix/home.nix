{ pkgs, inputs, lib, ... }:

{
  home.username = "quangan";
  home.homeDirectory = "/home/quangan";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;

  programs.neovim = {
    enable = true;
    package = inputs.neovim-nightly-overlay.packages.${pkgs.stdenv.hostPlatform.system}.default;
    withPython3 = true;
    withRuby = true;
    initLua = builtins.readFile (inputs.nvim-config + "/init.lua");
  };

  home.packages = with pkgs; [
    git ripgrep fd fzf nodejs gcc gnumake unzip curl
  ];

  # Keep the config directory writable for vim.pack's lockfile.
  # Home Manager owns the remaining upstream configuration files.
  xdg.configFile = lib.mapAttrs' (name: _: {
    name = "nvim/${name}";
    value = {
      source = inputs.nvim-config + "/${name}";
      recursive = builtins.readDir inputs.nvim-config != {} &&
        (builtins.readDir inputs.nvim-config).${name} == "directory";
    };
  }) (lib.filterAttrs (name: _: !(builtins.elem name [
    "init.lua" "nvim-pack-lock.json" "lazy-lock.json" ".git" ".github"
  ])) (builtins.readDir inputs.nvim-config));

  home.activation.seedNvimLock = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    target="${"$"}{XDG_CONFIG_HOME:-$HOME/.config}/nvim/nvim-pack-lock.json"
    if [ -f "${inputs.nvim-config}/nvim-pack-lock.json" ] && [ ! -e "$target" ] && [ ! -L "$target" ]; then
      run mkdir -p "$(dirname "$target")"
      run install -m 644 "${inputs.nvim-config}/nvim-pack-lock.json" "$target"
    fi
  '';
}
