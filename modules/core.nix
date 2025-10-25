{ config, pkgs, ... }:

{
  # --- User Configuration ---
  users.users.vincent = {
    isNormalUser = true;
    description = "Vincent";
    extraGroups = [ "networkmanager" "wheel" "video" "audio" ];
    packages = with pkgs; [
      # Packages that need to be system-wide or available before Home Manager
    ];
  };

  # Allow unfree packages for proprietary software like AnyDesk and Steam
  nixpkgs.config.allowUnfree = true;

  # --- Networking ---
  networking.networkmanager.enable = true;

  # --- Locales and Keyboard ---
  i18n.defaultLocale = "en_US.UTF-8";
  # Enable Arabic keyboard layout alongside the default English layout
  services.xserver.layout = "us,ar";
  services.xserver.xkbOptions = "grp:alt_shift_toggle"; # Alt+Shift to switch

  # --- System Utilities ---
  environment.systemPackages = with pkgs; [
    # General utilities
    wget
    curl
    unzip
    git
    # Development tools
    (phpstorm.override { jre = pkgs.zulu-with-packages.jre; }) # PHPStorm
  ];

  # --- Services ---
  # Steam/Lutris require 32-bit support
  hardware.enableRedistributableFirmware = true;
  hardware.bluetooth.enable = true; # Enable Bluetooth

  # Enable printing
  services.printing.enable = true;
}