{ ... }:
{
  stylix.targets.firefox.profileNames = [ "default" ];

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
}
