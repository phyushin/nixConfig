# Communication and note-taking apps.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    discord
    magic-wormhole-rs
    obsidian
    signal-desktop
    slack
  ];
}
