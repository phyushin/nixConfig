# Host entry point for voidsent.
# BIOS boot (no UEFI) — no lanzaboote here, unlike gridania.
# home.nix is a Home Manager module — wire it in once home-manager is
# added as a flake input.
{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./configuration.nix
  ];
}