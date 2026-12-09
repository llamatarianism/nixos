{ config, pkgs, inputs, ... }:
{
  environment.systemPackages = with pkgs; [
    libva-utils
    vim
    wget
    git
    stow
    fish
    zip
    unzip
    nix-search-cli
    pavucontrol
    playerctl
  	ffmpeg
  	imagemagick
  	nh
  	tree-sitter
    fzf
    (pkgs.python3.withPackages (python-pkgs: with python-pkgs; [
      requests
      ephem
    ]))
    gpu-screen-recorder
    killall
    gnome-keyring
    jq
    vlc
    foot
    tree
    ripgrep
    wob
    glib
    gsettings-desktop-schemas
    pulseaudio
  ];

  environment.variables = {
    XCURSOR_THEME = "Adwaita";
    XCURSOR_SIZE = "24";
    QT_XCB_GL_INTEGRATION = "none";
    EDITOR = "nvim";
    VISUAL = "nvim";
    TERM = "foot";
  };
}
