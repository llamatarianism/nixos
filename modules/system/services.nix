{ config, pkgs, ... }:
let
  bg = "1A1B26";
  fg = "C0CAF5";
in
{
  services.udev.extraRules = ''
    KERNEL=="uinput", GROUP="input", TAG+="uaccess"
  '';

  services.displayManager.ly = {
    enable = true;
	  settings = { bigclock = "en"; };
  };
  systemd.services.display-manager = {
     serviceConfig = {
	    ExecStartPre = "${pkgs.coreutils}/bin/printf '%%b' '\\e]P0${bg}\\e]P7${fg}\\ec'";
	  };
  };
  systemd.services."kmsconvt@".restartIfChanged = false;
  
  services.dbus.enable = true;
  
  services.xserver.xkb = {
    layout = "gb";
    variant = "";
  };

  services.gnome.gnome-keyring.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

}
