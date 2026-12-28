{ lib, pkgs, ... }:
{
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
}
