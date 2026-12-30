# Host entry point for gridania.
# Hardware scan, host-specific configuration, and secure boot (lanza).
# home.nix is a Home Manager module — wire it in once home-manager is
# added as a flake input.
{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./configuration.nix
    ./lanza.nix
  ];
}
