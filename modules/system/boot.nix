{ inputs, ...}:
{
  imports = [ inputs.bootvine.nixosModules.default ];
  boot = {
    loader.systemd-boot.enable = true;
    loader.systemd-boot.consoleMode = "max";
    loader.efi.canTouchEfiVariables = true;
    kernelModules = [ "uinput" ];
    kernelParams = [ "video=DP-1:2560X1440@60" ];
  };

  services.kmscon.enable = true;
  services.kmscon.config = {
    font-name = "JetBrainsMono Nerd Font Mono";

  };
  services.bootvine.enable = true;
  services.bootvine.kmscon.enable = true;

  # This is to prevent annoying black screen when running nixos-rebuild.
  systemd.services = {
    bootvine = {
      restartIfChanged = false;
      stopIfChanged = false;
      serviceConfig.RemainAfterExit = true;
    };
    bootvine-shutdown = {
      restartIfChanged = false;
      stopIfChanged = false;
    };
  };
}
