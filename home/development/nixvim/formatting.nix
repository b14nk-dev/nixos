{ ... }:
{
  programs.nixvim.extraConfigLua = ''
    local function formatter_path(bufname, extension)
    	if bufname ~= "" then
    		return bufname
    	end

    	return "stdin." .. extension
    end

    local formatters = {
    	lua = function()
    		return { "stylua", "-" }
    	end,

    	nix = function()
    		return { "nixfmt", "-" }
    	end,
    	javascript = function(bufname)
    		return { "prettier", "--stdin-filepath", formatter_path(bufname, "js") }
    	end,
    	javascriptreact = function(bufname)
    		return { "prettier", "--stdin-filepath", formatter_path(bufname, "jsx") }
    	end,
    	typescript = function(bufname)
    		return { "prettier", "--stdin-filepath", formatter_path(bufname, "ts") }
    	end,
    	typescriptreact = function(bufname)
    		return { "prettier", "--stdin-filepath", formatter_path(bufname, "tsx") }
    	end,
    	json = function(bufname)
    		return { "prettier", "--stdin-filepath", formatter_path(bufname, "json") }
    	end,
    	jsonc = function(bufname)
    		return { "prettier", "--stdin-filepath", formatter_path(bufname, "jsonc") }
    	end,
    	html = function(bufname)
    		return { "prettier", "--stdin-filepath", formatter_path(bufname, "html") }
    	end,
    	css = function(bufname)
    		return { "prettier", "--stdin-filepath", formatter_path(bufname, "css") }
    	end,
    	scss = function(bufname)
    		return { "prettier", "--stdin-filepath", formatter_path(bufname, "scss") }
    	end,
    	markdown = function(bufname)
    		return { "prettier", "--stdin-filepath", formatter_path(bufname, "md") }
    	end,
    	yaml = function(bufname)
    		return { "prettier", "--stdin-filepath", formatter_path(bufname, "yaml") }
    	end,
    	["yaml.docker-compose"] = function(bufname)
    		return { "prettier", "--stdin-filepath", formatter_path(bufname, "yaml") }
    	end,
    	python = function(bufname)
    		return { "ruff", "format", "--stdin-filename", formatter_path(bufname, "py"), "-" }
    	end,
    	rust = function()
    		return { "rustfmt", "--emit", "stdout" }
    	end,
    	sh = function(bufname)
    		return { "shfmt", "-filename", formatter_path(bufname, "sh") }
    	end,
    	bash = function(bufname)
    		return { "shfmt", "-filename", formatter_path(bufname, "sh") }
    	end,
    	toml = function(bufname)
    		return { "taplo", "fmt", "--stdin-filepath", formatter_path(bufname, "toml"), "-" }
    	end,
    }

    vim.api.nvim_create_autocmd("BufWritePre", {
    	group = vim.api.nvim_create_augroup("FormatOnSave", { clear = true }),
    	callback = function(args)
    		local bufnr = args.buf
    		if not vim.bo[bufnr].modifiable or vim.bo[bufnr].readonly then
    			return
    		end

    		local filetype = vim.bo[bufnr].filetype
    		local formatter = formatters[filetype]
    		if formatter then
    			local bufname = vim.api.nvim_buf_get_name(bufnr)
    			local input = table.concat(vim.api.nvim_buf_get_lines(bufnr, 0, -1, false), "\n")
    			local result = vim.system(formatter(bufname), {
    				stdin = input,
    				text = true,
    			}):wait()

    			if result.code == 0 then
    				local lines = vim.split(result.stdout, "\n", { plain = true })
    				if lines[#lines] == "" then
    					table.remove(lines)
    				end
    				local current = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
    				if not vim.deep_equal(current, lines) then
    					vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, lines)
    				end
    				return
    			end

    			vim.notify(("Formatter failed: %s"):format(result.stderr or "unknown error"), vim.log.levels.WARN)
    			return
    		end

    		local clients = vim.lsp.get_clients({
    			bufnr = bufnr,
    			method = "textDocument/formatting",
    		})
    		if #clients > 0 then
    			vim.lsp.buf.format({
    				bufnr = bufnr,
    				async = false,
    				timeout_ms = 1000,
    				filter = function(client)
    					return client:supports_method("textDocument/formatting")
    				end,
    			})
    		end
    	end,
    })
  '';
}
