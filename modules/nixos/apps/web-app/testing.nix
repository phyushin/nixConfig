# Web app testing: API clients, proxies, and site tooling.
{
  pkgs,
  pkgs-unstable,
  ...
}:

{
  environment.systemPackages =
    (with pkgs; [
      altair
      gowitness
      hoppscotch # doesn't work on m1
      jq
      proxychains-ng
    ])
    ++ (with pkgs-unstable; [
      bruno
      (burpsuite.override { proEdition = false; })
      # (burpsuite.override { proEdition = true; })
    ]);
}
