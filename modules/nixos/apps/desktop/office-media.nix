# Office, graphics, and general desktop apps.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    filezilla
    flameshot
    gimp-with-plugins
    hyprland
    inkscape
    libreoffice-qt6-fresh
  ];
}
