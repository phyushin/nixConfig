# Web application testing domain.
{ lib, ... }:
{
  imports = (import ../../../_lib.nix { inherit lib; }).importDir ./.;
}
