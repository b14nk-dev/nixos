{ ... }:
{
  programs.nixvim.lsp.servers.eslint.config.handlers = {
    "eslint/openDoc".__raw = ''
      function(_, result)
        if result ~= nil then
          vim.ui.open(result.url)
        end
        return {}
      end
    '';
    "eslint/confirmESLintExecution".__raw = ''
      function()
        return 4
      end
    '';
    "eslint/probeFailed".__raw = ''
      function()
        return {}
      end
    '';
    "eslint/noLibrary".__raw = ''
      function()
        return {}
      end
    '';
  };
}
