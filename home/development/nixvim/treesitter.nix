{ config, ... }:
let
  cfg = config.programs.nixvim.plugins.treesitter;
in
{
  programs.nixvim.plugins.treesitter = {
    enable = true;
    highlight.enable = true;
    grammarPackages = with cfg.package.builtGrammars; [
      bash
      css
      dockerfile
      html
      javascript
      json
      lua
      markdown
      python
      query
      toml
      tsx
      typescript
      vim
      vimdoc
      yaml
      nix
      rust
    ];
    languageRegister.yaml = "yaml.docker-compose";
  };
}
