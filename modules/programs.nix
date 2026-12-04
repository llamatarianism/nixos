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

  programs.dconf = {
    enable = true;
    profiles.user.databases = [
      {
        settings."org/gnome/desktop/interface" = {
          font-name = "IntoneMono Nerd Font 12";
        };
      }
    ];
  };
}
