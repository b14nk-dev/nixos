{ ... }:
{
  programs.nixvim.lsp.servers.harper_ls = {
    enable = true;
    config = {
      cmd = [
        "harper-ls"
        "--stdio"
      ];
      filetypes = [
        "bash"
        "gitcommit"
        "html"
        "javascript"
        "javascriptreact"
        "lua"
        "markdown"
        "rust"
        "sh"
        "text"
        "toml"
        "typescript"
        "typescriptreact"
        "yaml"
      ];
      root_markers = [ ".git" ];
      settings."harper-ls" = {
        __raw = "vim.empty_dict()";
      };
    };
  };
}
