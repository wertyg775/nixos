{ config, ... }:
let
  c = config.lib.stylix.colors;
in
{
  # Official Ember palette for Kitty (with Stylix base16 tokens)
  xdg.configFile."kitty/theme.conf".text = ''
    foreground              #${c.base05}
    background              #${c.base00}
    selection_foreground    #${c.base05}
    selection_background    #${c.base02}

    cursor                  #${c.base0D}
    cursor_text_color       #${c.base00}
    url_color               #${c.base0D}

    active_border_color     #${c.base0D}
    inactive_border_color   #${c.base02}
    bell_border_color       #${c.base0A}

    wayland_titlebar_color  system
    macos_titlebar_color    system

    active_tab_foreground   #${c.base00}
    active_tab_background   #${c.base0D}
    inactive_tab_foreground #${c.base04}
    inactive_tab_background #${c.base01}
    tab_bar_background      #${c.base00}

    mark1_foreground        #${c.base00}
    mark1_background        #${c.base0D}
    mark2_foreground        #${c.base00}
    mark2_background        #${c.base0A}
    mark3_foreground        #${c.base00}
    mark3_background        #${c.base0F}

    color0  #${c.base00}
    color8  #${c.base03}
    color1  #e08060
    color9  #e8957a
    color2  #8a9868
    color10 #9dab7b
    color3  #c8b468
    color11 #d4c280
    color4  #7890a0
    color12 #8ea4b3
    color5  #b07878
    color13 #bf8c8c
    color6  #80a090
    color14 #95b3a4
    color7  #${c.base05}
    color15 #${c.base07}
  '';

  xdg.configFile."rofi/theme.rasi".text = ''
    * {
        main-bg:            #${c.base00}e6;
        main-fg:            #${c.base05}ff;
        main-br:            #${c.base0D}ff;
        main-ex:            #${c.base0E}ff;
        select-bg:          #${c.base0D}ff;
        select-fg:          #${c.base00}ff;
        separatorcolor:     transparent;
        border-color:       transparent;
    }
  '';

  xdg.configFile."waybar/macchiato.css".text = ''
    @define-color rosewater #${c.base06};
    @define-color flamingo #${c.base0F};
    @define-color pink #${c.base0E};
    @define-color mauve #${c.base0E};
    @define-color red #${c.base08};
    @define-color maroon #${c.base08};
    @define-color peach #${c.base09};
    @define-color yellow #${c.base0A};
    @define-color green #${c.base0B};
    @define-color teal #${c.base0C};
    @define-color sky #${c.base0C};
    @define-color sapphire #${c.base0D};
    @define-color blue #${c.base0D};
    @define-color lavender #${c.base0D};
    @define-color text #${c.base05};
    @define-color subtext1 #${c.base04};
    @define-color subtext0 #${c.base04};
    @define-color overlay2 #${c.base03};
    @define-color overlay1 #${c.base03};
    @define-color overlay0 #${c.base03};
    @define-color surface2 #${c.base02};
    @define-color surface1 #${c.base02};
    @define-color surface0 #${c.base01};
    @define-color base #${c.base00};
    @define-color mantle #${c.base00};
    @define-color crust #${c.base00};
  '';

  xdg.configFile."hypr/catppuccin-macchiato.lua".text = ''
    return {
        crust     = "rgba(${c.base00}ff)",
        mantle    = "rgba(${c.base00}ff)",
        base      = "rgba(${c.base01}ff)",
        surface0  = "rgba(${c.base01}ff)",
        surface1  = "rgba(${c.base02}ff)",
        surface2  = "rgba(${c.base03}ff)",
        text      = "rgba(${c.base05}ff)",
        subtext1  = "rgba(${c.base04}ff)",
        subtext0  = "rgba(${c.base04}ff)",
        overlay2  = "rgba(${c.base03}ff)",
        overlay1  = "rgba(${c.base03}ff)",
        overlay0  = "rgba(${c.base03}ff)",
        rosewater = "rgba(${c.base06}ff)",
        flamingo  = "rgba(${c.base0F}ff)",
        pink      = "rgba(${c.base0E}ff)",
        mauve     = "rgba(${c.base0E}ff)",
        red       = "rgba(${c.base08}ff)",
        maroon    = "rgba(${c.base08}ff)",
        peach     = "rgba(${c.base09}ff)",
        yellow    = "rgba(${c.base0A}ff)",
        green     = "rgba(${c.base0B}ff)",
        teal      = "rgba(${c.base0C}ff)",
        sky       = "rgba(${c.base0C}ff)",
        sapphire  = "rgba(${c.base0D}ff)",
        blue      = "rgba(${c.base0D}ff)",
        lavender  = "rgba(${c.base0D}ff)",
    }
  '';
}
