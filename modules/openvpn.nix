{ ... }:

{
  services.openvpn.servers.vpn = {
      config = "config /etc/openvpn/client1/client1.conf";
      autoStart = true;
  };
}
