{ pkgs, inputs, ... }:
{
  home.username = "danish";
  home.homeDirectory = "/home/danish";
  home.stateVersion = "26.05";

  gtk.enable = true;

  home.pointerCursor = {
  	enable = true;
  	name = "catppuccin-mocha-dark-cursors";
  	package = pkgs.catppuccin-cursors.mochaDark;
  	size = 24;
  	gtk.enable = true;
  	dotIcons.enable = true;
  	hyprcursor.enable = true;
  };
  
  programs.vicinae = {
    enable = true;

    systemd = {
      enable = true;
      autoStart = true;
      target = "graphical-session.target";
      environment.USE_LAYER_SHELL = 1;
    };

    settings = {
      close_on_focus_loss = true;
      pop_to_root_on_close = true;
      launcher_window.layer_shell.enabled = true;
    };
  };

  programs.firefox = {
  	enable = true;
  	profiles.default = {
		settings = {
  		"browser.fullscreen.autohide" = false;
	  };
  	};
  };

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
      grim
      slurp
      wl-clipboard
      yazi
      nautilus
      kdePackages.dolphin
      kdePackages.konsole
      fastfetch
      btop
      networkmanagerapplet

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
    ])
    ++ (with inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}; [
      antigravity-cli
      pi
    ]);

  xdg.desktopEntries.yazi = {
  	  name = "Yazi";
  	  exec = "kitty --class yazi -e yazi %f";
  	  terminal = false;
  	  mimeType = [ "inode/directory" ];
  	  categories = [ "System" "FileManager" "Utility" ];
    };
  xdg.mimeApps = {
  	  enable = true;
  	  defaultApplications = {
  	  	"inode/directory" = "org.kde.dolphin.desktop";
  	};
  };
}
