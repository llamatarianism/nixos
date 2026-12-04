{ inputs, ... }:
{
  hjem = {
    extraModules = [ inputs.luciole.hjemModules.default ];
    users.lune.programs.luciole = {
      settings.browser.view_mode = "grid";
      enable = true;
    };
  };
}
