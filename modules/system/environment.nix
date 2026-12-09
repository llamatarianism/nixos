{ config, pkgs, inputs, ... }:
{
  environment.variables = {
    XCURSOR_THEME = "Adwaita";
    XCURSOR_SIZE = "24";
    QT_XCB_GL_INTEGRATION = "none";
    EDITOR = "nvim";
    VISUAL = "nvim";
    TERM = "foot";
  };
}
