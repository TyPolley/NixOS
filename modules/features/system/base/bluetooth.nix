{ ... }:

{
  flake.nixosModules.sysBluetooth = { ... }: {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
  };
}