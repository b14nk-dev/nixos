{ ... }:
{
  programs.nixvim.extraConfigLua = ''
    local pms = vim.api.nvim_get_hl(0, { name = "PmenuSel", link = false })
    local vis = vim.api.nvim_get_hl(0, { name = "Visual", link = false })

    vim.api.nvim_set_hl(0, "StlMode", { fg = pms.fg, bg = vis.bg })
    vim.api.nvim_set_hl(0, "StlGit", { fg = pms.fg, bg = pms.bg })

    local modes = {
    	n = "NORMAL",
    	i = "INSERT",
    	v = "VISUAL",
    	V = "V-LINE",
    	["\22"] = "V-BLOCK",
    	c = "COMMAND",
    	t = "TERMINAL",
    	R = "REPLACE",
    	s = "SELECT",
    	S = "S-LINE",
    	["\19"] = "S-BLOCK",
    }

    function _G.__statusline()
    	local mode = modes[vim.fn.mode()] or vim.fn.mode():upper()
    	local branch = vim.b.git_branch and "%#StlGit# " .. vim.b.git_branch .. " %*" or ""
    	local path = vim.b.rel_path or "%f"

    	local diag = ""
    	local counts = vim.diagnostic.count(0) or {}
    	local labels = { " ", " ", " ", " " }
    	local hls = { "DiagnosticError", "DiagnosticWarn", "DiagnosticInfo", "DiagnosticHint" }
    	for i = 1, 4 do
    		if counts[i] and counts[i] > 0 then
    			diag = diag .. "%#" .. hls[i] .. "#" .. labels[i] .. counts[i] .. "%* "
    		end
    	end

    	return "%#StlMode# " .. mode .. " %*" .. branch .. " " .. path .. "%=" .. diag .. vim.bo.filetype .. " %l:%c"
    end

    vim.api.nvim_create_autocmd("BufEnter", {
    	group = vim.api.nvim_create_augroup("StatuslineGit", { clear = true }),

    	callback = function(args)
    		local bufnr = args.buf
    		local file = vim.api.nvim_buf_get_name(bufnr)

    		if file == "" then
    			vim.b[bufnr].git_branch = nil
    			vim.b[bufnr].rel_path = "[No Name]"
    			return
    		end

    		local root = vim.fs.root(bufnr, { ".git" })

    		if not root then
    			vim.b[bufnr].git_branch = nil
    			vim.b[bufnr].rel_path = vim.fn.fnamemodify(file, ":~")
    			vim.cmd("redrawstatus")
    			return
    		end

    		local relative_path = vim.fs.relpath(root, file) or vim.fn.fnamemodify(file, ":~")

    		vim.system({
    			"git",
    			"-C",
    			root,
    			"branch",
    			"--show-current",
    		}, {
    			text = true,
    		}, function(branch_result)
    			vim.schedule(function()
    				if not vim.api.nvim_buf_is_valid(bufnr) then
    					return
    				end

    				vim.b[bufnr].rel_path = relative_path

    				if branch_result.code == 0 then
    					vim.b[bufnr].git_branch = vim.trim(branch_result.stdout)
    				else
    					vim.b[bufnr].git_branch = nil
    				end

    				vim.cmd("redrawstatus")
    			end)
    		end)
    	end,
    })
    vim.api.nvim_create_autocmd("DiagnosticChanged", {
    	group = vim.api.nvim_create_augroup("StatuslineDiagnostics", { clear = true }),
    	callback = function()
    		vim.cmd("redrawstatus!")
    	end,
    })

    vim.o.statusline = "%!v:lua.__statusline()"
  '';
}
