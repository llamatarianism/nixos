{ lib, ... }:
{
  options.colors = lib.mkOption {
    type = lib.types.attrsOf lib.types.str;
    default = {
      bg       = "1d2021"; #   #1d2021
      bg_h     = "282828"; #   #282828
      fg       = "e2cca9"; #   #e2cca9
      white    = "fbf1c7"; #   #fbf1c7
      grey     = "7c6f64"; #   #7c6f64
      brown    = "514036"; #   #514036
      red_l    = "cc2412"; #   #cc2412
      red      = "f2594b"; #   #f2594b
      red_h    = "ff6658"; #   #ff6658
      green    = "b0b846"; #   #b0b846
      green_h  = "c3cb4c"; #   #c3cb4c
      blue     = "80aa9e"; #   #80aa9e
      blue_h   = "86bdae"; #   #86bdae
      yellow   = "e9b143"; #   #e9b143
      yellow_h = "f5be51"; #   #f5be51
      purple   = "d3869b"; #   #d3869b
      purple_h = "e192a7"; #   #e192a7
      orange_l = "d65d0e"; #   #d65d0e
      orange   = "f28534"; #   #f28534
      orange_h = "fd9342"; #   #fd9342
      aqua     = "8bba7f"; #   #8bba7f
      aqua_h   = "95cc87"; #   #95cc87
    };
  };
}
