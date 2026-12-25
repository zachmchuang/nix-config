{...}: let
  shared = import ./browser-settings.nix;
in {
  programs.firefox = {
    enable = true;
    inherit (shared) policies;

    # Reuse the existing Firefox profile directory.
    profiles.default = {
      path = "lewxyyso.default";
      isDefault = true;
      inherit (shared) search;
    };
  };
}
