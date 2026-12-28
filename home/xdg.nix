{ ... }:
{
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
