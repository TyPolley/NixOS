{ self, inputs, ...}: {
    flake.nixosModules.KosmConfiguration = { pkgs, lib, ... }: 

    {
        imports = with self.nixosModules;
            [ 
                #System Basics
                KosmHardware
                sysAudio
                sysBoot
                sysLocale
                sysNetworking
                sysNix
                sysServices
                sysUsers
                sysSSH
                sysWireguard

                #System optionals
                sysBasePackages                    
                sysVirtualization
                sysCode
                sysWake
                

            ];

        networking.hostName = "Kosm";

        system.stateVersion = "25.11";

        networking.firewall.allowedTCPPorts = [ 22 25565 24454 ];

        # networking.firewall = {
        # # Minecraft
        # allowedTCPPorts = [ 25565 ];

        # # Simple Voice Chat, if 24454 is what you're using it for
        # allowedUDPPorts = [ 24454 ];

        # # SSH is accessible only through WireGuard.
        # interfaces.wg0.allowedTCPPorts = [ 22 ];
        # };

        modules.ssh.enable = true;
        modules.wireguard.enable = true;

        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.extraSpecialArgs = { inherit self inputs; };

        home-manager.users.yharnam = self.homeModules.KosmHome;

    };
}