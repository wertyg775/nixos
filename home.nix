{ pkgs, ... }:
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
  	  	"inode/directory" = "yazi.desktop";
  	};
  };
}
