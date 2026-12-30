# Browsers used for web application testing.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    brave
    chromium
    chromedriver
    vivaldi
  ];
}
