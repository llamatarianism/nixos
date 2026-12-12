{ lib, config, ... }:
let
  c = config.colors;
in
{
  hjem.users.lune.files.".config/wob/wob.ini" = {
    generator = lib.generators.toINIWithGlobalSection {};
    value = {
      globalSection = {
        background_color = c.bg;
        bar_color = c.white;
        border_color = c.white;
        anchor = "top center";
        margin = 12;
      };
      sections = {
        output = { border_size = 4; };
      };
    };
  };
}
