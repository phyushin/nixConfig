# Editors, terminals, and editor extensions.
{
  pkgs,
  pkgs-unstable,
  ...
}:

{
  environment.systemPackages =
    (with pkgs; [
      direnv
      imhex
      kitty
      neovim
      tmux
      vscode-extensions.ms-dotnettools.csdevkit
      vscode-extensions.ms-dotnettools.vscode-dotnet-runtime
    ])
    ++ (with pkgs-unstable; [
      vscode
    ]);
}
