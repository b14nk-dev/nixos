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
