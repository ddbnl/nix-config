{
  pkgs,
  inputs,
  lib,
  ...
}:
{
  home.packages = [
    pkgs.erlang_27
    pkgs.libnotify
    pkgs.inotify-tools
    pkgs.beamMinimal27Packages.elixir_1_17
  ];
}
