{ config, pkgs, inputs, ... }:
{
  environment.variables = {
    XCURSOR_THEME = "Adwaita";
    XCURSOR_SIZE = "24";
    QT_XCB_GL_INTEGRATION = "none";
    EDITOR = "nvim";
    VISUAL = "nvim";
    TERM = "foot";
    NH_FLAKE = "$HOME/.config/nixos";
  };

  environment.shellAliases = {
    ls = "eza";
    l = "eza -l";
    la = "eza -la";
    search = "nix-search";
    cal = "khal calendar";
    factor = "factor -run=listener";
  };
}
