# Long-running services (docker, containers, ...).
{ lib, ... }:
{
  imports = (import ../../_lib.nix { inherit lib; }).importDir ./.;
}
