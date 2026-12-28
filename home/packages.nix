{ pkgs, inputs, ... }:
{
  home.packages =
    (with pkgs; [
      # Hyprland setup
      kitty
      rofi
      waybar
      awww
      dunst
      hyprlock
      hyprlauncher
      hypridle
      brightnessctl
      grim
      slurp
      satty
      wl-clipboard
      yazi
      nautilus
      kdePackages.dolphin
      kdePackages.konsole
      kdePackages.qt6ct
      kdePackages.qtstyleplugin-kvantum
      (catppuccin-kvantum.override {
        accent = "blue";
        variant = "macchiato";
      })
      papirus-icon-theme
      fastfetch
      btop
      networkmanagerapplet
      nwg-displays

      # Screen record
      wf-recorder

      # Random
      imagemagick

      # Dev setup
      fd
      ripgrep
      unzip
      _7zz
      fzf
      jq
      tree
      gcc
      gh
      stow
      python3
      nil
      inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.uv
    ])
    ++ (with inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}; [
      antigravity-cli
      pi
    ]);
}
