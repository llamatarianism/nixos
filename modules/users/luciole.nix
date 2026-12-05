{ inputs, pkgs, ... }:
{
  hjem = {
    extraModules = [ inputs.luciole.hjemModules.default ];
    users.lune = {
      programs.luciole = {
        enable = true;
        settings.browser = {
          view_mode = "list";
          corner_radius_scale = 0;
          date_format = "friendly";
        };
      };
      files.".config/luciole/colors.toml".source = (pkgs.formats.toml {}).generate "colors" {
        colors = {
          primary = "#689d6a";
          on_primary = "#fbf1c7";
          primary_container = "#427b58";
          on_primary_container = "#fbf1c7";
          
          secondary = "#458498";
          on_secondary = "#fbf1c7";
          secondary_container = "#076678";
          on_secondary_container = "#fbf1c7";
         
          tertiary = "#d79921";
          on_tertiary = "#fbf1c7";
          tertiary_container = "#b57614";
          on_tertiary_container = "#fbf1c7";
          
          error = "#cc2412";
          on_error = "#fbf1c7";
          error_container = "#9d0006";
          on_error_container = "#fbf1c7";
          
          surface = "#1d2021";
          surface_container_low = "#1d2021";
          surface_container = "#1d2021";
          surface_container_high = "#282828";
          surface_container_highest = "#3c3836";
          on_surface = "#ebdbb2";
          on_surface_variant = "#d5c4a1";
          
          outline_variant = "#464652";
          hover = "#7c6f64";
          on_hover = "#fbf1c7";
          shadow = "#000000";
          scrim = "#000000";
        };
      };
    };
  };
}
