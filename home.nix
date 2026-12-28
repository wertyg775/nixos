{ config, lib, pkgs, inputs, ... }:
let
  c = config.lib.stylix.colors;
  rgb = k: "${c."${k}-rgb-r"},${c."${k}-rgb-g"},${c."${k}-rgb-b"}";
in
{
  home.username = "danish";
  home.homeDirectory = "/home/danish";
  home.stateVersion = "26.05";

  gtk.enable = true;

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

  programs.vscodium = {
    enable = true;
    mutableExtensionsDir = true;
    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        catppuccin.catppuccin-vsc-icons
        jnoortheen.nix-ide
        (pkgs.vscode-utils.buildVscodeMarketplaceExtension {
          mktplcRef = {
            publisher = "jeanp413";
            name = "open-remote-ssh";
            version = "0.6.2";
          };
          vsix = pkgs.fetchurl {
            url = "https://open-vsx.org/api/jeanp413/open-remote-ssh/0.6.2/file/jeanp413.open-remote-ssh-0.6.2.vsix";
            name = "jeanp413.open-remote-ssh-0.6.2.zip";
            hash = "sha256-DvlV63bVU2Y74W4noYFPpOyl+XYMvHyVh05IXH8zYkg=";
          };
          nativeBuildInputs = [ pkgs.unzip ];
        })
      ];
      userSettings = {
        "nix.enableLanguageServer" = true;
        "nix.serverPath" = "nil";
        "workbench.iconTheme" = "catppuccin-macchiato";
        "window.titleBarStyle" = "native";
        "window.menuBarVisibility" = "toggle";
        "window.commandCenter" = false;
        "workbench.layoutControl.enabled" = false;
        "workbench.navigationControl.enabled" = false;
        "chat.commandCenter.enabled" = false;
        "breadcrumbs.enabled" = false;
        "editor.fontSize" = lib.mkForce 12;
        "editor.scrollbar.vertical" = "hidden";
        "editor.scrollbar.verticalScrollbarSize" = 0;
        "editor.minimap.side" = "left";
        "workbench.tree.renderIndentGuides" = "none";
        "workbench.colorCustomizations" = {
          "sideBar.border" = "#00000000";
          "activityBar.border" = "#00000000";
          "editorGroup.border" = "#00000000";
          "sideBarSectionHeader.border" = "#00000000";
          "editorGroupHeader.tabsBorder" = "#00000000";
        };
        "security.workspace.trust.untrustedFiles" = "newWindow";
        "security.workspace.trust.startupPrompt" = "never";
        "security.workspace.trust.enabled" = false;
        "extensions.autoUpdate" = false;
        "workbench.statusBar.visible" = false;
        "workbench.activityBar.location" = "top";
        "workbench.sideBar.location" = "right";
        "window.customTitleBarVisibility" = "never";
        "terminal.external.linuxExec" = "kitty";
        "terminal.explorerKind" = "both";
        "terminal.sourceControlRepositoriesKind" = "both";
        "telemetry.telemetryLevel" = "off";
      };
    };
  };

  xdg.configFile."codium-flags.conf".text = ''
    --ozone-platform=wayland
  '';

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

  # Stylix sets custom_palette = true in qt5ct/qt6ct without a color_scheme_path,
  # and uses muted #d8d0c0 text with Kvantum translucency/inactiveness dimming.
  # Use crisp white (#ffffff) text across qt5ct/qt6ct, Kvantum, and kdeglobals.
  xdg.configFile."qt6ct/colors/stylix.conf".text =
    let
      active = lib.concatStringsSep ", " [
        "#ffffffff"      # WindowText
        "#ff${c.base02}" # Button
        "#ff${c.base03}" # Light
        "#ff${c.base02}" # Midlight
        "#ff${c.base00}" # Dark
        "#ff${c.base01}" # Mid
        "#ffffffff"      # Text
        "#ffffffff"      # BrightText
        "#ffffffff"      # ButtonText
        "#ff${c.base00}" # Base
        "#ff${c.base01}" # Window
        "#ff${c.base00}" # Shadow
        "#ff${c.base0D}" # Highlight
        "#ff${c.base00}" # HighlightedText
        "#ff${c.base0D}" # Link
        "#ff${c.base0E}" # LinkVisited
        "#ff${c.base01}" # AlternateBase
        "#ffffffff"      # NoRole
        "#ff${c.base01}" # ToolTipBase
        "#ffffffff"      # ToolTipText
        "#b0ffffff"      # PlaceholderText
      ];
      disabled = lib.concatStringsSep ", " [
        "#ffb0b0b0"      # WindowText
        "#ff${c.base02}" # Button
        "#ff${c.base03}" # Light
        "#ff${c.base02}" # Midlight
        "#ff${c.base00}" # Dark
        "#ff${c.base01}" # Mid
        "#ffb0b0b0"      # Text
        "#ffffffff"      # BrightText
        "#ffb0b0b0"      # ButtonText
        "#ff${c.base00}" # Base
        "#ff${c.base01}" # Window
        "#ff${c.base00}" # Shadow
        "#ff${c.base02}" # Highlight
        "#ffb0b0b0"      # HighlightedText
        "#ff${c.base0D}" # Link
        "#ff${c.base0E}" # LinkVisited
        "#ff${c.base01}" # AlternateBase
        "#ffb0b0b0"      # NoRole
        "#ff${c.base01}" # ToolTipBase
        "#ffffffff"      # ToolTipText
        "#80b0b0b0"      # PlaceholderText
      ];
    in
    ''
      [ColorScheme]
      active_colors=${active}
      disabled_colors=${disabled}
      inactive_colors=${active}
    '';

  xdg.configFile."qt5ct/colors/stylix.conf".text = config.xdg.configFile."qt6ct/colors/stylix.conf".text;

  # Patch Stylix's Base16Kvantum theme to use crisp white (#ffffff) text
  # and disable Kvantum's inactiveness/window-opacity dimming.
  xdg.configFile."Kvantum/EmberWhite".source =
    let
      baseTheme = builtins.head config.qt.kvantum.themes;
    in
    pkgs.runCommand "ember-white-kvantum" { } ''
      mkdir -p $out
      cp ${baseTheme}/share/Kvantum/Base16Kvantum/Base16Kvantum.svg $out/EmberWhite.svg
      sed \
        -e 's/#${c.base05}/#ffffff/gI' \
        -e 's/^no_inactiveness=false/no_inactiveness=true/' \
        -e 's/^reduce_window_opacity=.*/reduce_window_opacity=0/' \
        ${baseTheme}/share/Kvantum/Base16Kvantum/Base16Kvantum.kvconfig > $out/EmberWhite.kvconfig
    '';

  qt.kvantum.settings.General.theme = lib.mkForce "EmberWhite";

  qt.qt5ctSettings.Appearance = {
    custom_palette = lib.mkForce true;
    color_scheme_path = "${config.xdg.configHome}/qt5ct/colors/stylix.conf";
    icon_theme = "Papirus-Dark";
  };
  qt.qt6ctSettings.Appearance = {
    custom_palette = lib.mkForce true;
    color_scheme_path = "${config.xdg.configHome}/qt6ct/colors/stylix.conf";
    icon_theme = "Papirus-Dark";
  };

  # Feed Stylix's wallpaper-generated palette into KDE / Dolphin and its embedded Konsole (F4)
  xdg.configFile."kdeglobals".text = ''
    [General]
    ColorScheme=Stylix
    Name=Stylix
    widgetStyle=kvantum

    [Icons]
    Theme=Papirus-Dark

    [ColorEffects:Inactive]
    Enable=false

    [Colors:View]
    BackgroundAlternate=${rgb "base01"}
    BackgroundNormal=${rgb "base00"}
    DecorationFocus=${rgb "base0D"}
    DecorationHover=${rgb "base0E"}
    ForegroundActive=${rgb "base0D"}
    ForegroundInactive=220,220,220
    ForegroundLink=${rgb "base0D"}
    ForegroundNegative=${rgb "base08"}
    ForegroundNeutral=${rgb "base0A"}
    ForegroundNormal=255,255,255
    ForegroundPositive=${rgb "base0B"}
    ForegroundVisited=${rgb "base0E"}

    [Colors:Window]
    BackgroundAlternate=${rgb "base00"}
    BackgroundNormal=${rgb "base01"}
    DecorationFocus=${rgb "base0D"}
    DecorationHover=${rgb "base0E"}
    ForegroundActive=${rgb "base0D"}
    ForegroundInactive=220,220,220
    ForegroundLink=${rgb "base0D"}
    ForegroundNegative=${rgb "base08"}
    ForegroundNeutral=${rgb "base0A"}
    ForegroundNormal=255,255,255
    ForegroundPositive=${rgb "base0B"}
    ForegroundVisited=${rgb "base0E"}

    [Colors:Button]
    BackgroundAlternate=${rgb "base02"}
    BackgroundNormal=${rgb "base02"}
    DecorationFocus=${rgb "base0D"}
    DecorationHover=${rgb "base0E"}
    ForegroundActive=${rgb "base0D"}
    ForegroundInactive=220,220,220
    ForegroundLink=${rgb "base0D"}
    ForegroundNegative=${rgb "base08"}
    ForegroundNeutral=${rgb "base0A"}
    ForegroundNormal=255,255,255
    ForegroundPositive=${rgb "base0B"}
    ForegroundVisited=${rgb "base0E"}

    [Colors:Selection]
    BackgroundAlternate=${rgb "base0D"}
    BackgroundNormal=${rgb "base0D"}
    DecorationFocus=${rgb "base0D"}
    DecorationHover=${rgb "base0E"}
    ForegroundActive=${rgb "base00"}
    ForegroundInactive=${rgb "base00"}
    ForegroundLink=${rgb "base00"}
    ForegroundNegative=${rgb "base08"}
    ForegroundNeutral=${rgb "base0A"}
    ForegroundNormal=${rgb "base00"}
    ForegroundPositive=${rgb "base0B"}
    ForegroundVisited=${rgb "base0E"}

    [Colors:Tooltip]
    BackgroundAlternate=${rgb "base00"}
    BackgroundNormal=${rgb "base00"}
    ForegroundNormal=255,255,255
  '';

  # KF6 KColorSchemeManager looks up ColorScheme=Stylix in ~/.local/share/color-schemes/
  xdg.dataFile."color-schemes/Stylix.colors".text = config.xdg.configFile."kdeglobals".text;

  xdg.configFile."konsolerc".text = ''
    [Desktop Entry]
    DefaultProfile=Stylix.profile
  '';

  xdg.dataFile."konsole/Stylix.profile".text = ''
    [Appearance]
    ColorScheme=Stylix
    Font=JetBrainsMono Nerd Font,10,-1,5,400,0,0,0,0,0,0,0,0,0,0,1

    [General]
    Name=Stylix
    Parent=FALLBACK/
  '';

  xdg.dataFile."konsole/Stylix.colorscheme".text = ''
    [Background]
    Color=${rgb "base00"}

    [BackgroundIntense]
    Color=${rgb "base01"}

    [Foreground]
    Color=${rgb "base05"}

    [ForegroundIntense]
    Color=${rgb "base07"}

    [Color0]
    Color=${rgb "base00"}

    [Color0Intense]
    Color=${rgb "base03"}

    [Color1]
    Color=${rgb "base08"}

    [Color1Intense]
    Color=${rgb "base08"}

    [Color2]
    Color=${rgb "base0B"}

    [Color2Intense]
    Color=${rgb "base0B"}

    [Color3]
    Color=${rgb "base0A"}

    [Color3Intense]
    Color=${rgb "base0A"}

    [Color4]
    Color=${rgb "base0D"}

    [Color4Intense]
    Color=${rgb "base0D"}

    [Color5]
    Color=${rgb "base0E"}

    [Color5Intense]
    Color=${rgb "base0E"}

    [Color6]
    Color=${rgb "base0C"}

    [Color6Intense]
    Color=${rgb "base0C"}

    [Color7]
    Color=${rgb "base05"}

    [Color7Intense]
    Color=${rgb "base07"}

    [General]
    Description=Stylix
    Opacity=0.88
  '';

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

  programs.direnv = {
  	enable = true;
  	nix-direnv.enable = true;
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
  	  	"inode/directory" = "org.kde.dolphin.desktop";
  	  	"application/pdf" = "sioyek.desktop";
  	};
  };
}
