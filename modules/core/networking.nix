{ ... }:

{
  networking.networkmanager.enable = true;
  networking.firewall.enable = true;
  networking.firewall.trustedInterfaces = [ "virbr0" ];
}
