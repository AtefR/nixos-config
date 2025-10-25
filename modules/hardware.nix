{ config, pkgs, ... }:

{
  # Enable OpenGL
  hardware.opengl.enable = true;

  # --- NVIDIA Graphics Configuration ---
  # For your ASUS TUF Gaming A15 (likely Optimus/Hybrid graphics)
  hardware.nvidia = {
    modesetting.enable = true; # Improves suspend/resume and Wayland compatibility
    powerManagement.enable = true; # Power management
    open = false; # Use proprietary drivers
    nvidiaSettings = true; # Enable `nvidia-settings` utility
    package = config.boot.kernelPackages.nvidiaPackages.stable; # Use stable version
  };

  # Enable the proprietary non-free repository
  nixpkgs.config.allowUnfree = true;

  # --- Other Hardware Utilities ---
  environment.systemPackages = with pkgs; [
    brightnessctl # For screen brightness control
    # Maybe xf86-video-intel if you have an integrated Intel GPU, but not
    # strictly needed for Ryzen + NVIDIA
  ];

  # Enable support for libinput/touchpad
  services.xserver.libinput.enable = true;
}