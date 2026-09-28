{ ... }:

{
  flake.nixosModules.sysSDDM = { pkgs, ... }:

    let
      appearance = import ../../../../appearance/sddm/theme.nix {
        inherit pkgs;
      };

      yharnamSDDM = pkgs.sddm-astronaut.override {
        embeddedTheme = "post-apocalyptic_hacker";

        themeConfig =
          appearance.themeConfig
          // {
            Background = "${appearance.background}";
          };
      };
    in
    {
      services.displayManager.sddm = {
        enable = true;
        wayland.enable = true;

        theme = "sddm-astronaut-theme";

        enableHidpi = true;
        autoNumlock = true;

        extraPackages = with pkgs; [
          kdePackages.qtsvg
          kdePackages.qtvirtualkeyboard
          kdePackages.qtmultimedia

          appearance.fontPackage
        ];

        settings = {
          General.InputMethod = "qtvirtualkeyboard";

          Theme = {
            CursorTheme = "";
            CursorSize = 28;
          };
        };
      };

      fonts.packages = [
        appearance.fontPackage
      ];

      environment.systemPackages = [
        yharnamSDDM
      ];
    };
}