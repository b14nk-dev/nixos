function(_, config)
  -- The server searches for configs relative to the workspace folder.
  -- That is a VS Code concept, so tell it about the root explicitly.
  if config.root_dir ~= nil then
    config.settings.workspaceFolder = {
      uri = vim.uri_from_fname(config.root_dir),
      name = vim.fn.fnamemodify(config.root_dir, ":t"),
    }
  end
end
