{ pkgs, ... }:

{
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    bat
    chezmoi
    codex
    eza
    fastfetch
    fd
    ffmpeg
    fzf
    gh
    git
    neovim
    ripgrep
    starship
    uv
    zoxide
  ];
}
