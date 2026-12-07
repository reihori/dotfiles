{ pkgs, ... }:

{
  home.stateVersion = "26.05";

  programs = {
    bat.enable = true;
    codex.enable = true;
    eza.enable = true;
    fastfetch.enable = true;
    fd.enable = true;
    fzf.enable = true;
    gh.enable = true;
    git = {
      enable = true;
      settings = {
        user = {
          name = "reihori";
          email = "151887312+reihori@users.noreply.github.com";
        };
        init.defaultBranch = "main";
      };
    };
    neovim.enable = true;
    ripgrep.enable = true;
    starship.enable = true;
    uv.enable = true;
    zoxide.enable = true;
    zsh.enable = true;
  };
}
