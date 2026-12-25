{ ... }:
{
  # The extracted server has no defaults of its own: every key it reads must
  # be present here.
  programs.nixvim.lsp.servers.eslint.config.settings = {
    validate = "on";
    format = true;
    run = "onType";
    nodePath = "";
    experimental.__raw = "vim.empty_dict()";
    problems.shortenToSingleLine = false;
    rulesCustomizations.__raw = "vim.empty_dict()";
    useESLintClass = false;
    quiet = false;
    onIgnoredFiles = "off";
    codeActionOnSave = {
      enable = false;
      mode = "all";
    };
    workingDirectory.mode = "auto";
    codeAction = {
      disableRuleComment = {
        enable = true;
        location = "separateLine";
      };
      showDocumentation.enable = true;
    };
  };
}
