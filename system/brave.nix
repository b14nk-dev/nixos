{ ... }:
{
  environment.etc."brave/policies/managed/ui-theme.json".text = builtins.toJSON {
    BrowserThemeColor = "#000000";
    BrowserColorScheme = "dark";
    MetricsReportingEnabled = false;
    DefaultBrowserSettingEnabled = false;
  };
}
