# Shared PostgreSQL server for the service stack (matrix, keycloak, ...).
#
# Synapse is wired to the `matrix-synapse` database/user below; keycloak
# provisions its own database via services.keycloak.database.createLocally
# (see keycloak.nix).
{ lib, ... }:

{
  services.postgresql = {
    enable = true;
    ensureDatabases = [ "matrix-synapse" ];
    ensureUsers = [
      {
        name = "matrix-synapse";
        ensureDBOwnership = true;
      }
    ];
  };
}