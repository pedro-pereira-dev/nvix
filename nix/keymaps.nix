{lib, ...}: let
  map = mode: key: action: desc: opts:
    {inherit mode key action desc;} // opts;
  lua = expr: lib.mkLuaInline expr;
in {
  config.vim.keymaps = [
    # custom commands
    (map "t" "<m-esc>" "<c-\\><c-n>" "Exit terminal mode" {})
    (map "n" "<m-q>" ":bwipeout<cr>" "Close buffer" {})
    (map "n" "<m-Q>" "<c-w>q" "Quit buffer" {})

    # overridden defaults
    (map "n" "<esc>" ":nohlsearch<cr>" "Clear search highlights" {})
    (map "n" "<tab>" ":b#<cr>zzzv" "Go to previous buffer" {})

    # centered navigation
    (map "n" "<c-d>" "<c-d>zzzv" "Center half page down" {})
    (map "n" "<c-u>" "<c-u>zzzv" "Center half page up" {})
    (map "n" "N" "'nN'[v:searchforward].'zzzv'" "Center previous occurrence" {expr = true;})
    (map "n" "n" "'Nn'[v:searchforward].'zzzv'" "Center next occurrence" {expr = true;})
    (map "n" "{" "{zzzv" "Center previous paragraph" {})
    (map "n" "}" "}zzzv" "Center next paragraph" {})

    # clipboard
    (map ["n" "v"] "<leader>p" "\"+p" "Paste from clipboard" {})
    (map ["n" "v"] "<leader>y" "\"+y" "Yank to clipboard" {})

    # search
    (map "n" "<leader>f" ":FzfLua grep_project<cr>" "Search word" {})
    (map "v" "<leader>f" ":FzfLua grep_cword<cr>" "Search word" {})

    # pickers and explorer
    (map "n" "<leader>e" ":Oil --preview<cr>" "Explore files" {})
    (map "n" "<leader><tab>" ":FzfLua buffers<cr>" "Buffers" {})
    (map "n" "<leader>o" ":FzfLua files<cr>" "Open file" {})
    (map "n" "<leader>gs" ":FzfLua git_status<cr>" "Git status" {})
    (map "n" "<leader>gb" ":FzfLua git_branches<cr>" "Git branches" {})
    (map "n" "<leader>h" ":FzfLua highlights<cr>" "Highlights" {})

    # misc
    (map "n" "<leader>r" ":source %<cr>" "Reload file" {})
    (map "n" "<leader>i" ":Inspect<cr>" "Inspect" {})

    # tmux navigation
    (map "n" "<m-h>" ":TmuxNavigateLeft<cr>" "Navigate left" {})
    (map "n" "<m-j>" ":TmuxNavigateDown<cr>" "Navigate down" {})
    (map "n" "<m-k>" ":TmuxNavigateUp<cr>" "Navigate up" {})
    (map "n" "<m-l>" ":TmuxNavigateRight<cr>" "Navigate right" {})
  ];
}
