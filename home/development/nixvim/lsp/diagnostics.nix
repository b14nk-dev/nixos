{ ... }:
{
  programs.nixvim.diagnostic.settings = {
    virtual_text = {
      spacing = 2;
      prefix = "●";
      source = "if_many";
    };
    signs = true;
    underline = true;
    severity_sort = true;
    float = {
      border = "rounded";
      source = "if_many";
      header = "";
    };
  };
}
