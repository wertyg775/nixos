# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ lib, pkgs, ... }:

{
  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."danish" = {
    isNormalUser = true;
    description = "danish";
    extraGroups = [ "networkmanager" "wheel" "docker" "libvirtd" ];
    packages = with pkgs; [];
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?
  nixpkgs.config.allowUnfree = true;
  
  programs.ssh.startAgent = true;

  # Enable docker
  virtualisation.docker.enable = true;

  # Enable QEMU/KVM + libvirt + virt-manager
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      swtpm.enable = true;
    };
  };
  # Avoid pulling in insecure cloud-hypervisor-53.1 (only used by unused virtchd)
  systemd.services.virtchd.path = lib.mkForce [ ];
  programs.virt-manager.enable = true;
  
  services.tailscale = {
  	enable = true;
  };	  
  programs.git.enable = true;
  nix.settings = {
  	experimental-features = [ "nix-command" "flakes" ];

  	substituters = [
  		"https://cache.nixos.org"
  	];

  	trusted-public-keys = [
  	"cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
  	];
  };
  
  programs.hyprland.enable = true;
    
  # login manager
  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd start-hyprland";
      user = "greeter";
    };
  };

  systemd.services.greetd.serviceConfig = {
    Type = "idle";
    StandardInput = "tty";
    StandardOutput = "tty";
    StandardError = "journal";
    TTYReset = true;
    TTYVHangup = true;
    TTYVTDisallocate = true;
  };
  
  # audio portals
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
      };
    };
  };

  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    font-awesome
  ];

  # Stylix: system-wide Ember theme (warm graphite + coral spark)
  stylix = {
    enable = true;
    overlays.enable = false;
    image = ./wallpapers/bg1.png;
    polarity = "dark";

    # Official Ember palette (https://github.com/ember-theme/ember)
    base16Scheme = {
      scheme = "Ember";
      author = "ember-theme";
      base00 = "1c1b19"; # warm graphite background
      base01 = "242320"; # ember-soft elevated surface
      base02 = "3a3833"; # selection / borders
      base03 = "56544e"; # comments / muted
      base04 = "988090"; # dark foreground / subtle UI
      base05 = "d8d0c0"; # warm cream foreground
      base06 = "e6dac4"; # light cream foreground
      base07 = "ece4d4"; # brightest foreground
      base08 = "b07878"; # dusty rose (errors / red)
      base09 = "c09058"; # orange (constants)
      base0A = "c8b468"; # gold (functions / types)
      base0B = "8a9868"; # olive (strings)
      base0C = "80a090"; # sage (methods / cyan)
      base0D = "e08060"; # coral spark (hero accent)
      base0E = "988090"; # mauve (faint violet)
      base0F = "7890a0"; # steel (muted blue)
    };

    cursor = {
      package = pkgs.catppuccin-cursors.mochaDark;
      name = "catppuccin-mocha-dark-cursors";
      size = 24;
    };

    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      sansSerif = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      serif = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      sizes = {
        applications = 10;
        terminal = 10;
        popups = 10;
      };
    };

    opacity = {
      applications = 0.88;
      terminal = 0.80;
      popups = 0.90;
    };
  };
    
  environment.systemPackages = with pkgs; [
    micro
    wget
    curl
  ];

  # Allow dynamically linked binaries (e.g. uv-managed Python & PyPI wheels)
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc.lib
    zlib
  ];

  programs.steam = {
    enable = true;
  };

}
