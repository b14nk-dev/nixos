{ theme }:
let
  c = h: "#" + h;
in
{
  userChrome = ''
    /* Generated from home/theme/default.nix. Do not edit. */
    :root {
      --lwt-accent-color: ${c theme.bg} !important;
      --lwt-text-color: ${c theme.text} !important;
      --toolbar-bgcolor: ${c theme.bg} !important;
      --toolbar-color: ${c theme.text} !important;
      --tab-selected-bgcolor: ${c theme.accent} !important;
      --tab-selected-textcolor: ${c theme.bg} !important;
      --arrowpanel-background: ${c theme.bg} !important;
      --arrowpanel-color: ${c theme.text} !important;
      --arrowpanel-border-color: ${c theme.border} !important;
      --toolbar-field-background-color: ${c theme.bg} !important;
      --toolbar-field-color: ${c theme.text} !important;
      --toolbar-field-border-color: ${c theme.border} !important;
      --toolbar-field-focus-border-color: ${c theme.fg} !important;
      --tab-border-radius: 0 !important;
      --toolbarbutton-border-radius: 0 !important;
      --panel-border-radius: 0 !important;
    }
    * { font-family: "${theme.fonts.ui}", "${theme.fonts.fallback}", sans-serif !important; border-radius: 0 !important; }
    #navigator-toolbox, #TabsToolbar, #nav-bar, #PersonalToolbar, #sidebar-box, #sidebar-header, #sidebar {
      background-color: ${c theme.bg} !important;
      color: ${c theme.text} !important;
      border-color: ${c theme.border} !important;
      box-shadow: none !important;
    }
    .tab-background { background-color: transparent !important; border: 1px solid ${c theme.border} !important; box-shadow: none !important; }
    .tab-background[selected] { background-color: ${c theme.accent} !important; }
    .tab-label { color: ${c theme.text} !important; }
    .tab-label[selected] { color: ${c theme.bg} !important; }
    #urlbar-background, #searchbar { background-color: ${c theme.bg} !important; border: 1px solid ${c theme.border} !important; box-shadow: none !important; }
    #urlbar[focused] #urlbar-background { border-color: ${c theme.fg} !important; }
    menupopup, panel, .panel-arrowcontent {
      background-color: ${c theme.bg} !important;
      color: ${c theme.text} !important;
      border-color: ${c theme.border} !important;
      box-shadow: 3px 3px 0 ${c theme.shadow} !important;
    }
    menuitem:hover, toolbarbutton:hover { background-color: ${c theme.fg} !important; color: ${c theme.bg} !important; }
  '';

  userContent = ''
    /* Generated from home/theme/default.nix. Do not edit. */
    @-moz-document url-prefix("about:"), url-prefix("chrome:") {
      * {
        background-color: ${c theme.bg} !important;
        color: ${c theme.text} !important;
        border-color: ${c theme.border} !important;
        font-family: "${theme.fonts.ui}", sans-serif !important;
      }
      a { color: ${c theme.info} !important; }
      ::selection { background: ${c theme.accent} !important; color: ${c theme.bg} !important; }
    }
    :root { scrollbar-color: ${c theme.border} ${c theme.bg} !important; }
  '';
}
