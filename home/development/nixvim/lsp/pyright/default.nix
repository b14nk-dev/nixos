{ lib, ... }:
let
  body = lib.concatStringsSep "\n" (
    map builtins.readFile [
      ./utils.lua
      ./poetry.lua
      ./conda.lua
      ./find.lua
    ]
  );
in
{
  programs.nixvim.lsp.servers.pyright = {
    enable = true;
    config = {
      cmd = [
        "pyright-langserver"
        "--stdio"
      ];
      filetypes = [ "python" ];
      capabilities.window.workDoneProgress = false;
      root_markers = [
        "pyrightconfig.json"
        "pyproject.toml"
        "requirements.txt"
        "setup.py"
        ".git"
      ];
      settings = {
        pyright.disableTaggedHints = true;
        python.analysis = {
          autoSearchPaths = true;
          useLibraryCodeForTypes = true;
          diagnosticMode = "openFilesOnly";
        };
      };
      before_init.__raw = ''
        function(_, config)
        ${body}
        end
      '';
    };
  };
}
