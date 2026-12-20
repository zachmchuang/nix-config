{...}: {
  services.keyd = {
    enable = true;

    keyboards.default = {
      ids = ["*"];

      settings = {
        main = {
          #capslock = "overload(capslock, esc)";
          capslock = "esc";
          leftalt = "leftmeta";
          leftmeta = "leftalt";
          rightalt = "rightmeta";
          sysrq = "rightalt";
          esc = "capslock";
          "[" = "overload(control, [)";
          "]" = "overload(alt, ])";
          favorites = "print";
        };

        shift = {
          leftshift = "capslock";
          rightshift = "capslock";
        };

        "capslock:C" = {
          h = "left";
          k = "up";
          j = "down";
          l = "right";
          ";" = "home";
          "'" = "end";
          s = "print";
        };
      };
    };
  };
}
