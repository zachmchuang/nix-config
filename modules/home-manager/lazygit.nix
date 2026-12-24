{pkgs, ...}: {
  home.packages = with pkgs; [
    delta
  ];
  programs.lazygit = {
    enable = true;
    settings = {
      git = {
        diffRenderers = [
          {command = "delta --dark --paging=never";}
        ];
      };
    };
  };
}
