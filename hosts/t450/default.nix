{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Identity
  networking.hostName = "t450";

  # Boot (EFI on this laptop)
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Keyboard layout of this machine
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Laptop-specific
  powerManagement.powertop.enable = true;
  environment.systemPackages = with pkgs; [ powertop ];

  time.timeZone = "Asia/Kuala_Lumpur";
}
