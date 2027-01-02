{ ... }:
{
  xdg.configFile = {
    "btop" = {
      source = ../config/btop;
      recursive = true;
    };
    "hypr" = {
      source = ../config/hypr;
      recursive = true;
    };
    "kitty" = {
      source = ../config/kitty;
      recursive = true;
    };
    "rofi" = {
      source = ../config/rofi;
      recursive = true;
    };
    "waybar" = {
      source = ../config/waybar;
      recursive = true;
    };
  };
}
