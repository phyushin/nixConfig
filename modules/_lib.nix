# Non-module helper — the `_` prefix keeps it out of auto-import.
#
# importDir turns a directory into a list of module paths:
#   - every *.nix file directly inside it (except default.nix and `_`-prefixed files)
#   - every subdirectory, resolved through its own default.nix
#
# This is what makes the tree dendritic: drop a file or a folder into any
# directory and it joins the configuration on the next eval — no import
# lists to maintain.
{ lib }:
{
  importDir =
    dir:
    builtins.filter (path: path != null) (
      lib.mapAttrsToList (
        name: type:
        if type == "directory" then
          dir + "/${name}"
        else if
          (type == "regular" || type == "symlink")
          && lib.hasSuffix ".nix" name
          && name != "default.nix"
          && !lib.hasPrefix "_" name
        then
          dir + "/${name}"
        else
          null
      ) (builtins.readDir dir)
    );
}
