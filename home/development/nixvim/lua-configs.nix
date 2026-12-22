{ ... }:
{

  programs.nixvim.extraConfigLua = ''
    vim.g.loaded_perl_provider = 0
    vim.g.loaded_ruby_provider = 0
    vim.g.loaded_node_provider = 0
    vim.g.loaded_python3_provider = 0

    vim.opt.clipboard:append("unnamedplus")
    vim.opt.isfname:append("@-@")
    vim.opt.shortmess:append("c")
    vim.opt.complete = { ".", "w", "b", "u", "o" }

  '';
}
