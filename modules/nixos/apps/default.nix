# Applications grouped by domain (web-app, mobile, network, cloud, ...).
# Each subfolder is an app domain with its own default.nix entry point;
# drop a new folder in here and it joins the config automatically.
{ lib, ... }:
{
  imports = (import ../../_lib.nix { inherit lib; }).importDir ./.;
}
