# Assorted CLI and system utilities.
{ lib, ... }:
{
  imports = (import ../../../_lib.nix { inherit lib; }).importDir ./.;
}
