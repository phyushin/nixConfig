# Network reconnaissance and connectivity tooling.
{ lib, ... }:
{
  imports = (import ../../../_lib.nix { inherit lib; }).importDir ./.;
}
