{ pkgs, ... }:

let
  colors = {
    primary = "#C2A46F";
    secondary = "#9A845A";
    tertiary = "#685841";

    background = "#1A1216";
    surface = "#2A2220";
    elevated = "#33151f";

    accent = "#4d1927";
    warning = "#fc2e64";
  };

  fontPackage = pkgs.google-fonts.override {
    fonts = [ "Cormorant Garamond" ];
  };
in
{
  inherit fontPackage;

  background = ../../assets/background.png;

  themeConfig = {
    # Screen
    ScreenWidth = "3072";
    ScreenHeight = "1920";
    RoundCorners = "10";

    # Keyboard
    VirtualKeyboardPosition = "left";
    HideVirtualKeyboard = "false";
    HideSystemButtons = "false";
    HideLoginButton = "true";

    # Form
    FormPosition = "left";
    PartialBlur = "true";

    # Font
    Font = "Cormorant Garamond";
    FontSize = "17";

    # General colors
    HeaderTextColor = colors.primary;
    DateTextColor = colors.secondary;
    TimeTextColor = colors.primary;

    FormBackgroundColor = colors.background;
    BackgroundColor = colors.background;
    DimBackgroundColor = colors.background;

    # Login fields
    LoginFieldBackgroundColor = colors.elevated;
    PasswordFieldBackgroundColor = colors.elevated;
    PasswordFieldTextColor = colors.primary;

    UserIconColor = colors.tertiary;
    PasswordIconColor = colors.tertiary;
    PlaceholderTextColor = colors.tertiary;

    # Warning
    WarningColor = colors.warning;

    # Login button
    LoginButtonTextColor = colors.primary;
    LoginButtonBackgroundColor = colors.tertiary;

    # Buttons
    SystemButtonsIconsColor = colors.tertiary;
    SessionButtonTextColor = colors.tertiary;
    VirtualKeyboardButtonTextColor = colors.tertiary;

    # Dropdowns
    DropdownTextColor = colors.primary;
    DropdownSelectedBackgroundColor = colors.accent;

    # Selection
    HighlightTextColor = colors.primary;
    HighlightBackgroundColor = colors.accent;
    HighlightBorderColor = colors.accent;

    # Hover
    HoverUserIconColor = colors.warning;
    HoverPasswordIconColor = colors.warning;
    HoverSystemButtonsIconsColor = colors.warning;
    HoverSessionButtonTextColor = colors.warning;
    HoverVirtualKeyboardButtonTextColor = colors.warning;
  };
}