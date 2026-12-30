# Host entry point template.
# Copy this folder for a new machine, then run scripts/copy-hw-config.sh
# to drop in the hardware scan.
{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./configuration.nix
  ];
}
