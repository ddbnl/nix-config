{
  pkgs,
  inputs,
  lib,
  ...
}:
{

  programs.firefox = {
    enable = true;
    policies = {
      DefaultDownloadDirectory = "\${home}/Downloads";
    };
    profiles.default = {
      id = 0;
      name = "Default";
      settings = { };
      extensions = [
        inputs.firefox-addons.packages.${pkgs.system}.vimium
        inputs.firefox-addons.packages.${pkgs.system}.ublock-origin
      ];
    };

  };
}
