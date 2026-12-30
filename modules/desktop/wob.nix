{ pkgs, lib, config, ... }:
let
  c = config.colors;
in
{
  systemd.user.sockets.wob = {
    description = "Wayland Overlay Bar socket";
    wantedBy = [ "sockets.target" ];
    socketConfig = {
      ListenFIFO = "%t/wob.sock";
      SocketMode = "0600";
    };
  };

  systemd.user.services.wob = {
    description = "Wayland Overlay Bar";
    after = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    serviceConfig = {
      StandardInput = "socket";
      ExecStart = "${pkgs.wob}/bin/wob";
      Restart = "on-failure";
    };
  };
  hjem.users.lune.files.".config/wob/wob.ini" = {
    generator = lib.generators.toINIWithGlobalSection {};
    value = {
      globalSection = {
        background_color = "${c.bg}ff";
        bar_color = "${c.white}ff";
        border_color = "${c.white}ff";
        anchor = "top center";
        margin = 12;
      };
      sections = {
        output = { border_size = 4; };
      };
    };
  };
}
