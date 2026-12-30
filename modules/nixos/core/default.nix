# System foundations: user account, shells, and other base-level modules.
{ lib, ... }:
{
  imports = (import ../../_lib.nix { inherit lib; }).importDir ./.;
}
