# Entry point of the shared module tree.
# Every directory under ./nixos (core, services, apps, ...) joins the
# configuration automatically via its default.nix.
{ lib, ... }:
{
  imports = (import ./_lib.nix { inherit lib; }).importDir ./nixos;
}
