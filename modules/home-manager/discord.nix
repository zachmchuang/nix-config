{
  lib,
  config,
  ...
}: {
  options.discord.enable = lib.mkEnableOption "Enable Discord";
  config = lib.mkIf config.discord.enable {
    programs.discord.enable = true;
  };
}
