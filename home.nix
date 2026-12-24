{
  pkgs,
  inputs,
  ...
}: {
  imports = [
    ./modules/home-manager
    inputs.nix-index-database.homeModules.default
  ];

  home.stateVersion = "26.05";

  # Plain apps with no config. Add a line here and run rebuild-nix.
  # Anything that needs settings gets its own module in modules/home-manager.
  home.packages = with pkgs; [
    inputs.eric-config.packages.${pkgs.stdenv.hostPlatform.system}.nvim
    inputs.claude-desktop.packages.${pkgs.stdenv.hostPlatform.system}.claude-desktop

    # apps
    google-chrome
    discord
    signal-desktop
    slack
    nautilus
    vlc
    qbittorrent
    kicad
    code-cursor

    # cli
    claude-code
    codex
    gh
    fastfetch
    btop
    tree
    gdu
    yt-dlp
    ffmpeg
    python313
    nodejs_22
    uv
    postgresql
    platformio-core
  ];

  programs.nix-index-database.comma.enable = true;
}
