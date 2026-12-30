# Shared PostgreSQL server for the service stack (matrix, keycloak, ...).
#
# Synapse is wired to the `matrix-synapse` database/user below; keycloak
# provisions its own database via services.keycloak.database.createLocally
# (see keycloak.nix).
{ lib, ... }:

{
  services.postgresql = {
    enable = true;
    # Synapse requires 'C' collation + UTF8 encoding (it rejects both
    # en_GB.UTF-8 collation and SQL_ASCII). --no-locale gives C collation;
    # encoding must be set explicitly. Wipe /var/lib/postgresql once if the
    # data dir was initialised before this option existed.
    initdbArgs = [ "--no-locale" "--encoding=UTF8" ];
    ensureDatabases = [ "matrix-synapse" ];
    ensureUsers = [
      {
        name = "matrix-synapse";
        ensureDBOwnership = true;
      }
    ];
  };
}