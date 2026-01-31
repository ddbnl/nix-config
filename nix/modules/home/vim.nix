{
  pkgs,
  lib,
  inputs,
  ...
}:

{

  home.packages = [
    pkgs.vimPlugins.blink-cmp
  ];
  programs.lazyvim = {
    enable = true;
    configFiles = ./assets/nvim;
    extras = {
      editor.harpoon = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
      editor.leap = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
      editor.mini_files = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
      lang = {
        nix = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        docker = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        dotnet = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        elixir = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        json = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        rust = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        tailwind = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        toml = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
      };
      ui.dashboard_nvim = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
      util.project = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
    };
    treesitterParsers = with pkgs.vimPlugins.nvim-treesitter.grammarPlugins; [
      eex
      heex
      elixir
    ];
    extraPackages = with pkgs; [
      vimPlugins.blink-cmp
      nixd
      nil
      statix
      alejandra
      rustc
      cargo
      gcc
      tree-sitter
      docker-language-server
      docker-compose-language-service
      lua
      omnisharp-roslyn
      tailwindcss-language-server
      lua-language-server
      vscode-json-languageserver
      fsautocomplete
      csharpier
      tailwindcss
      fantomas
      netcoredbg
    ];
  };
}
