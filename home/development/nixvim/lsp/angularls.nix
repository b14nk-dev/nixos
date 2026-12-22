{ ... }:
{
  programs.nixvim.lsp.servers.angularls = {
    enable = true;
    config = {
      # ngserver resolves TypeScript and @angular/language-service from probe
      # locations, so they have to point at the project root instead of the
      # static empty defaults (which make the server exit on startup).
      cmd.__raw = ''
        function(dispatchers, config)
          local root = config.root_dir or vim.fn.getcwd()
          return vim.lsp.rpc.start({
            "ngserver",
            "--stdio",
            "--tsProbeLocations",
            root,
            "--ngProbeLocations",
            root,
          }, dispatchers, { cwd = root })
        end
      '';
      filetypes = [
        "typescript"
        "typescriptreact"
        "html"
      ];
      # Only start inside an actual Angular workspace: the server needs
      # `angular.json` to resolve the project, and this keeps ts_ls / html the
      # only servers for non-Angular projects.
      root_markers = [ "angular.json" ];
      init_options.hostInfo = "neovim";
    };
  };
}
