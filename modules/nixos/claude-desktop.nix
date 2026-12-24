{...}: {
  # System support for Claude Desktop Code/Cowork (nix-ld for downloaded
  # binaries; kvm for the microVM). The app itself is installed via the
  # claude-desktop entry in home.nix.

  programs.nix-ld.enable = true;
  users.users.zach.extraGroups = ["kvm"];
}
