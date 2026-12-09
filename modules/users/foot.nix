{ lib, config, ... }:
let
  c = config.colors;
in
{
  hjem.users.lune.files.".config/foot/foot.ini" = {
    generator = lib.generators.toINI {};
    value = {
      main = {
        font = "IntoneMono NFP:size=14";
      };

      colors-dark = {
        background = c.bg;
        foreground = c.fg;

        regular0 = c.bg; # black
        regular1 = c.red; # red
        regular2 = c.green; # green
        regular3 = c.yellow; # yellow
        regular4 = c.blue; # blue
        regular5 = c.purple; # magenta
        regular6 = c.aqua; # cyan
        regular7 = c.fg; # white

        bright0 = c.grey; # bright black 
        bright1 = c.red_h; # bright red
        bright2 = c.green_h; # bright green
        bright3 = c.yellow_h; # bright yellow
        bright4 = c.blue_h; # bright blue
        bright5 = c.purple_h; # bright magenta
        bright6 = c.aqua_h; # bright cyan
        bright7 = c.white; # bright white

        selection-background = c.grey;
        selection-foreground = c.fg;

        urls = c.blue; 
      };
    };
  };
}
