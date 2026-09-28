{ self, inputs, ... }: {

    flake.nixosModules.sysUsers = { config, pkgs, ... }:

    {
        users.users.yharnam = {
            isNormalUser = true;
            description = "Ty Polley";
            extraGroups = [ "networkmanager" "wheel" ];
            packages = with pkgs; [
            
            # thunderbird
            # r2modman
            # shotcut
            # obs-studio
            # vivaldi
            ];
        };

        programs = {
            firefox.enable = true;
        };
    };

}