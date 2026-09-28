{ self, inputs, ... }: {
  flake.nixosModules.TachyonConfiguration = { pkgs, lib, ... }: {
    imports = with self.nixosModules; [
      # System Basics
      TachyonHardware
      sysAudio
      sysBluetooth
      sysBoot
      sysLocale
      sysNetworking
      sysNix
      sysServices
      sysUsers

      # WireGuard Client
      sysWireguardClient

      # System Optionals
      sysCode
      sysDesktop
      sysLanguage
      sysBasePackages
      sysDesktopPackages
      sysPrinting
      sysSteam
      sysTachyonNvidia
      sysVirtualization
      sysSDDM
      sysAniCli
    ];

    networking.hostName = "Tachyon";

    system.stateVersion = "25.11";

    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
    home-manager.extraSpecialArgs = {
      inherit self inputs;
    };

    home-manager.users.yharnam = {
      imports = [
        self.homeModules.TachyonHome
      ];

      xdg.desktopEntries.steam = {
        name = "Steam";
        genericName = "Game Platform";
        icon = "steam";
        terminal = false;

        exec = "nvidia-offload steam %U";

        categories = [
          "Network"
          "FileTransfer"
          "Game"
        ];

        mimeType = [
          "x-scheme-handler/steam"
          "x-scheme-handler/steamlink"
        ];
      };
    };

    modules.wireguardClient = {
      enable = true;
      address = "10.100.0.3/24";
    };
  };
}