{ pkgs, ... }:

{
  xdg.enable = true;

  home = {
    stateVersion = "26.05";
    packages = [ pkgs.trash-cli ];
    sessionVariables = {
      LANG = "en_US.UTF-8";
      LC_COLLATE = "C";
      LC_TIME = "C";
      EDITOR = "nvim";
      VISUAL = "nvim";
    };
  };

  programs = {
    bat.enable = true;
    codex.enable = true;
    eza.enable = true;
    fastfetch.enable = true;
    fd.enable = true;
    fzf = {
      enable = true;
      fileWidget.zsh.command = "";
      changeDirWidget.zsh.command = "";
      historyWidget.zsh.options = [
        "--reverse"
        "--with-nth=2.."
      ];
    };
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
    tmux.enable = true;
    uv.enable = true;
    zoxide.enable = true;
    zsh = {
      enable = true;
      autosuggestion = {
        enable = true;
        strategy = [ "history" "completion" ];
      };
      syntaxHighlighting.enable = true;
      history = {
        size = 100000;
        save = 100000;
        extended = true;
        share = true;
      };
      zsh-abbr = {
        enable = true;
        abbreviations = {
          c = "cd";
          h = "history";
          b = "bat";
          g = "git";
          ga = "git add";
          gaa = "git add --all";
          gau = "git add --update";
          gb = "git branch";
          gc = "git commit";
          gd = "git diff";
          gds = "git diff --staged";
          gl = "git log";
          glg = "git log --oneline --all --graph";
          glo = "git log --oneline";
          glp = "git log --patch";
          gr = "git restore";
          gs = "git status";
          gw = "git switch";
          t = "tmux";
          rm = "trash-put -v";
          v = "nvim";
        };
      };
      profileExtra = ''
        source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
      '';
      shellAliases = {
        l = "eza --group-directories-first";
        la = "eza -a --group-directories-first";
        ll = "eza -lg --group-directories-first --time-style=long-iso";
        lla = "eza -alg --group-directories-first --time-style=long-iso";
        ls = "eza --group-directories-first";
        lt = "eza --tree --group-directories-first";
      };
      initContent = ''
        autoload -Uz add-zsh-hook
        function list_after_cd() {
          eza -a --group-directories-first
        }
        add-zsh-hook chpwd list_after_cd
        function zoxide_interactive_widget() {
          zle -I
          zi
          zle reset-prompt
        }
        function insert_home_widget() {
          LBUFFER+='~/'
        }
        function append_pipe_widget() {
          BUFFER+=' | '
          CURSOR=''${#BUFFER}
        }
        zle -N zoxide_interactive_widget
        zle -N insert_home_widget
        zle -N append_pipe_widget
        for keymap in emacs viins; do
          bindkey -M "$keymap" '^[z' zoxide_interactive_widget
          bindkey -M "$keymap" '^[h' insert_home_widget
          bindkey -M "$keymap" '^[l' append_pipe_widget
        done
      '';
    };
  };
}
