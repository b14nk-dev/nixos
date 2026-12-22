{ ... }:
{
  programs.nixvim.lsp.servers.yamlls = {
    enable = true;
    config = {
      cmd = [
        "yaml-language-server"
        "--stdio"
      ];
      filetypes = [
        "yaml"
        "yaml.docker-compose"
      ];
      root_markers = [
        ".yamllint"
        "package.json"
        ".git"
      ];
      settings.yaml = {
        validate = true;
        completion = true;
        hover = true;
        schemaStore.enable = true;
      };
    };
  };
}
