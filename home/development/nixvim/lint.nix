{ ... }:
{
  programs.nixvim.plugins.lint = {
    enable = true;

    lintersByFt = {
      lua = [ "luacheck" ];
      javascript = [ "eslint" ];
      javascriptreact = [ "eslint" ];
      typescript = [ "eslint" ];
      typescriptreact = [ "eslint" ];
      html = [ "htmlhint" ];
      css = [ "stylelint" ];
      scss = [ "stylelint" ];
      python = [ "ruff" ];
      rust = [ "clippy" ];
      dockerfile = [ "hadolint" ];
      yaml = [ "yamllint" ];
      "yaml.docker-compose" = [ "yamllint" ];
      markdown = [ "markdownlint-cli2" ];
      sh = [ "shellcheck" ];
      bash = [ "shellcheck" ];
      nix = [
        "statix"
        "deadnix"
      ];
    };

    linters.luacheck.args = [
      "--formatter"
      "plain"
      "--codes"
      "--ranges"
      "--std"
      "luajit"
      "--read-globals"
      "vim"
      "hl"
      "--"
      "-"
    ];

    autoCmd = {
      event = "BufWritePost";
      callback.__raw = ''
        function(args)
          if
            vim.api.nvim_buf_is_valid(args.buf)
            and vim.bo[args.buf].modifiable
            and not vim.bo[args.buf].readonly
            and vim.bo[args.buf].buftype == ""
          then
            require("lint").try_lint()
          end
        end
      '';
    };
  };
}
