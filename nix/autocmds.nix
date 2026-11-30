{lib, ...}: let
  inherit (lib.nvim.dag) entryAnywhere;
in {
  config.vim = {
    autocmds = [
      {
        event = ["TextYankPost"];
        callback = lib.mkLuaInline "function() vim.highlight.on_yank() end";
        desc = "Highlight yanked text";
      }
      {
        event = ["CmdlineLeave"];
        callback = lib.mkLuaInline ''
          function()
            local cmd = vim.fn.getcmdline()
            local commands = { "cn", "cp", "cfirst", "clast" }
            if vim.tbl_contains(commands, cmd) then vim.fn.setcmdline(cmd .. " | norm zzzv") end
          end
        '';
        desc = "Center after quickfix navigation";
      }
    ];

    luaConfigRC.saveWithoutFormatting = entryAnywhere ''
      vim.api.nvim_create_user_command("SaveWithoutFormatting", function()
        vim.b.disable_autoformat = true
        vim.cmd.write()
        vim.b.disable_autoformat = false
      end, {})
    '';
  };
}
