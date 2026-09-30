{ ... }: {
  flake.nixosModules.sysDesktopPackages = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      obsidian
      virt-manager
      teams-for-linux
      prismlauncher
      r2modman
      obs-studio
      vscode

      # Keep in case of vesktop failure
      discord
      # filelight
    ];
  };
}