{
  lib,
  config,
  ...
}: {
  options.obsidian.enable = lib.mkEnableOption "Enable Obsidian";

  config = lib.mkIf config.obsidian.enable {
    programs.obsidian = {
      enable = true;

      # Registers the CLI in obsidian.json (obsidian help / obsidian open, etc.)
      cli.enable = true;

      vaults.main = {
        target = "obsidian";
        settings = {
          app = {
            alwaysUpdateLinks = true;
            vimMode = true;
            showLineNumber = true;
            readableLineLength = false;
            showUnsupportedFiles = true;
            trashOption = "local";
            spellcheck = false;
          };

          # Core plugins can be listed as strings or { name = "..."; enable = true; settings = {}; }
          # corePlugins = [
          #   "backlink"
          #   "bookmarks"
          #   "canvas"
          #   "command-palette"
          #   "daily-notes"
          #   "file-explorer"
          #   "graph"
          #   "outgoing-link"
          #   "outline"
          #   "page-preview"
          #   "global-search"
          #   "switcher"
          #   "tag-pane"
          #   "templates"
          #   "word-count"
          # ];

          # appearance = {
          #   theme = "obsidian"; # or "moonstone"
          #   cssTheme = "";      # set when using a community theme
          #   baseFontSize = 16;
          # };

          # hotkeys."app:toggle-left-sidebar" = [
          #   {
          #     modifiers = ["Mod"];
          #     key = "\\";
          #   }
          # ];

          # communityPlugins / themes need packages (e.g. from a flake overlay)
          # communityPlugins = [ pkgs.some-obsidian-plugin ];
          # themes = [ pkgs.some-obsidian-theme ];

          # cssSnippets = [
          #   ./snippets/wide-tables.css
          # ];
        };
      };
    };
  };
}
