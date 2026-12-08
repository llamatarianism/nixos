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
          "firefox - Mozilla Firefox" = "󰈹";
          "discord (.*) - Discord" = " $1";
          "gimp (.*) – GIMP" = " $1";
          "footclient rmpc.*" = "󰎆 rmpc";
          "footclient (n?vim|vi) (.*)" = " $2";
          "footclient (?!(n?vim|vi|rmpc)\\b)(.*)" = " $2";
          "Steam" = " Steam";
          "Steam (.*)"  = " $1";
          "dev.noctalia.luciole (.*)" = " $1"; 
        };
      };
      tray = {
        spacing = 10;
      };
      clock = {
        format = "{0:%H:%M %Z} ";
        format-alt = "{0:%d %b %Y} ";
        tooltip = false;
      };
      "clock#date" = {
        format = "{0:%d %b %Y}";
      };
      memory = {
        format = " {used:0.1f}G";
      };
      cpu = {
        format = " {usage:2}%";
        interval = 1;
      };
      pulseaudio = {
        format = "vol: {icon}";
        format-muted = "vol: [----------]";
        tooltip-format = "Volume: {volume}%";
        format-icons = {
          default = [ "[#.........]" "[##........]" "[###.......]" "[####......]" "[#####.....]" "[######....]" "[#######...]" "[########..]" "[#########.]" "[##########]" ];
        };
        on-click = "pavucontrol";
        on-click-right = "pactl set-sink-mute 0 toggle";
        scroll-step = 2;
      };
      "custom/weather" = {
        format = "{text}";
        exec = "weather";
        interval = 120;
      };
      mpris = {
        format = " {dynamic}";
        dynamic-order = ["artist" "title"];
        max-length = 100;
      };
      "custom/sep" = {
        format = "/";
      };
      "custom/drawer" = {
        format = "";
      };
      "group/tray" = {
        orientation = "horizontal";
        modules = [
          "custom/drawer"
          "tray"
        ];
        drawer = {
          click-to-reveal = true;
          transition-duration = 100;
        };
      };
    };
  };
}
