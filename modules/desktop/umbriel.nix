{ pkgs, inputs, ... }:
{
  imports = [ inputs.umbriel.nixosModules.default ];
  programs.umbriel.enable = true;

  hjem.users.lune.files.".config/umbriel/config.toml".source = (pkgs.formats.toml {}).generate "foo" {
    general.autostart = [
      "waybar"
      "mako"
      "keyd-application-mapper -dv"
      "bw serve --hostname 127.0.0.1 --port 8087"
      "wallpaper_random"
      "foot --server"
      "systemctl --user restart xremap"
    ];
    general.show_cheatsheet = false;
    
    input = {
      keyboard.layout = "gb";
      focus.follows_mouse = "sloppy";
      cursor.theme = "Adwaita";
    };

    output."lg electronics lg ultragear 103ntvsgk735" = {
      mode = "2560x1440@144";
      workspace_axis = "horizontal";
      min_workspaces = 3;
    };

    layout = {
      mode = "dwindle";
      gap = 20;
      struts.bottom = -8;
      dwindle.new_toward_cursor = true;
    };

    window_rule = [
      {
        blur = true;
        blur_optimized = true;
        blur_ignore_alpha = 0.01;
      }
      {
        match.app_id = "steam";
        default_floating = true;
      }
      {
        match.title = "Steam";
        default_floating = false;
      }
      {
        match.title = "nsxiv";
        default_floating = true;
        default_floating_size_px = { width = 600; height = 600; };
        default_position = { x = 112; y = 0; anchor = "center"; };
      }
    ];

    overview = {
      background_blur = false;
      workspace_wallpaper = false;
      shortcuts = false;
    };

    colors.border = {
      focused = "#7c6f64ff";
      unfocused = "#504945";
    };

    colors.overview = {
      workspace_background = "#ffffff00";
      background_tint = "#ffffff00";
    };

    appearance = {
      corner_radius = 0;
      border_width  = 0;
      drag_opacity  = 0.6;
      shadow = {
        enabled = true;
        softness = 0;
        offset_x = 4;
        offset_y = 4;
      };
      blur = {
        enabled = true;
        optimized = false;
        passes = 2;
        radius = 5;
        client_requests = false;
        noise = 0.05;
        contrast = 0.6;
        brightness = 0.75;
        saturation = 1;
      };
    };


    animation = {
      enabled = false;
      dim_unfocused = {
        enabled = true;
        dim = 0.1;
      };
      beziers = {
        md3_standard = [ 0.2  0.0 0.0 1.0  ];
        md3_decel    = [ 0.05 0.7 0.1 1.0  ];
        md3_accel    = [ 0.3  0.0 0.8 0.15 ];
      };

      windows_in = {
        style = "zoom";
        curve = "md3_decel";
        duration_ms = 300;
        scale = 0.85;
      };

      windows_out = {
        curve = "md3_accel";
        duration_ms = 150;
      };

      windows_move = {
        curve = "md3_standard";
        duration_ms = 300;
      };

      workspaces = {
        curve = "md3_standard";
        duration_ms = 300;
      };

      layers = {
        curve = "md3_decel";
        duration_ms = 300;
      };
    };

    keybinds = {
      "Mod+Q"         = "spawn footclient";
      "Mod+C"         = "window-close";
      "Mod+R"         = "spawn launcher";
      "Mod+D"         = "spawn power_menu";
      "Mod+E"         = "spawn quick_edit";
      "Mod+W"         = "spawn wallpaper_selector";
      "Mod+H"         = "window-focus-left";
      "Mod+J"         = "window-focus-down";
      "Mod+K"         = "window-focus-up";
      "Mod+L"         = "window-focus-right";
      "Mod+Shift+H"   = "window-move-left";
      "Mod+Shift+J"   = "window-move-down";
      "Mod+Shift+K"   = "window-move-up";
      "Mod+Shift+L"   = "window-move-right";
      "Mod+Shift+W"   = "spawn wallpaper_random";
      "Mod+WheelUp"   = "workspace-previous";
      "Mod+WheelDown" = "workspace-next";
      "Mod+P"         = "spawn bitwarden_server";
      "Mod+S"         = "spawn screenshot";
      "Mod+Shift+S"   = "spawn screenshot 1";
      "Mod+Left"      = "spawn volume 1";
      "Mod+Right"     = "spawn volume";
      "Mod+Tab"       = "spawn playerctl next";
      "Mod+Backspace" = "spawn playerctl previous";
      "Mod+Space"     = "spawn playerctl play-pause";
      "Mod+Alt+Right" = "column-focus-tab-next";
      "Mod+V"         = "window-toggle-floating";
      "Mod+M"         = "spawn footclient -T rmpc rmpc";
      "Mod+F"         = "window-toggle-fullscreen";
      "Mod+1"         = "workspace-switch --index 1";
      "Mod+2"         = "workspace-switch --index 2";
      "Mod+3"         = "workspace-switch --index 3";
      "Mod+4"         = "workspace-switch --index 4";
      "Mod+5"         = "workspace-switch --index 5";
      "Mod+6"         = "workspace-switch --index 6";
      "Mod+7"         = "workspace-switch --index 7";
      "Mod+8"         = "workspace-switch --index 8";
      "Mod+9"         = "workspace-switch --index 9";
      "Mod+Shift+1"   = "window-move-to-workspace --index 1";
      "Mod+Shift+2"   = "window-move-to-workspace --index 2";
      "Mod+Shift+3"   = "window-move-to-workspace --index 3";
      "Mod+Shift+4"   = "window-move-to-workspace --index 4";
      "Mod+Shift+5"   = "window-move-to-workspace --index 5";
      "Mod+Shift+6"   = "window-move-to-workspace --index 6";
      "Mod+Shift+7"   = "window-move-to-workspace --index 7";
      "Mod+Shift+8"   = "window-move-to-workspace --index 8";
      "Mod+Shift+9"   = "window-move-to-workspace --index 9";
    };
  };
}
