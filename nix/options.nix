{lib, ...}: {
  config.vim = {
    globals = {
      mapleader = " ";
      maplocalleader = " ";
    };

    options = {
      # appearance
      cursorline = true;
      ruler = false;
      scrolloff = 15;
      signcolumn = "yes";
      termguicolors = true;
      winborder = "single";
      # splits
      splitbelow = true;
      splitright = true;
      # line numbers
      number = true;
      numberwidth = 4;
      relativenumber = true;
      # search
      ignorecase = true;
      smartcase = true;
      # wrap and indentation
      linebreak = true;
      smartindent = true;
      # tabs as spaces
      expandtab = true;
      shiftwidth = 2;
      softtabstop = 2;
      tabstop = 2;
      # timings
      timeoutlen = 5000;
      updatetime = 50;
    };

    diagnostics = {
      enable = true;
      config.virtual_text = true;
    };

    # only the keymaps defined in this repo
    vendoredKeymaps.enable = false;
  };
}
