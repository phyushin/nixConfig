# Keycloak — identity provider (OIDC) for the stack.
#
# TODO before first switch:
#   - services.keycloak.settings.hostname: set to the public URL of this
#     instance (e.g. sso.example.com); required by the module.
#   - initialAdminPassword: change from "changeme" (plaintext bootstrap only;
#     change it in the admin console afterwards).
#   - database.passwordFile: plaintext here for convenience; move to a
#     sops/age secret file if this host gets secrets management.
{ lib, pkgs, ... }:

{
  services.keycloak = {
    enable = true;

    # Bootstraps the `admin` user; not stored safely — change in the UI.
    initialAdminPassword = "changeme";

    settings = {
      # Required: public base URL of this Keycloak instance.
      hostname = "sso.example.com";
      http-port = 8080;
      # Relax hostname checks until a real TLS-terminating proxy is in front.
      hostname-strict = false;
    };

    database = {
      type = "postgresql";
      # Creates the `keycloak` database + user on the local postgresql
      # service (services/postgresql.nix enables it).
      createLocally = true;
      # Must be a string path (the module treats it as a secret file);
      # coerce the writeText derivation to its store path.
      passwordFile = "${pkgs.writeText "keycloak-db-password" "changeme"}";
    };
  };

  # Keycloak HTTP endpoint. Close this (and open 443 via a reverse proxy)
  # once TLS is terminated in front.
  networking.firewall.allowedTCPPorts = [ 8080 ];
}