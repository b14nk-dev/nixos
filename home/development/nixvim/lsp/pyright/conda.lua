-- Conda keeps environments under `<conda root>/envs/<name>`.
local function conda_venv(root)
  local name = project_name(root) or vim.fs.basename(root)
  local environment = read_file(vim.fs.joinpath(root, "environment.yml"))
  if environment then
    name = environment:match("^name:%s*(%S+)") or name
  end

  local roots = {}
  if vim.env.CONDA_EXE then
    -- <root>/bin/conda -> <root>
    roots[#roots + 1] = vim.fs.dirname(vim.fs.dirname(vim.env.CONDA_EXE))
  end
  for _, dir in ipairs({
    "miniconda3",
    "anaconda3",
    "miniforge3",
    "mambaforge",
    ".conda",
  }) do
    roots[#roots + 1] = vim.fs.joinpath(vim.env.HOME, dir)
  end

  for _, conda_root in ipairs(roots) do
    local venv = vim.fs.joinpath(conda_root, "envs", name)
    if is_venv(venv) then
      return venv
    end
  end
end
