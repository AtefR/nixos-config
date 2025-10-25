{ config, pkgs, inputs, ... }:

{
  # --- Wayland and XWayland ---
  services.xserver.enable = true;
  # Needed for running X11 apps under Wayland
  programs.xwayland.enable = true;
  # Recommended for Wayland compositors (like Niri)
  environment.systemPackages = with pkgs; [
    inputs.niri.packages.${pkgs.system}.xwayland-satellite # Per your request
  ];

  # --- Session and Window Manager ---
  # Enable UWMS for session management
  services.uwsm.enable = true;
  # Make Niri available as a session
  environment.systemPackages = with pkgs; [
    inputs.niri.packages.${pkgs.system}.niri
  ];

  # --- Greeter (SDDM) ---
  services.displayManager = {
    sddm.enable = true;
    # Auto-login disabled for security
    autoLogin.enable = false;
  };

  # --- Plymouth (Boot Splash) ---
  boot.plymouth.enable = true;
  boot.plymouth.theme = "bgrt"; # A simple, modern theme

  # --- Stylix (System Theming Base) ---
  stylix.enable = true;
  stylix.base16Scheme = with config.stylix.colors.base16; macchiato; # Base theme
  #stylix.image = ./path/to/your/wallpaper.png; # OPTIONAL: Set a default wallpaper
  stylix.autoGradients = true;
}