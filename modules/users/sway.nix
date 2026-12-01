{ pkgs, ... }:
{
  users.users.lune.packages = with pkgs; [ autotiling ];
  programs.sway.enable = true;
  hjem.users.lune.files.".config/sway/config".source = ./config;
}
