{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    sideloadInitLua = true;

    plugins = with pkgs.vimPlugins; [
      mini-ai
      mini-align
      mini-bracketed
      mini-bufremove
      mini-clue
      mini-cmdline
      mini-comment
      mini-diff
      mini-extra
      mini-hipatterns
      mini-icons
      mini-indentscope
      mini-jump2d
      mini-move
      mini-notify
      mini-pairs
      mini-pick
      mini-splitjoin
      mini-surround
      mini-trailspace
      oil-nvim
      nvim-lint
      (nvim-treesitter.withPlugins (p: [
        p.bash
        p.css
        p.dockerfile
        p.html
        p.javascript
        p.json
        p.lua
        p.markdown
        p.python
        p.query
        p.toml
        p.tsx
        p.typescript
        p.vim
        p.vimdoc
        p.yaml
        p.nix
        p.rust
      ]))

    ];
  };

  xdg.configFile."nvim".source = ./nvim;

  home.packages = with pkgs; [
    lua-language-server
    bash-language-server
    vscode-langservers-extracted
    dockerfile-language-server
    harper
    marksman
    pyright
    tailwindcss-language-server
    taplo
    typescript-language-server
    yaml-language-server
    angular-language-server
    stylua
    prettier
    ruff
    shfmt
    eslint
    eslint_d
    htmlhint
    stylelint
    hadolint
    yamllint
    markdownlint-cli2
    shellcheck
    luaPackages.luacheck
    nil
    nixfmt
    statix
    deadnix
  ];

}
