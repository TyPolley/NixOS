{ self, inputs, ... }:

{
  flake.nixosModules.sysWireguardClient = { config, pkgs, lib, ... }:

  with lib;
  let
    cfg = config.modules.wireguardClient;
  in
  {
    options.modules.wireguardClient = {
      enable = mkEnableOption "WireGuard client for connecting to Kosm (Host)";

      # Example is not needed, it is here for tutorial
      # Now in your machines configuration.nix file you can add something like:
      #   modules.wireguardClient = {
      #     enable = true;
      #     address = "10.100.0.3/24";
      #   };
      
      address = mkOption {
        type = types.str;
        example = "10.100.0.2/24";
      };

      # You'll see I swapped to default instead of example below
      privateKeyFile = mkOption {
        type = types.str;
        default = "/etc/wireguard/private";
      };

      # Domain name here
      endpoint = mkOption {
        type = types.str;
        default = "gruntpunt.tplinkdns.com:51820";
      };

      serverPublicKey = mkOption {
        type = types.str;
        default = "6JDSDzQ8sBfDBNu2gwStKWfiy/uxSTWzZWnLq2HrUmE=";
      };
    };

    config = mkIf cfg.enable {
      environment.systemPackages = with pkgs; [
        wireguard-tools
      ];

      networking.wg-quick.interfaces.wg0 = {
        address = [ cfg.address ];

        privateKeyFile = cfg.privateKeyFile;

        dns = [ "1.1.1.1" ];

        peers = [
          {
            publicKey = cfg.serverPublicKey;

            endpoint = cfg.endpoint;

            allowedIPs = [ "10.100.0.0/24" ];

            persistentKeepalive = 25;
          }
        ];
      };
    };
  };
}

# Old Example:

# { self, inputs, ... }:

# {
#   flake.nixosModules.sysWireguardClient = { config, pkgs, lib, ... }:

#   with lib;
#   let
#     cfg = config.modules.wireguardClient;
#   in
#   {
#     options.modules.wireguardClient = {
#       enable = mkEnableOption "WireGuard client for Clients";
#     };

#     config = mkIf cfg.enable {
#       environment.systemPackages = with pkgs; [
#         wireguard-tools
#       ];

#       networking.wg-quick.interfaces.wg0 = {
#         address = [ "10.100.0.2/24" ];

#         privateKeyFile = "/etc/wireguard/private";

#         dns = [ "1.1.1.1" ];

#         peers = [
#           {
#             # Kosm server public key
#             publicKey = "6JDSDzQ8sBfDBNu2gwStKWfiy/uxSTWzZWnLq2HrUmE=";

#             endpoint = "gruntpunt.tplinkdns.com:51820";

#             allowedIPs = [ "10.100.0.0/24" ];

#             persistentKeepalive = 25;
#           }
#         ];
#       };
#     };
#   };
# }