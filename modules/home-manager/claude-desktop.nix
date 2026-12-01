{
  lib,
  config,
  pkgs,
  inputs,
  ...
}: {
  options.claude-desktop.enable = lib.mkEnableOption "Claude desktop app";

  config = lib.mkIf config.claude-desktop.enable {
    home.packages = [
      inputs.claude-desktop.packages.${pkgs.system}.claude-desktop
    ];
  };
}
