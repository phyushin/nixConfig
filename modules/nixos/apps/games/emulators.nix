# Emulators and Windows app compatibility.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    sameboy
    winetricks
    wineWowPackages.stable
  ];
}
