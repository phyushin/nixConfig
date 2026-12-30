# Database tooling.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    dbeaver-bin
    neo4j
  ];
}
