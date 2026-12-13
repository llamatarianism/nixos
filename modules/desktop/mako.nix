{ lib, config, ... }:
let
  c = config.colors;
in
{
  hjem.users.lune.files.".config/mako/config" = {
    generator = lib.generators.toKeyValue { };
    value = {
      background-color = "#${c.white}ff";
      text-color = "#${c.bg_h}ff";
      border-color = "#${c.grey}";
      border-size = "1";
      border-radius = "0";
      font = "monospace 12";
      margin = "10";
      padding = "10";
      max-icon-size = "32";
      default-timeout = "5000";
      height = "200";
      width = "400";
    };
  };
}
