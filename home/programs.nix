{ ... }:
{
  stylix.targets.firefox.profileNames = [ "default" ];

  programs.firefox = {
    enable = true;
    profiles.default = {
      settings = {
        "browser.fullscreen.autohide" = false;
      };
    };
  };

  programs.vesktop.enable = true;

  programs.sioyek = {
    enable = true;
    config = {
      "should_launch_new_window" = "1";
      "default_dark_mode" = "1";
    };
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.hyprpanel = {
    enable = true;
    systemd.enable = false;
    settings = {
      bar.layouts = {
        "*" = {
          left = [ "dashboard" "cpu" "ram" "workspaces" "windowtitle" ];
          middle = [ "clock" ];
          right = [ "custom/recording" "volume" "network" "bluetooth" "systray" "cputemp" "battery" "notifications" ];
        };
      };
      bar.launcher.autoDetectIcon = true;
      bar.workspaces.show_icons = false;
      menus.clock = {
        time = {
          military = false;
          hideSeconds = true;
        };
        weather.enabled = false;
      };
      menus.dashboard.directories.enabled = false;
      menus.dashboard.stats.enable_gpu = false;
      theme.bar.floating = true;
      theme.bar.transparent = true;
      theme.bar.buttons.enableBorders = true;
      theme.bar.scaling = 85;
      theme.font = {
        name = "JetBrainsMono Nerd Font";
        size = "1.0rem";
      };
    };
  };

  xdg.configFile."hyprpanel/modules.json".text = builtins.toJSON {
    "custom/recording" = {
      icon = "󰑊";
      label = "{text}";
      tooltip = "{tooltip}";
      execute = "bash $HOME/.config/hypr/recording-status.sh";
      interval = 1000;
      hideOnEmpty = true;
      actions = {
        onLeftClick = "bash $HOME/.config/hypr/screen-record.sh stop";
      };
    };
  };
}
