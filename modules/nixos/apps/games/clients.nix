# Game clients.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    steam
  ];
}
