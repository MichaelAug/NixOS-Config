_: {
  networking = {
    networkmanager = {
      enable = true;

      # Manage the primary Ethernet connection.
      ensureProfiles.profiles."home-ethernet" = {
        connection = {
          id = "home-ethernet";
          type = "ethernet";
          interface-name = "eno1";

          # Prefer this profile over other compatible Ethernet profiles.
          autoconnect = "true";
          autoconnect-priority = "100";
        };

        ipv4 = {
          # Obtain the IP address and default gateway through DHCP.
          method = "auto";

          # Use AdGuard Home on the home server instead of ISP-provided DNS.
          # If the N150 is offline, DNS resolution will fail.
          # Temporarily use Quad9:
          #   sudo resolvectl dns eno1 9.9.9.9
          # Restore AdGuard once the N150 is available:
          #   sudo resolvectl dns eno1 192.168.0.91
          dns = "192.168.0.91;";
          ignore-auto-dns = "true";

          # Route traffic to isolated LG TV through the N150.
          route1 = "10.50.0.2/32,192.168.0.91";
        };

        ipv6 = {
          # Preserve IPv6 connectivity while ignoring advertised DNS servers.
          method = "auto";
          ignore-auto-dns = "true";
        };
      };
    };

    # Protect the desktop against unsolicited inbound connections.
    firewall.enable = true;
  };
}
