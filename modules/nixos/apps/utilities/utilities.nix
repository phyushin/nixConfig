# Assorted CLI and system utilities that don't fit another domain.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    bat
    chrony
    efibootmgr
    fastfetch
    libgcc
    libxslt
    lon
    open-vm-tools
    openssl
    pinentry-curses
    realvnc-vnc-viewer
    sbctl
    spice-gtk
    spice-vdagent
    toybox
    veracrypt
    virt-viewer
    wget
    zsh
  ];
}
