{
  lib,
  config,
  ...
}: {
  options.google-chrome.enable = lib.mkEnableOption "Enable Google Chrome";
  config = lib.mkIf config.google-chrome.enable {
    programs.google-chrome.enable = true;
  };
}
