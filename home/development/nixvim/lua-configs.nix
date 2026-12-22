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

    vim.opt.rtp:append("${./nvim}")

    require("colorscheme")
    require("plugins")
    require("lsp")
    require("statusline")
    require("autocmd")
    require("diagnostics")
    require("formatting")
    require("commands")

    vim.keymap.set("i", "<Tab>", function()
      return vim.fn.pumvisible() == 1 and "<C-n>" or "<Tab>"
    end, { expr = true, silent = true, desc = "Next completion item" })
    vim.keymap.set("i", "<S-Tab>", function()
      return vim.fn.pumvisible() == 1 and "<C-p>" or "<S-Tab>"
    end, { expr = true, silent = true, desc = "Previous completion item" })
    vim.keymap.set("i", "<C-space>", function()
      vim.lsp.completion.get()
    end, { silent = true, desc = "Trigger LSP completion" })
    vim.keymap.set("i", "<CR>", function()
      if vim.fn.pumvisible() == 1 then
        return "<C-y>"
      else
        return "<CR>"
      end
    end, { expr = true, silent = true, desc = "Select the completion item" })
    vim.keymap.set({ "i", "n" }, "<C-CR>", "<Esc>o", { silent = true, desc = "New line below" })
  '';
}
