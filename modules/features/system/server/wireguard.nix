{ self, inputs, ... }:

{
  flake.nixosModules.sysWireguard = { config, pkgs, lib, ... }:

  with lib;
  let
    cfg = config.modules.wireguard;
  in
  {
    options.modules.wireguard = {
      enable = mkEnableOption "WireGuard VPN";
    };

    config = mkIf cfg.enable {
      networking.wireguard.interfaces = {
        wg0 = {
          ips = [ "10.100.0.1/24" ];

          listenPort = 51820;

          privateKeyFile = "/etc/wireguard/private";

          peers = [
            # Numidium
            {
              publicKey = "csKYCZs3rOW0dGNkDU+y7H3bZF9t+k9wWr1uEpQAPQM=";
              allowedIPs = [ "10.100.0.2/32" ];
            }
            # Tachyon
            {
              publicKey = "+GT5/1/ftkmLsJLkoAlfTvI6B/cz7Khk0iA7ogoJmXo=";
              allowedIPs = [ "10.100.0.3/32" ];
            }
          ];
        };
      };

      networking.firewall.allowedUDPPorts = [ 51820 ];
    };
  };
}

# A guide to adding new wireguard clients:

# 1.) Choose new IP for client (For example Tachyon will be 10.100.0.3)
#     RESULT:
#       Tachyon (Client) should use port 24
#       Kosm (Host) should use port 32

# 2.) Generate private keys (Run these commands)

#     Make the spot for your private keys
#       sudo mkdir -p /etc/wireguard

#     chmod 700 allows you to set full perms on whoever is the user
#     7 (Owner): Person who owns files gets full perms (4 (read) + 2 (write) + 1 (execute) = 7)
#     0 (Group): Other users assigned to file get no permissions.
#     0 (Others): Anyone else on the system gets no permissions
#       sudo chmod 700 /etc/wireguard

#     Generating key in folder we made
#       sudo sh -c 'wg genkey > /etc/wireguard/private'

#     Setting reads perms for us (4 (read) + 2 (write) = 6)
#       sudo chmod 600 /etc/wireguard/private

#     This command prints our clients public key which will go into our hosts module (Kosm)
#       sudo cat /etc/wireguard/private | wg pubkey

# 3.) Add to host (Kosm) module
#        peers = [
#          Gaming Desktop / Numidium
#          {
#            publicKey = "csKYCZs3rOW0dGNkDU+y7H3bZF9t+k9wWr1uEpQAPQM=";
#            allowedIPs = [ "10.100.0.2/32" ];
#          }

#          Laptop / Tachyon (THE NEW CLIENT)
#          {
#            publicKey = "Insert what you generated earlier";
#            allowedIPs = [ "10.100.0.3/32" ];
#          }
#        ];

# COMMANDS TO REUSE (Ctrl+/ to uncomment if in vscode):

# Generating key for new client
# If you don't have wg installed in your modules and you need
# it temporarily use "nix-shell -p nixpkgs#wireguard-tools"

# sudo mkdir -p /etc/wireguard
# sudo chmod 700 /etc/wireguard

# sudo sh -c 'wg genkey > /etc/wireguard/private'
# sudo chmod 600 /etc/wireguard/private

# sudo cat /etc/wireguard/private | wg pubkey

# Another example:

# sudo mkdir -p /etc/wireguard
# sudo chmod 700 /etc/wireguard

# nix shell nixpkgs#wireguard-tools -c wg genkey | sudo tee /etc/wireguard/private > /dev/null
# sudo chmod 600 /etc/wireguard/private

# sudo cat /etc/wireguard/private | nix shell nixpkgs#wireguard-tools -c wg pubkey | sudo tee /etc/wireguard/public > /dev/null

# To connect with wireguard: 
#   sudo systemctl start wg-quick-wg0
#   sudo wg