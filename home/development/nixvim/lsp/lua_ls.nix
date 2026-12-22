{ ... }:
{
  programs.nixvim.lsp.servers.lua_ls = {
    enable = true;
    config = {
      cmd = [ "lua-language-server" ];
      filetypes = [ "lua" ];
      root_markers = [
        [
          ".emmyrc.json"
          ".luarc.json"
          ".luarc.jsonc"
        ]
        [
          ".luacheckrc"
          ".stylua.toml"
          "stylua.toml"
          "selene.toml"
          "selene.yml"
        ]
        [ ".git" ]
      ];
      settings.Lua = {
        runtime.version = "LuaJIT";
        codeLens.enable = false;
        hint = {
          enable = true;
          semicolon = "Disable";
        };
        workspace = {
          library = [
            { __raw = "vim.env.VIMRUNTIME"; }
            { __raw = ''vim.fn.stdpath("config")''; }
            "/run/current-system/sw/share/hypr/stubs"
          ];
          checkThirdParty = false;
        };
      };
    };
  };
}
