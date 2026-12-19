local MiniIcons = require("mini.icons")

-- Compose files are YAML, so the plain "yaml" extension would win over the
-- "yaml.docker-compose" filetype and hide the Docker icon. Let filetype
-- matching resolve Compose names instead.
local function is_compose(name)
	local basename = vim.fs.basename(name)
	return basename:match("^[Cc]ompose%.") ~= nil
		or basename:match("^[Dd]ocker%-[Cc]ompose%.") ~= nil
end

MiniIcons.setup({
	style = "glyph",
	-- Keep ignore files visually consistent: both belong to Docker.
	file = {
		[".containerignore"] = { glyph = "󰡨", hl = "MiniIconsOrange" },
	},
	use_file_extension = function(_, name)
		return not is_compose(name)
	end,
})
MiniIcons.mock_nvim_web_devicons()
