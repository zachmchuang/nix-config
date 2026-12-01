{
  lib,
  config,
  pkgs,
  ...
}: {
  options.cursor-cli.enable = lib.mkEnableOption "Cursor CLI";

  config = lib.mkIf config.cursor-cli.enable {
    home.packages = [
      pkgs.cursor-cli
    ];
  };
}
