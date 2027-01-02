{ ... }:
{
  imports = [
    ./home/dotfiles.nix
    ./home/packages.nix
    ./home/programs.nix
    ./home/vscodium.nix
    ./home/xdg.nix
    ./home/themes/hypr-shell.nix
    ./home/themes/qt-kde.nix
  ];

  home.username = "danish";
  home.homeDirectory = "/home/danish";
  home.stateVersion = "26.05";

  gtk.enable = true;
}
