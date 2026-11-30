{ pkgs, ... }:
{
  programs.tack.enable = true;
  programs.steam.enable = true;
  programs.steam.extraPackages = [ pkgs.adwaita-icon-theme ];

  programs.fish.enable = true;

  programs.gpu-screen-recorder = {
    enable = true;
    ui.enable = true;
  };
}
