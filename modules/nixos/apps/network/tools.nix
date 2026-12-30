# Network recon, DNS enumeration, and connectivity tooling.
{
  pkgs,
  pkgs-unstable,
  ...
}:

{
  environment.systemPackages =
    (with pkgs; [
      bluez
      bluez-tools
      dig
      dnsutils
      enum4linux-ng
      findomain
      inetutils
      netexec
      nmap
      openvpn
      wifite2
      whois
    ])
    ++ (with pkgs-unstable; [
      jsubfinder
      massdns
      shuffledns
      subfinder
      tailscale # was duplicated across stable and unstable; unstable wins
    ]);
}
