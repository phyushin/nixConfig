# Shared PostgreSQL server for the service stack (matrix, keycloak, ...).
#
# Synapse is wired to the `matrix-synapse` database/user below; keycloak
# provisions its own database via services.keycloak.database.createLocally
# (see keycloak.nix).
{ lib, ... }:

{
  services.postgresql = {
    enable = true;
    # Synapse requires 'C' collation (it rejects en_GB.UTF-8 etc.).
    # Forces the cluster locale at initdb time; wipe /var/lib/postgresql
    # once if the data dir was initialised before this option existed.
    initdbArgs = [ "--locale=C" ];
    ensureDatabases = [ "matrix-synapse" ];
    ensureUsers = [
      {
        name = "matrix-synapse";
        ensureDBOwnership = true;
      }
    ];
  };
}