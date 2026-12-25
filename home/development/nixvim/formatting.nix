{ ... }:
{
  programs.nixvim.extraConfigLua = ''
    local function path(buf, ext)
      return buf ~= "" and buf or ("stdin." .. ext)
    end

    local prettier = function(ext)
      return function(buf) return { "prettier", "--stdin-filepath", path(buf, ext) } end
    end

    local formatters = {
      lua = function() return { "stylua", "-" } end,
      nix = function() return { "nixfmt", "-" } end,
      javascript = prettier("js"),
      javascriptreact = prettier("jsx"),
      typescript = prettier("ts"),
      typescriptreact = prettier("tsx"),
      json = prettier("json"),
      jsonc = prettier("jsonc"),
      html = prettier("html"),
      css = prettier("css"),
      scss = prettier("scss"),
      markdown = prettier("md"),
      yaml = prettier("yaml"),
      ["yaml.docker-compose"] = prettier("yaml"),
      python = function(buf) return { "ruff", "format", "--stdin-filename", path(buf, "py"), "-" } end,
      rust = function() return { "rustfmt", "--emit", "stdout" } end,
      sh = function(buf) return { "shfmt", "-filename", path(buf, "sh") } end,
      bash = function(buf) return { "shfmt", "-filename", path(buf, "sh") } end,
      toml = function(buf) return { "taplo", "fmt", "--stdin-filepath", path(buf, "toml"), "-" } end,
    }

    vim.api.nvim_create_autocmd("BufWritePre", {
      group = vim.api.nvim_create_augroup("FormatOnSave", { clear = true }),
      callback = function(args)
        local bufnr = args.buf
        if not vim.bo[bufnr].modifiable or vim.bo[bufnr].readonly then return end
        local formatter = formatters[vim.bo[bufnr].filetype]
        if formatter then
          local bufname = vim.api.nvim_buf_get_name(bufnr)
          local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
          local result = vim.system(formatter(bufname), {
            stdin = table.concat(lines, "\n"),
            text = true,
          }):wait()
          if result.code ~= 0 then
            vim.notify(("Formatter failed: %s"):format(result.stderr or "unknown error"), vim.log.levels.WARN)
            return
          end
          local out = vim.split(result.stdout, "\n", { plain = true })
          if out[#out] == "" then table.remove(out) end
          if not vim.deep_equal(lines, out) then
            vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, out)
          end
          return
        end
        local clients = vim.lsp.get_clients({ bufnr = bufnr, method = "textDocument/formatting" })
        if #clients > 0 then
          vim.lsp.buf.format({
            bufnr = bufnr,
            async = false,
            timeout_ms = 1000,
            filter = function(client) return client:supports_method("textDocument/formatting") end,
          })
        end
      end,
    })
  '';
}
