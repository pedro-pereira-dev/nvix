{lib, pkgs, ...}: {
  config.vim = {
    autocomplete.blink-cmp = {
      enable = true;
      setupOpts = {
        cmdline.keymap = {
          "<cr>" = ["accept_and_enter" "fallback"];
          "<space>" = [(lib.mkLuaInline "function(cmp) cmp.hide() end") "fallback"];
          "<tab>" = ["show_and_insert" "select_next"];
        };
        completion.menu.draw.treesitter = ["lsp"];
        fuzzy.sorts = ["exact" "score" "sort_text"];
        keymap = {
          preset = "enter";
          "<S-Tab>" = ["select_prev" "snippet_backward" "fallback"];
          "<Tab>" = ["select_next" "snippet_forward" "fallback"];
        };
      };
    };

    mini = {
      pairs.enable = true;
      ai.enable = true;
      splitjoin.enable = true;
    };

    # no nvf module
    extraPlugins.vim-tmux-navigator = {
      package = pkgs.vimPlugins.vim-tmux-navigator;
    };
    extraPlugins.quicker = {
      package = pkgs.vimPlugins.quicker-nvim;
      setup = "require('quicker').setup({})";
    };
  };
}
