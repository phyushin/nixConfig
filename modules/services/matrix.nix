# Matrix homeserver (Synapse), with Keycloak as OIDC identity provider.
#
# Synapse 25.11 module: the database is configured manually via
# settings.database; the `matrix-synapse` DB/user are created in
# postgresql.nix. The module adds "postgres" to extraDependencies
# automatically once database.name = "psycopg2".
#
# TODO before first switch:
#   - settings.server_name: set the public domain of this homeserver.
#     Cannot be changed later without re-registering everything.
#   - settings.registration_requires_token: keep true for private
#     registration, or wire the OIDC provider below and flip to false.
{ lib, pkgs, ... }:

{
  # Synapse needs the local postgres service (matrix-synapse DB/user).
  imports = [ ./postgresql.nix ];

  services.matrix-synapse = {
    enable = true;

    settings = {
      server_name = "matrix.example.com";

      database = {
        name = "psycopg2";
        args = {
          user = "matrix-synapse";
          database = "matrix-synapse";
        };
      };

      # Private server: registration via token or OIDC (see below).
      registration_requires_token = true;

      # OIDC login against the local Keycloak instance. Uncomment and
      # create a matching "synapse" OIDC client in Keycloak
      # (redirect URI: https://<server_name>/_synapse/client/oidc/callback)
      # once Keycloak is reachable.
      #
      # oidc_providers = [
      #   {
      #     id = "keycloak";
      #     idp_name = "keycloak";
      #     issuer_url = "https://sso.example.com/realms/master";
      #     client_id = "synapse";
      #     client_secret = "<client secret from keycloak>";
      #   }
      # ];
    };

    # 25.11 module: "postgres" is added automatically because
    # database.name is psycopg2, and "oidc" is added automatically once
    # the oidc_providers block above is enabled. `extras` lists any
    # additional synapse optional-dependency groups.
    extras = [ ];
  };

  # Synapse client-server endpoint (federation 8448 can be opened later,
  # typically behind the same reverse proxy).
  networking.firewall.allowedTCPPorts = [ 8008 ];
}