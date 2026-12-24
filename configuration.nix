{pkgs, ...}: {
  imports = [
    ./hardware-configuration.nix
  ];

  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev";
    configurationLimit = 5;

    theme = pkgs.sleek-grub-theme.override {
      withStyle = "dark";
      withBanner = "Welcome, Zach";
    };
  };

  boot.kernelParams = ["quiet"];
  boot.loader.timeout = 5; # seconds at boot menu
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "zach-nix";
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # Compressed swap in RAM; only consumes memory as pages are swapped out.
  zramSwap.enable = true;
  boot.kernel.sysctl."vm.page-cluster" = 0; # no swap readahead; pointless for zram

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

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  services.libinput.enable = true;

  users.users.zach = {
    isNormalUser = true;
    extraGroups = ["wheel" "networkmanager" "dialout"];
    shell = pkgs.zsh;
  };

  programs = {
    steam.enable = true;
    niri.enable = true;
    zsh.enable = true;

    solaar = {
      enable = true;
      userService.enable = true;
    };
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    noctalia
    wget
    swaylock
    brightnessctl
    vim
    arp-scan-rs
    iw
    parted

    xwayland-satellite
  ];

  services.tailscale.enable = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  nix.settings.experimental-features = ["nix-command" "flakes"];
  nix.settings.auto-optimise-store = true; # hard-link duplicate store files

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # DO NOT CHANGE
  system.stateVersion = "26.05"; # Did you read the comment?
}
