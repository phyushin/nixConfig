# Language toolchains, build tools, and package managers.
{
  pkgs,
  pkgs-unstable,
  ...
}:

{
  environment.systemPackages =
    (with pkgs; [
      gcc
      gdb
      git
      go
      jdk11
      kicad # EDA
      nodejs_24
      # @angular/cli was nodePackages."@angular/cli" pre-26.11; nodePackages
      # was removed and the package was not moved to top level. Install it
      # per-project with yarn/npm when needed.
      platformio
      platformio-core
      python312
      (python312.withPackages (ps: [ ps.requests ]))
      python312Packages.numpy
      python312Packages.pandas
      python312Packages.pip
      python312Packages.pipx
      python312Packages.requests
      python312Packages.wcwidth
      rbenv
      rgbds
      ruby
      uv
      vscode-extensions.platformio.platformio-vscode-ide
      yarn
    ])
    ++ (with pkgs-unstable; [
      nixfmt
    ]);
}
