{ lib, ... }:
{
  hjem.users.lune.files.".config/wob/wob.ini" = {
    generator = lib.generators.toINIWithGlobalSection {};
    value = {
      globalSection = {
        background_color = "282828";
        bar_color = "fbf1c7";
        border_color = "fbf1c7";
        anchor = "top center";
        margin = 12;
      };
      sections = {
        output = { border_size = 4; };
      };
    };
  };
}
