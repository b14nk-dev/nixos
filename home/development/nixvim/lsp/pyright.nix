{ ... }:
{
  programs.nixvim.lsp.servers.pyright = {
    enable = true;
    config = {
      cmd = [
        "pyright-langserver"
        "--stdio"
      ];
      filetypes = [ "python" ];
      # Pyright reports analysis progress on every change, which mini.notify
      # turns into a notification per keystroke.  It has nothing to tell us.
      capabilities.window.workDoneProgress = false;
      root_markers = [
        "pyrightconfig.json"
        "pyproject.toml"
        "requirements.txt"
        "setup.py"
        ".git"
      ];
      settings = {
        pyright.disableTaggedHints = true;
        python.analysis = {
          autoSearchPaths = true;
          useLibraryCodeForTypes = true;
          diagnosticMode = "openFilesOnly";
        };
      };
      before_init.__raw = ''
        function(_, config)
          local function exists(path)
            return path ~= nil and vim.uv.fs_stat(path) ~= nil
          end

          local function is_venv(dir)
            return dir ~= nil and exists(vim.fs.joinpath(dir, "bin", "python"))
          end

          local function read_file(path)
            if not exists(path) then
              return nil
            end

            return table.concat(vim.fn.readfile(path), "\n")
          end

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
              or vim.fs.joinpath(vim.env.XDG_CACHE_HOME or vim.fs.joinpath(vim.env.HOME, ".cache"), "pypoetry")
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
            for _, dir in ipairs({ "miniconda3", "anaconda3", "miniforge3", "mambaforge", ".conda" }) do
              roots[#roots + 1] = vim.fs.joinpath(vim.env.HOME, dir)
            end

            for _, conda_root in ipairs(roots) do
              local venv = vim.fs.joinpath(conda_root, "envs", name)
              if is_venv(venv) then
                return venv
              end
            end
          end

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
          -- every project import as unresolved.  venvPath/venv describes the
          -- environment, pythonPath is the fallback pyright resolves it with.
          config.settings.python.venvPath = vim.fs.dirname(venv)
          config.settings.python.venv = vim.fs.basename(venv)
          config.settings.python.pythonPath = vim.fs.joinpath(venv, "bin", "python")
        end
      '';
    };
  };
}
