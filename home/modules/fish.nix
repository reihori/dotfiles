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
      l = "eza";
      ll = "eza -lg";
      lla = "eza -alg";
    };
    binds = {
      "alt-h".command = "insert_home_widget";
      "alt-h-insert" = {
        name = "alt-h";
        mode = "insert";
        command = "insert_home_widget";
      };
      "alt-j".command = "append_pipe_widget";
      "alt-j-insert" = {
        name = "alt-j";
        mode = "insert";
        command = "append_pipe_widget";
      };
      "alt-l".command = "append_less_widget";
      "alt-l-insert" = {
        name = "alt-l";
        mode = "insert";
        command = "append_less_widget";
      };
      "alt-z".command = "zoxide_interactive_widget";
      "alt-z-insert" = {
        name = "alt-z";
        mode = "insert";
        command = "zoxide_interactive_widget";
      };
    };
    functions = {
      list_after_cd = {
        onVariable = "PWD";
        body = "status is-interactive; and eza -a";
      };
      insert_home_widget = "commandline --insert '~/'";
      append_pipe_widget = ''
        commandline --append ' | '
        commandline --function end-of-buffer
      '';
      append_less_widget = ''
        commandline --append ' &| less'
        commandline --function end-of-buffer
      '';
      zoxide_interactive_widget = ''
        zi
        commandline --function repaint
      '';
    };
    interactiveShellInit = "set -g fish_greeting";
  };
}
