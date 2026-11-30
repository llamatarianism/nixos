{ lib, ... }:
{
  security.pam.services.swaylock = {};
  hjem.users.lune.files.".config/swaylock/config" = {
    generator = lib.generators.toKeyValue {
      mkKeyValue = k: v: if v == true then k else "${k}=${toString v}";
    };
    value = {
        color = "3c3836";
        font = "IntoneMono Nerd Font";
        font-size = 40;
        scaling = "fill" ;
        indicator-radius = 200;
        indicator-thickness = 30;
        indicator-idle-visible = true;
        bs-hl-color = "ffa066";
        caps-lock-bs-hl-color = "ffa066";
        caps-lock-key-hl-color = "957fbb";
        inside-color = "282828";
        inside-clear-color = "282828";
        inside-caps-lock-color = "282828";
        inside-ver-color = "282828";
        inside-wrong-color = "282828";
        key-hl-color = "689d6a";
        layout-bg-color = "282828";
        layout-border-color = "282828";
        layout-text-color = "dcd7ba";
        line-color = "282828";
        line-clear-color = "282828";
        line-caps-lock-color = "282828";
        line-ver-color = "282828";
        line-wrong-color = "282828";
        ring-color = "282828";
        ring-clear-color = "ffa066";
        ring-caps-lock-color = "cc2412";
        ring-ver-color = "98971a";
        ring-wrong-color = "cc2412";
        separator-color = "00000000";
        text-color = "fbf1c7";
        text-clear-color = "ffa066";
        text-caps-lock-color = "d65d0e";
        text-ver-color = "fbf1c7";
        text-wrong-color = "cc2412";
    };
  };
}
