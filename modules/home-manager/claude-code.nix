{
  lib,
  config,
  ...
}: {
  options.claude-code.enable = lib.mkEnableOption "Enable Claude Code";

  config = lib.mkIf config.claude-code.enable {
    programs.claude-code = {
      enable = true;
    };
  };
}
