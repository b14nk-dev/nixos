{ ... }:

{
  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "b14nk";
        email = "negiritik2022@gmail.com";
      };

      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      core.editor = "nvim";
      color.ui = "auto";
    };
  };
}
