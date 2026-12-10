{
  programs.nixvim = {
    enable = true;
    globals = {
      mapleader = " ";
      maplocalleader = "\\";
    };
    opts = {
      clipboard = "unnamedplus";
      list = true;
      signcolumn = "yes";
    };
    keymaps = [
      {
        mode = "n";
        key = "<C-n>";
        action = "<Esc>:bnext<CR>";
        options.silent = true;
      }
      {
        mode = "n";
        key = "<C-p>";
        action = "<Esc>:bprevious<CR>";
        options.silent = true;
      }
      {
        mode = "i";
        key = "<C-a>";
        action = "<Esc>I";
      }
      {
        mode = "i";
        key = "<C-e>";
        action = "<Esc>A";
      }
      {
        mode = "i";
        key = "<C-b>";
        action = "<Left>";
      }
      {
        mode = "i";
        key = "<C-f>";
        action = "<Right>";
      }
      {
        mode = [ "n" "i" ];
        key = "<C-s>";
        action = "<Esc>:update<CR>";
        options.silent = true;
      }
      {
        mode = "n";
        key = "<Leader><Space>";
        action = "<cmd>HopWord<CR>";
      }
    ];
    autoCmd = [
      {
        event = "FileType";
        pattern = "fish";
        command = "setlocal shiftwidth=4 tabstop=4 softtabstop=4 expandtab";
      }
      {
        event = "FileType";
        pattern = "lua";
        command = "setlocal shiftwidth=2 tabstop=2 softtabstop=2 expandtab";
      }
      {
        event = "FileType";
        pattern = [ "sh" "zsh" ];
        command = "setlocal shiftwidth=4 tabstop=4 softtabstop=4 expandtab";
      }
      {
        event = "FileType";
        command = "lua pcall(vim.treesitter.start)";
      }
    ];
    colorschemes.catppuccin = {
      enable = true;
      settings.flavour = "mocha";
    };
    colorscheme = "catppuccin";
    plugins = {
      mini = {
        enable = true;
        modules = {
          pairs = {};
          statusline = {};
        };
      };
      hop.enable = true;
    };
  };
}
