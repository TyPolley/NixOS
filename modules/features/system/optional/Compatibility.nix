{ self, inputs, ... }:

{
    flake.nixosModules.sysCompatibility = { pkgs, ... }: {
        environment.systemPackages = with pkgs; [
            lutris
            wineWow64Packages.staging
            winetricks
    ];
  };
}
