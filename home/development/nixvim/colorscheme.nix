{ lib, ... }:
let
  t = import ../../theme/default.nix;
  hex = v: "#${v}";
  ansi = lib.mapAttrs (_: hex) t.ansi;
  c = {
    bg = hex t.bg;
    surface = hex t.surface;
    surfaceElevated = hex t.surfaceElevated;
    surfaceSelected = hex t.surfaceSelected;
    text = hex t.text;
    textSecondary = hex t.textSecondary;
    textMuted = hex t.textMuted;
    textDisabled = hex t.textDisabled;
    borderSubtle = hex t.borderSubtle;
    focus = hex t.focus;
    selectionBg = hex t.selectionBg;

    red = hex t.error;
    yellow = hex t.warning;
    orange = ansi.brightYellow;
    green = hex t.success;
    cyan = hex t.info;
    blue = ansi.brightBlue;
    magenta = hex t.purple;
    accent = hex t.info;
    muted = hex t.textMuted;
    panel = hex t.surfaceElevated;
  };
in
{
  programs.nixvim = {
    opts.background = "dark";

    extraConfigLuaPre = lib.mkBefore ''
      vim.cmd("highlight clear")
      if vim.fn.exists("syntax_on") == 1 then
        vim.cmd("syntax reset")
      end
      vim.g.colors_name = "b14nk-color"
    '';

    highlight = {
      # Editor UI.
      Normal = {
        fg = c.text;
        bg = "none";
      };
      NormalFloat = {
        fg = c.text;
        bg = c.bg;
      };
      FloatBorder = {
        fg = c.accent;
        bg = c.bg;
      };
      Cursor = {
        fg = c.bg;
        bg = c.focus;
      };
      CursorLine = {
        bg = c.surface;
      };
      CursorLineNr = {
        fg = c.accent;
        bold = true;
      };
      LineNr = {
        fg = c.muted;
      };
      SignColumn = {
        fg = c.textMuted;
        bg = "none";
      };
      ColorColumn = {
        bg = c.surface;
      };
      Visual = {
        bg = c.selectionBg;
      };
      Search = {
        fg = c.bg;
        bg = c.yellow;
        bold = true;
      };
      IncSearch = {
        fg = c.bg;
        bg = c.accent;
        bold = true;
      };
      CurSearch = {
        fg = c.bg;
        bg = c.focus;
        bold = true;
      };
      MatchParen = {
        fg = c.text;
        bg = c.surfaceSelected;
        bold = true;
        underline = true;
      };
      Folded = {
        fg = c.textMuted;
        bg = c.surface;
      };
      FoldColumn = {
        fg = c.textDisabled;
        bg = "none";
      };
      Whitespace = {
        fg = c.textDisabled;
      };
      NonText = {
        fg = c.textDisabled;
      };
      SpecialKey = {
        fg = c.textDisabled;
      };
      EndOfBuffer = {
        fg = c.surface;
      };
      WinSeparator = {
        fg = c.borderSubtle;
      };
      StatusLine = {
        fg = c.text;
        bg = c.surface;
      };
      StatusLineNC = {
        fg = c.textMuted;
        bg = c.surface;
      };
      TabLine = {
        fg = c.textMuted;
        bg = c.surface;
      };
      TabLineFill = {
        bg = c.bg;
      };
      TabLineSel = {
        fg = c.text;
        bg = c.surfaceSelected;
        bold = true;
      };
      Directory = {
        fg = c.blue;
        bold = true;
      };
      OilDir = {
        fg = c.blue;
        bold = true;
      };
      OilDirHidden = {
        fg = c.muted;
      };
      OilDirIcon = {
        fg = c.blue;
      };

      # Completion and command-line popups.
      Pmenu = {
        fg = c.text;
        bg = c.bg;
      };
      PmenuSel = {
        fg = c.focus;
        bg = c.surfaceSelected;
        bold = true;
      };
      PmenuSbar = {
        bg = c.surfaceElevated;
      };
      PmenuThumb = {
        bg = c.accent;
      };
      WildMenu = {
        fg = c.bg;
        bg = c.accent;
      };

      # Syntax.
      Comment = {
        fg = c.muted;
        italic = true;
      };
      Constant = {
        fg = c.orange;
      };
      String = {
        fg = c.green;
      };
      Character = {
        fg = c.green;
      };
      Number = {
        fg = c.orange;
      };
      Boolean = {
        fg = c.orange;
      };
      Float = {
        fg = c.orange;
      };
      Identifier = {
        fg = c.text;
      };
      Function = {
        fg = c.cyan;
      };
      Statement = {
        fg = c.magenta;
        bold = true;
      };
      Conditional = {
        fg = c.text;
        bold = true;
      };
      Repeat = {
        fg = c.text;
        bold = true;
      };
      Label = {
        fg = c.yellow;
      };
      Operator = {
        fg = c.textSecondary;
      };
      Keyword = {
        fg = c.magenta;
        bold = true;
      };
      Exception = {
        fg = c.red;
        bold = true;
      };
      PreProc = {
        fg = c.yellow;
      };
      Include = {
        fg = c.yellow;
      };
      Define = {
        fg = c.yellow;
      };
      Macro = {
        fg = c.yellow;
      };
      Type = {
        fg = c.blue;
      };
      StorageClass = {
        fg = c.blue;
      };
      Structure = {
        fg = c.blue;
      };
      Typedef = {
        fg = c.blue;
      };
      Special = {
        fg = c.yellow;
      };
      SpecialChar = {
        fg = c.magenta;
      };
      Tag = {
        fg = c.red;
      };
      Delimiter = {
        fg = c.textSecondary;
      };
      Debug = {
        fg = c.red;
      };
      Underlined = {
        fg = c.cyan;
        underline = true;
      };
      Error = {
        fg = c.red;
        bold = true;
      };
      Todo = {
        fg = c.bg;
        bg = c.yellow;
        bold = true;
      };

      # Diagnostics.
      DiagnosticError = {
        fg = c.red;
      };
      DiagnosticWarn = {
        fg = c.yellow;
      };
      DiagnosticInfo = {
        fg = c.cyan;
      };
      DiagnosticHint = {
        fg = c.green;
      };
      DiagnosticOk = {
        fg = c.green;
      };
      DiagnosticVirtualTextError = {
        fg = c.red;
        italic = true;
      };
      DiagnosticVirtualTextWarn = {
        fg = c.yellow;
        italic = true;
      };
      DiagnosticVirtualTextInfo = {
        fg = c.cyan;
        italic = true;
      };
      DiagnosticVirtualTextHint = {
        fg = c.green;
        italic = true;
      };
      DiagnosticUnderlineError = {
        sp = c.red;
        undercurl = true;
      };
      DiagnosticUnderlineWarn = {
        sp = c.yellow;
        undercurl = true;
      };
      DiagnosticUnderlineInfo = {
        sp = c.cyan;
        undercurl = true;
      };
      DiagnosticUnderlineHint = {
        sp = c.green;
        undercurl = true;
      };

      # Git and diff signs.
      DiffAdd = {
        fg = c.green;
        bg = c.surfaceElevated;
      };
      DiffChange = {
        fg = c.yellow;
        bg = c.surfaceElevated;
      };
      DiffDelete = {
        fg = c.red;
        bg = c.surfaceElevated;
      };
      DiffText = {
        fg = c.text;
        bg = c.surfaceSelected;
        bold = true;
      };

      # Native LSP and Mini UI modules.
      LspReferenceText = {
        bg = c.surfaceElevated;
      };
      LspReferenceRead = {
        bg = c.surfaceElevated;
      };
      LspReferenceWrite = {
        bg = c.surfaceElevated;
        underline = true;
      };
      MiniJump2dSpot = {
        fg = c.bg;
        bg = c.cyan;
        bold = true;
      };
      MiniJump2dSpotUnique = {
        fg = c.bg;
        bg = c.yellow;
        bold = true;
      };
      MiniJump2dSpotAhead = {
        fg = c.textMuted;
        bg = c.surface;
      };
      MiniJump2dDim = {
        fg = c.textDisabled;
      };
      MiniIndentscopeSymbol = {
        fg = c.textDisabled;
      };
      MiniIndentscopeSymbolOff = {
        fg = c.borderSubtle;
      };
      MiniTrailspace = {
        bg = c.red;
      };
      MiniHipatternsFixme = {
        fg = c.bg;
        bg = c.red;
        bold = true;
      };
      MiniHipatternsHack = {
        fg = c.bg;
        bg = c.orange;
        bold = true;
      };
      MiniHipatternsTodo = {
        fg = c.bg;
        bg = c.yellow;
        bold = true;
      };
      MiniHipatternsNote = {
        fg = c.bg;
        bg = c.cyan;
        bold = true;
      };
      MiniClueBorder = {
        fg = c.accent;
        bg = c.bg;
      };
      MiniClueTitle = {
        fg = c.accent;
        bg = c.surfaceElevated;
        bold = true;
      };
      MiniClueNextKey = {
        fg = c.cyan;
        bold = true;
      };
      MiniClueDescGroup = {
        fg = c.accent;
        bold = true;
      };

      # Tree-sitter captures.
      "@comment" = {
        link = "Comment";
      };
      "@comment.documentation" = {
        fg = c.muted;
        italic = true;
      };
      "@comment.todo" = {
        link = "Todo";
      };
      "@variable" = {
        fg = c.text;
      };
      "@variable.builtin" = {
        fg = c.muted;
        italic = true;
      };
      "@parameter" = {
        fg = c.text;
      };
      "@property" = {
        fg = c.blue;
      };
      "@field" = {
        fg = c.blue;
      };
      "@function" = {
        fg = c.cyan;
      };
      "@function.call" = {
        fg = c.cyan;
      };
      "@function.method" = {
        fg = c.cyan;
      };
      "@function.builtin" = {
        fg = c.blue;
      };
      "@method" = {
        fg = c.cyan;
      };
      "@constructor" = {
        fg = c.yellow;
      };
      "@keyword" = {
        fg = c.magenta;
        bold = true;
      };
      "@keyword.function" = {
        fg = c.magenta;
        bold = true;
      };
      "@keyword.return" = {
        fg = c.magenta;
        bold = true;
      };
      "@conditional" = {
        fg = c.magenta;
        bold = true;
      };
      "@repeat" = {
        fg = c.magenta;
        bold = true;
      };
      "@operator" = {
        fg = c.textSecondary;
      };
      "@type" = {
        fg = c.blue;
      };
      "@type.builtin" = {
        fg = c.blue;
      };
      "@constant" = {
        fg = c.yellow;
      };
      "@constant.builtin" = {
        fg = c.orange;
      };
      "@number" = {
        fg = c.orange;
      };
      "@boolean" = {
        fg = c.orange;
      };
      "@string" = {
        fg = c.green;
      };
      "@string.escape" = {
        fg = c.yellow;
      };
      "@character" = {
        fg = c.green;
      };
      "@punctuation.delimiter" = {
        fg = c.muted;
      };
      "@punctuation.bracket" = {
        fg = c.textSecondary;
      };
      "@punctuation.special" = {
        fg = c.muted;
      };
      "@tag" = {
        fg = c.red;
      };
      "@tag.attribute" = {
        fg = c.yellow;
      };
      "@markup.heading" = {
        fg = c.blue;
        bold = true;
      };
      "@markup.link" = {
        fg = c.cyan;
        underline = true;
      };
      "@markup.raw" = {
        fg = c.green;
      };
    };

    globals = lib.listToAttrs (
      lib.imap0 (i: v: lib.nameValuePair "terminal_color_${toString i}" v) [
        ansi.black
        ansi.red
        ansi.green
        ansi.yellow
        ansi.blue
        ansi.magenta
        ansi.cyan
        ansi.white
        ansi.brightBlack
        ansi.brightRed
        ansi.brightGreen
        ansi.brightYellow
        ansi.brightBlue
        ansi.brightMagenta
        ansi.brightCyan
        ansi.brightWhite
      ]
    );
  };

}
