{lib, ...}: {
  config.vim = {
    theme = {
      enable = true;
      name = "rose-pine";
      style = "main";
      transparent = true;
    };

    fzf-lua = {
      enable = true;
      setupOpts = {
        buffers = {
          actions."ctrl-x" = false;
          prompt = "";
        };
        files = {
          cwd_prompt = false;
          formatter = "path.filename_first";
          prompt = false;
        };
        fzf_colors = true;
        fzf_opts."--cycle" = true;
        grep = {
          actions."ctrl-g" = false;
          hidden = true;
          prompt = "";
          rg_opts = ''--color=always --column --glob="!.git" --line-number --max-columns=4096 --no-heading --smart-case -e'';
        };
        keymap.fzf = {
          "alt-enter" = "select-all+accept";
          "shift-tab" = "up";
          tab = "down";
        };
        winopts = {
          border = "single";
          height = 0.9;
          width = 140;
          preview = {
            border = "single";
            layout = "vertical";
            vertical = "down:70%";
          };
        };
      };
    };

    utility.oil-nvim = {
      enable = true;
      setupOpts = {
        confirmation = {
          width = 140;
          border = "single";
        };
        keymaps = {
          "<cr>" = "actions.select";
          "<esc>" = "actions.close";
          h = "actions.parent";
          l = "actions.select";
          q = "actions.close";
        };
        lsp_file_methods.enabled = false;
        progress = {
          width = 140;
          border = "single";
        };
        skip_confirm_for_simple_edits = true;
        use_default_keymaps = false;
        view_options = {
          show_hidden = true;
          natural_order = false;
        };
        win_options.signcolumn = "yes";
      };
    };

    statusline.lualine = {
      enable = true;
      setupOpts = {
        options.theme = lib.mkLuaInline ''
          (function()
            local theme = require("lualine.themes.auto")
            for _, mode in ipairs({ "command", "inactive", "insert", "normal", "replace", "visual" }) do
              for _, section in ipairs({ "a", "b", "c" }) do
                theme[mode][section].bg = "#000"
              end
            end
            return theme
          end)()
        '';
        inactive_sections = {
          lualine_a = [(lib.mkLuaInline ''{ "filename", color = "NonText", file_status = false, path = 1 }'')];
          lualine_b = [];
          lualine_c = [];
          lualine_x = [];
          lualine_y = [];
          lualine_z = [
            (lib.mkLuaInline ''{ "location", color = "NonText" }'')
            (lib.mkLuaInline ''{ "progress", color = "NonText" }'')
          ];
        };
        sections = {
          lualine_a = [(lib.mkLuaInline ''{ "filename", color = "LineNr", file_status = false, path = 1 }'')];
          lualine_b = [(lib.mkLuaInline ''{ function() return vim.bo.modified and "changed" or "" end, color = "Bold" }'')];
          lualine_c = [(lib.mkLuaInline ''{ "diagnostics", color = { bg = "#000" } }'')];
          lualine_x = [
            (lib.mkLuaInline ''{ "lsp_status", color = "LineNr" }'')
            (lib.mkLuaInline ''{ "filetype", color = "LineNr" }'')
          ];
          lualine_y = [(lib.mkLuaInline ''{ "branch", color = "CursorLineNr" }'')];
          lualine_z = [
            (lib.mkLuaInline ''{ "location", color = "LineNr" }'')
            (lib.mkLuaInline ''{ "progress", color = "LineNr" }'')
          ];
        };
      };
    };

    dashboard.dashboard-nvim = {
      enable = true;
      setupOpts.config = {
        disable_move = true;
        footer = [
          "~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
          ""
          "pedro-pereira-dev | https://pedro-pereira-dev.github.io"
        ];
        header = [
          " ██████╗ ███████╗███╗   ██╗████████╗ ██████╗  ██████╗ ██╗   ██╗██╗███╗   ███╗"
          "██╔════╝ ██╔════╝████╗  ██║╚══██╔══╝██╔═══██╗██╔═══██╗██║   ██║██║████╗ ████║"
          "██║  ███╗█████╗  ██╔██╗ ██║   ██║   ██║   ██║██║   ██║██║   ██║██║██╔████╔██║"
          "██║   ██║██╔══╝  ██║╚██╗██║   ██║   ██║   ██║██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║"
          "╚██████╔╝███████╗██║ ╚████║   ██║   ╚██████╔╝╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║"
          " ╚═════╝ ╚══════╝╚═╝  ╚═══╝   ╚═╝    ╚═════╝  ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝"
          ""
          (lib.mkLuaInline ''"" .. vim.fn.getcwd():gsub(vim.env.HOME, "~")'')
          ""
        ];
        mru.enable = false;
        project.enable = false;
        shortcut = [
          {key = "o"; group = "fg"; action = "FzfLua files cwd_prompt=false"; desc = "󰍉 Open";}
          {key = "e"; group = "fg"; action = "Oil --preview"; desc = " Explore";}
          {key = "q"; group = "fg"; action = "cq"; desc = " Reload";}
        ];
      };
    };
  };
}
