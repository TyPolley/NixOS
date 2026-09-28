{ ... }: {
  flake.nixosModules.sysDesktop = { ... }: {
    services.xserver.enable = true;

    services.desktopManager.plasma6.enable = true;

    services.xserver.xkb = {
      layout = "us";
      variant = "";
    };

    services.libinput.enable = true;
  };
}