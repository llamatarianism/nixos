{ pkgs, ... }:
{
  users.users.lune.packages = with pkgs; [
    tidal-cycles-full
    pipewire.jack
  ];
}
