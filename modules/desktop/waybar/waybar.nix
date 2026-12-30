{
  hjem.users.lune.files.".config/waybar/style.css".source = ./style.css;

  hjem.users.lune.files.".config/waybar/config.jsonc" = {
    generator = builtins.toJSON;
    value = {
      on_sigusr1 = "reload";
      layer = "top"; 
      position = "bottom";
      height = 36; 
      spacing = 4;
      modules-left = [
        "umbriel/workspaces"
        "umbriel/window"
      ];
      modules-center = [
        "mpris"
      ];
      modules-right = [
        "custom/weather"
        "custom/sep"
        "clock"
      ];

      "umbriel/workspaces" = {
        format = "{index}";
        hide-empty = true;
      };
      "umbriel/window" = {
        format = "{app_id} {title}";
        max-length = 40;
        rewrite = {
          "firefox (.*) — Mozilla Firefox" = "󰈹 $1";
          "firefox Mozilla Firefox" = "󰈹";
          "discord (.*) - Discord" = " $1";
          "gimp (.*) – GIMP" = " $1";
          "footclient rmpc.*" = "󰎆 rmpc";
          "footclient (n?vim|vi) (.*)" = " $2";
          "footclient Yazi: (.*)" = " $1"; 
          "footclient (?!(n?vim|vi|rmpc)\\b|Yazi: )(.*)" = " $2";
          "Steam" = " Steam";
          "Steam (.*)"  = " $1";
          "dev.noctalia.luciole (.*)" = " $1"; 
          "com.github.Rosalie241.RMG (.*)" = " $1"; 
          "org.azahar_emu.Azahar (.*)" = "󱎓 $1";
          "net.kuribo64.melonDS (.*)" = "󱎓 $1";
          "snes9x-gtk (.*)" = " $1"; 
        };
      };
      clock = {
        format = "{0:%H:%M %Z} ";
        format-alt = "{0:%d %b %Y} ";
        tooltip = false;
      };
      "custom/weather" = {
        format = "{text}";
        format-alt = "MOON: <span rise='-1000'>{alt}</span>";
        exec = "$HOME/.config/nixos/modules/desktop/scripts/weather_phase.py";
        interval = 7200;
        return-type = "json"; 
      };
      mpris = {
        format = " {dynamic}";
        dynamic-order = ["artist" "title"];
        max-length = 70;
      };
      "custom/sep" = {
        format = "|";
        tooltip = false;
      };
    };
  };
}
