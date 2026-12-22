{ ... }:
{
  programs.nixvim = {
    plugins.mini.modules.icons = {
      style = "glyph";
      # Keep ignore files visually consistent: both belong to Docker.
      file = {
        ".containerignore" = {
          glyph = "󰡨";
          hl = "MiniIconsOrange";
        };
      };
      # Compose files are YAML, so the plain "yaml" extension would win over the
      # "yaml.docker-compose" filetype and hide the Docker icon. Let filetype
      # matching resolve Compose names instead.
      use_file_extension = {
        __raw = ''
          function(_, name)
            local basename = vim.fs.basename(name)
            return basename:match("^[Cc]ompose%.") == nil
              and basename:match("^[Dd]ocker%-[Cc]ompose%.") == nil
          end
        '';
      };
    };

    # Nixvim's `plugins.mini.mockDevIcons` emits a bare `MiniIcons.*` call
    # without defining the local, so call the module directly instead.
    extraConfigLua = ''
      require("mini.icons").mock_nvim_web_devicons()
    '';
  };
}
