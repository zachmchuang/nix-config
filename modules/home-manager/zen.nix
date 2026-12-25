{inputs, ...}: let
  shared = import ./browser-settings.nix;
in {
  imports = [inputs.zen-browser.homeModules.beta];

  programs.zen-browser = {
    enable = true;
    inherit (shared) policies;

    # Reuse the existing Zen profile directory.
    profiles.default = {
      path = "hca8uurc.Default Profile";
      isDefault = true;
      inherit (shared) search;
    };
  };
}
