# Service library — NOT auto-imported by the shared module tree.
# Hosts opt in explicitly, e.g. in hosts/<host>/configuration.nix:
#
#   imports = [
#     ./hardware-configuration.nix
#     ../../modules/services/docker.nix
#     ../../modules/services/matrix.nix   # pulls in postgresql.nix itself
#   ];
#
# Importing this directory (../../modules/services) gives a host the
# full stack; individual files are the usual choice.
{ lib, ... }:
{
  imports = (import ../_lib.nix { inherit lib; }).importDir ./.;
}
