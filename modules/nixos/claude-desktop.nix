{
  lib,
  config,
  ...
}: {
  # System support for Claude Desktop Code/Cowork (nix-ld for downloaded
  # binaries; kvm for the microVM). The app itself is installed via the
  # home-manager claude-desktop module.
  options.claude-desktop.enable = lib.mkEnableOption "Claude desktop system support";

  config = lib.mkIf config.claude-desktop.enable {
    programs.nix-ld.enable = true;
    users.users.zach.extraGroups = ["kvm"];
  };
}
