{
  lib,
  config,
  pkgs,
  ...
}: {
  options.codex-desktop.enable = lib.mkEnableOption "Codex desktop app";

  config = lib.mkIf config.codex-desktop.enable {
    home.packages = [
      pkgs.chatgpt
    ];
  };
}
