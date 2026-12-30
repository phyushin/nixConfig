# Cloud, containers, and infrastructure-as-code tooling.
# The docker service itself lives in modules/services/docker.nix.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    awscli
    cloudlens
    crane
    docker # CLI client
    dive
    k9s
    kubectl
    kubescape
    opentofu
    terraform
    trivy
  ];
}
