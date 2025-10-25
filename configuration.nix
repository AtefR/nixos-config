{ config, pkgs, inputs, ... }:

{
  # Import modules for a cleaner separation of concerns
  imports = [
    ./modules/hardware.nix
    ./modules/desktop.nix
    ./modules/core.nix
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Set your time zone.
  time.timeZone = "Africa/Cairo";

  # Define all configured modules here
  modules = [
    # Niri module
    inputs.niri.nixosModules.niri

    # UWMS module
    inputs.uwsm.nixosModules.default
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # are computed.
  system.stateVersion = "24.05";
}