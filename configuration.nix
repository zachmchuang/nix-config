{
  config,
  lib,
  pkgs,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
  ];

  boot.loader.systemd-boot.enable = false;
  boot.loader.systemd-boot.configurationLimit = 30;

  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev";
    # os-prober mislabels Arch and points it at NixOS kernels on the shared ESP
    useOSProber = false;

    theme = pkgs.sleek-grub-theme.override {
      withStyle = "dark";
      withBanner = "Welcome, Zach";
    };

    # From Arch's leftover systemd-boot entry on the shared ESP
    extraEntries = ''
      menuentry "Arch Linux" --class arch {
        insmod part_gpt
        insmod fat
        search --no-floppy --fs-uuid --set=root EC41-E5FD
        linux /vmlinuz-linux root=PARTUUID=78b0d380-b2b4-41d5-b1b3-0256328000c3 zswap.enabled=0 rw rootfstype=ext4
        initrd /intel-ucode.img /initramfs-linux.img
      }
    '';
  };

  boot.kernelParams = ["quiet"];
  boot.loader.timeout = null; # wait forever at boot menu
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "zach-nix";
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # Compressed swap in RAM; only consumes memory as pages are swapped out.
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };
  boot.kernel.sysctl = {
    "vm.swappiness" = 60;
    "vm.page-cluster" = 0; # no swap readahead; pointless for zram
  };

  # Daily Obsidian vault git backup. Persistent = true runs a missed backup
  # after resume/boot (cron @daily silently skipped it when the lid was closed).
  systemd.services.obsidian-backup = {
    description = "Commit and push Obsidian vault";
    path = [pkgs.git pkgs.openssh];
    serviceConfig = {
      Type = "oneshot";
      User = "zach";
      ExecStart = "${pkgs.bash}/bin/bash /home/zach/scripts/obsidian_backup.sh";
      StandardOutput = "append:/home/zach/scripts/obsidian_backup.log";
      StandardError = "append:/home/zach/scripts/obsidian_backup.log";
    };
  };
  systemd.timers.obsidian-backup = {
    wantedBy = ["timers.target"];
    timerConfig = {
      OnCalendar = "daily";
      Persistent = true;
    };
  };

  #time.timeZone = "America/Montreal";
  time.timeZone = "America/Los_Angeles";
  i18n.defaultLocale = "en_US.UTF-8";

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  services.libinput.enable = true;

  users.users.zach = {
    isNormalUser = true;
    extraGroups = ["wheel" "networkmanager" "dialout"];
    shell = pkgs.zsh;
    home = "/home/zach";
  };

  programs.firefox.enable = true;
  programs.niri.enable = true;
  programs.zsh.enable = true;

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    noctalia
    wget
    waybar
    swaylock
    mako
    brightnessctl
    vim
    git
    signal-desktop
    slack
    nautilus
    btop
    tree
    solaar
    arp-scan-rs
    iw
    python313
    nodejs_22
    uv
    codex
    postgresql
    bashInteractive
    yt-dlp
    ffmpeg
    vlc
    qbittorrent
    platformio-core
    gdu

    xwayland-satellite
    xdg-desktop-portal-gnome
    kdePackages.polkit-kde-agent-1
    gnome-keyring
  ];

  services.openssh.enable = true;
  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true;

  services.tailscale.enable = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  nix.settings.experimental-features = ["nix-command" "flakes"];

  greetd.enable = true;
  steam.enable = true;
  claude-desktop.enable = false;

  # Allows non-root users to access Logitech receivers and Bluetooth HID devices
  hardware.logitech.wireless.enable = true;
  hardware.logitech.wireless.enableGraphical = true;
  programs.solaar.userService.enable = true;

  # DO NOT CHANGE
  system.stateVersion = "26.05"; # Did you read the comment?
}
