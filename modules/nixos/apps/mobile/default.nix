# Mobile app testing (Android + iOS device tooling).
{ lib, ... }:
{
  imports = (import ../../../_lib.nix { inherit lib; }).importDir ./.;
}
