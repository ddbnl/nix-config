{
  pkgs,
  inputs,
  lib,
  ...
}:
{
  home.packages = [
    pkgs.rust-bin.nightly.latest.default
  ];
}
