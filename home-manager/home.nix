{ config, pkgs, username, catppuccin, stylix, ... }:

{
  # Link to the unstable branch if you need newer package versions
  # nixpkgs.config.packageOverrides = pkgs: {
  #   unstable = import <nixos-unstable> { config = { allowUnfree = true; }; };
  # };

  home.username = username;
  home.homeDirectory = "/home/${username}";

  # --- Shell and Terminal ---
  programs.fish = {
    enable = true;
    shellInit = ''
      # Set terminal title
      if status is-interactive
          echo -ne "\033]0;Vincent@NixOS\007"
      end
    '';
  };
  # Set Fish as the default user shell
  programs.home-manager.enable = true;
  home.sessionVariables.SHELL = "${pkgs.fish}/bin/fish";
  programs.foot.enable = true; # Foot terminal

  # --- Editor Configuration ---
  programs.zed.enable = true; # Zed editor
  programs.neovim = {
    enable = true;
    # Minimal config to get started, you'll want to add more later
    viAlias = true;
    vimAlias = true;
  };

  # --- Clipboard Manager ---
  programs.wl-clipboard.enable = true;
  # Use an external clipboard history manager
  home.packages = with pkgs; [
    # Clipper or Clipman are good Wayland clipboard managers
    clipman
  ];

  # --- Stylix and Catppuccin Macchiato ---
  # Theme consistency across programs
  stylix.targets.iosevka.enable = false; # Disable Stylix's default font setting
  stylix.targets.zsh.enable = false; # Using fish, not zsh
  stylix.targets.foot.enable = true;
  stylix.targets.fish.enable = true;
  stylix.targets.gtk.enable = true;
  stylix.targets.qt.enable = true;

  # Set Catppuccin Macchiato theme
  stylix.base16Scheme = with catppuccin.flavours; macchiato;

  # --- Fonts ---
  fonts.fontconfig.enable = true;
  home.packages = with pkgs; [
    # Set Jetbrains Mono as default font
    (nerdfonts.override { fonts = [ "JetBrainsMono" ]; })
    jetbrains-mono # The base font
  ];

  # Set the desired font in GTK/Qt/Terminal apps
  stylix.fonts = {
    sizes.terminal = 11;
    monospace = {
      package = pkgs.jetbrains-mono;
      name = "JetBrainsMono Nerd Font";
    };
    serif = {
      package = pkgs.jetbrains-mono;
      name = "JetBrainsMono Nerd Font";
    };
    sansSerif = {
      package = pkgs.jetbrains-mono;
      name = "JetBrainsMono Nerd Font";
    };
  };

  # --- Applications ---
  home.packages = with pkgs; [
    # Browsers
    zen-browser # Per request
    # Gaming
    steam
    lutris
    # Media/Communication
    obs-studio
    spotify
    telegram-desktop
    transmission-qt # GTK version is `transmission`, Qt is `transmission-qt`
    # Utilities
    anydesk
  ];

  # This setting makes Home Manager aware of your system configuration.
  home.stateVersion = "24.05";
}