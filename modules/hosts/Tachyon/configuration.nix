{ self, inputs, ...}: {
    flake.nixosModules.TachyonConfiguration = { pkgs, lib, ... }: 

    {
        imports = with self.nixosModules;
            [ 
                #System Basics
                TachyonHardware
                sysAudio
                sysBoot
                sysLocale
                sysNetworking
                sysNix
                sysServices
                sysUsers

                # Wireguard Client
                sysWireguardClient

                #System optionals
                sysCode
                sysDesktop
                sysLanguage
                sysBasePackages
                sysDesktopPackages
                sysPrinting
                sysSteam
                sysTachyonSteam         
                sysVirtualization
                sysSDDM
                sysAniCli
                

            ];

        networking.hostName = "Tachyon";

        system.stateVersion = "25.11";

        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.extraSpecialArgs = { inherit self inputs; };

        home-manager.users.yharnam = self.homeModules.TachyonHome;

        modules.wireguardClient = {
            enable = true;
            address = "10.100.0.3/24";
        };

    };
}