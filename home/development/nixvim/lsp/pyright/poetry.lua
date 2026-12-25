-- Project name from pyproject.toml (`name = "..."`), as poetry uses it for
-- its environment directories.
local function project_name(root)
  local pyproject = read_file(vim.fs.joinpath(root, "pyproject.toml"))
  return pyproject and pyproject:match('name%s*=%s*"([^"]+)"')
end

-- Poetry keeps environments in its cache under
-- `<project>-<hash>-py<version>`, so match the project name prefix.
local function poetry_venv(root)
  local pyproject = read_file(vim.fs.joinpath(root, "pyproject.toml"))
  if not pyproject or not pyproject:find("%[tool%.poetry%]") then
    return nil
  end

  local name = project_name(root)
  if not name then
    return nil
  end
  name = name:lower():gsub("[_.]", "-")

  local cache = vim.env.POETRY_CACHE_DIR
    or vim.fs.joinpath(
      vim.env.XDG_CACHE_HOME or vim.fs.joinpath(vim.env.HOME, ".cache"),
      "pypoetry"
    )
  local venvs = vim.fs.joinpath(cache, "virtualenvs")

  for entry, kind in vim.fs.dir(venvs) do
    if kind == "directory" and entry:sub(1, #name + 1) == name .. "-" then
      local venv = vim.fs.joinpath(venvs, entry)
      if is_venv(venv) then
        return venv
      end
    end
  end
end
