{ pkgs, lib, ... }:
let
  wrappedEza = pkgs.symlinkJoin {
    name = "eza";
    paths = [ pkgs.eza ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/eza \
        --append-flags "--group-directories-first --icons=auto --changed"
    '';
  };
in
  {
  environment.systemPackages = [ wrappedEza ]; 
  hjem.users.lune.files.".config/eza/theme.yml" = {
    generator = lib.generators.toJSON {};
    value = {
      filekinds = {
        normal.foreground = "White";
        directory.foreground = "Blue";
        symlink.foreground = "Cyan";
        executable.foreground = "Green";
      };
      file_type = {
        source = {
          foreground = "White";
          is_bold = false;
        };
        build = {
          foreground = "Magenta";
          is_bold = false;
          is_underline = false;
        };
      };
      users = {
        user_you = {
          foreground = "Cyan";
          is_bold = false;
        };
        user_root = {
          foreground = "Red";
          is_bold = true;
        };
      };
    };
  };
}
