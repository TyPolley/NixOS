{ ... }: {
  flake.nixosModules.sysUsers = { ... }: {
    users.users.yharnam = {
      isNormalUser = true;
      description = "Ty Polley";
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };
  };
}