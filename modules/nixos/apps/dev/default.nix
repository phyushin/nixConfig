# Development: editors, language toolchains, and data tooling.
{ lib, ... }:
{
  imports = (import ../../../_lib.nix { inherit lib; }).importDir ./.;
}
