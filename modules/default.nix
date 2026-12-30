# Entry point of the shared module tree.
# Every directory under ./nixos (core, apps, ...) joins the configuration
# automatically via its default.nix. Services are NOT here — they live in
# ../services/ as an opt-in library that hosts import explicitly.
{ lib, ... }:
{
  imports = (import ./_lib.nix { inherit lib; }).importDir ./nixos;
}
