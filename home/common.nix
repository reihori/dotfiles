{ pkgs, ... }:

{
  imports = [
    ./modules/bash.nix
    ./modules/fish.nix
  ];

  xdg.enable = true;

  home = {
    stateVersion = "26.05";
    backupFileExtension = "bak";
    sessionVariables = {
      LANG = "en_US.UTF-8";
      LC_COLLATE = "C";
      LC_TIME = "C";
      EDITOR = "nvim";
      VISUAL = "nvim";
    };
    packages = with pkgs; [
      ffmpeg
      imagemagick
      trash-cli
    ];
  };

  programs = {
    bat.enable = true;
    codex.enable = true;
    eza = {
      enable = true;
      extraOptions = [
        "--group-directories-first"
        "--time-style=long-iso"
      ];
    };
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
    nixvim.enable = true;
    ripgrep.enable = true;
    starship = {
      enable = true;
      settings = {
        format = "$username$hostname$directory$git_branch$git_status$line_break$jobs$status$character";
        git_branch.symbol = "";
        status = {
          format = "[$status]($style) ";
          disabled = false;
        };
        character = {
          success_symbol = "[>](bold green)";
          error_symbol = "[>](bold red)";
        };
      };
    };
    tmux = {
      enable = true;
      prefix = "C-a";
      escapeTime = 50;
      mouse = true;
      keyMode = "vi";
      extraConfig = ''
        bind s split-window -v
        bind v split-window -h
        bind h select-pane -L
        bind j select-pane -D
        bind k select-pane -U
        bind l select-pane -R
        set -g status-right ""
      '';
    };
    zoxide.enable = true;
  };
}
