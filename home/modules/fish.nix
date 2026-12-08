{
  programs.fzf = {
    fileWidget.fish.command = "";
    changeDirWidget.fish.command = "";
    historyWidget.fish.options = [ "--reverse" ];
  };
  programs.fish = {
    enable = true;
    shellAbbrs = {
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
    shellAliases = {
      l = "eza --group-directories-first";
      la = "eza -a --group-directories-first";
      ll = "eza -lg --group-directories-first --time-style=long-iso";
      lla = "eza -alg --group-directories-first --time-style=long-iso";
      ls = "eza --group-directories-first";
      lt = "eza --tree --group-directories-first";
    };
    interactiveShellInit = ''
      set -g fish_greeting
      function list_after_cd --on-variable PWD
        eza -a --group-directories-first
      end
      function zoxide_interactive_widget
        zi
        commandline --function repaint
      end
      function insert_home_widget
        commandline --insert '~/'
      end
      function append_pipe_widget
        commandline --append ' | '
        commandline --function end-of-buffer
      end
      for mode in default insert
        bind --mode $mode alt-z zoxide_interactive_widget
        bind --mode $mode alt-h insert_home_widget
        bind --mode $mode alt-l append_pipe_widget
      end
    '';
  };
}
