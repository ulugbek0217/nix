{
  inputs,
  outputs,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    outputs.nixosModules.boot
    outputs.nixosModules.users.ulugbek
    outputs.nixosModules.audio
    outputs.nixosModules.nixpkgs
    outputs.nixosModules.desktop
    outputs.nixosModules.zsh
    outputs.nixosModules.fonts
    # outputs.nixosModules.steam
    outputs.nixosModules.packages
    # outputs.nixosModules.lutris
    outputs.devModules
    outputs.nixosModules.nixld
    outputs.nixosModules.virtualization

    inputs.home-manager.nixosModules.home-manager

    ./hardware-configuration.nix
  ];

  networking = {
    hostName = "waffle";
    networkmanager.enable = true;
    firewall.allowedTCPPorts = [ 8001 ];
  };

  time = {
    timeZone = "Asia/Tashkent";
    hardwareClockInLocalTime = true;
  };

  i18n.defaultLocale = "en_US.UTF-8";

  services.flatpak.enable = true;
  services.xserver.videoDrivers = [ "modesetting" ];
  services.thermald.enable = true;
  services.upower.enable = lib.mkForce true;
  services.tailscale.enable = true;
  services.fwupd.enable = true;
  services.printing.enable = true;

  services.earlyoom = {
    enable = true;
    enableNotifications = true;
    freeMemThreshold = 5;
    freeSwapThreshold = 5;
  };

  programs.firefox.enable = true;
  programs.direnv.enable = true;

  virtualisation.virtualbox.host = {
    enable = true;
    enableExtensionPack = true;
    # enableKvm = true;
  };

  environment.systemPackages = [ pkgs.unstable.linuxHeaders ];

  users.extraGroups.vboxusers.members = [ "ulugbek" ];

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    settings = {
      # Opinionated: forbid root login through SSH.
      PermitRootLogin = "no";
      # Opinionated: use keys only.
      # Remove if you want to SSH using passwords
      PasswordAuthentication = false;
    };
  };

  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?
}
