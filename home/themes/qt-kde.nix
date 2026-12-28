{ config, lib, pkgs, ... }:
let
  c = config.lib.stylix.colors;
  rgb = k: "${c."${k}-rgb-r"},${c."${k}-rgb-g"},${c."${k}-rgb-b"}";
in
{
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
}
