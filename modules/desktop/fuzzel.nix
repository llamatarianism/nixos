{ lib, config, ... }:
let
  c = config.colors;
in
{
  hjem.users.lune.files.".config/fuzzel/fuzzel.ini" = {
    generator = lib.generators.toINI {};
    value = {
      main = {
        font = "Intel One Mono:weight=light:size=12";
        horizontal-pad = 20;
        icon-theme = "MoreWaita";
      };
      colors = {
        background = "${c.white}ff"; 
        text = "${c.brown}ff";
        border = "${c.grey}ff";
        input = "${c.brown}ff";
        prompt = "${c.brown}ff";
        message = "${c.red_l}ff";
        selection = "${c.fg}ff";
        selection-text = "${c.brown}ff";
        selection-match = "${c.orange_l}ff";
        match = "${c.orange_l}ff"; 
      };
      border = {
        radius = 0;
      };
    };
  };
}
