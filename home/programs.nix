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
}
