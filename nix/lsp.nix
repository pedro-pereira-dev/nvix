{lib, ...}: let
  lang = {
    enable = true;
    treesitter.enable = true;
    lsp.enable = true;
    format.enable = true;
  };
in {
  config.vim = {
    treesitter = {
      enable = true;
      autotagHtml = true;
      textobjects.enable = true;
    };

    languages = {
      bash = lang // {extraDiagnostics.enable = true;};
      lua = lang // {extraDiagnostics.enable = true;};
      css = lang;
      scss = lang // {extraDiagnostics.enable = true;};
      json = lang;
      yaml = lang;
      typescript = lang;
      vue = lang;
    };

    formatter.conform-nvim.setupOpts = {
      format_on_save = lib.mkLuaInline ''
        function(bufnr)
          if vim.b[bufnr].disable_autoformat then return end
          return { lsp_format = "fallback", timeout_ms = 500 }
        end
      '';
    };
  };
}
