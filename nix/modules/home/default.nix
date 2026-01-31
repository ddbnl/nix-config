{ ... }:
{
  imports = [
    ./terminals/tmux.nix
    ./terminals/ghostty.nix
    ./cli/bat.nix
    ./cli/btop.nix
    ./cli/bottom.nix
    ./cli/eza.nix
    ./cli/fzf.nix
    ./cli/git.nix
    ./cli/htop.nix
    ./cli/tealdeer.nix
    ./firefox
    ./yazi
    ./overview.nix
    ./vim.nix
    ./languages/elixir.nix
    ./languages/rust.nix
  ];
}
