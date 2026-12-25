-- The environment pyright should use: an activated one first, then a
-- project-local one, then poetry/conda environments matching the project.
local function find_venv(root)
  if is_venv(vim.env.VIRTUAL_ENV) then
    return vim.env.VIRTUAL_ENV
  end
  if is_venv(vim.env.CONDA_PREFIX) then
    return vim.env.CONDA_PREFIX
  end
  if root == nil then
    return nil
  end

  for _, dir in ipairs({ ".venv", "venv" }) do
    local venv = vim.fs.joinpath(root, dir)
    if is_venv(venv) then
      return venv
    end
  end

  return poetry_venv(root) or conda_venv(root)
end

local venv = find_venv(config.root_dir)
if venv == nil then
  return
end

-- Without this pyright uses the interpreter from $PATH and reports
-- every project import as unresolved. venvPath/venv describes the
-- environment, pythonPath is the fallback pyright resolves it with.
config.settings.python.venvPath = vim.fs.dirname(venv)
config.settings.python.venv = vim.fs.basename(venv)
config.settings.python.pythonPath = vim.fs.joinpath(venv, "bin", "python")
