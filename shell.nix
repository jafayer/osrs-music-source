let
  # Keep this app on the Node 14 / npm 6 toolchain it was originally built
  # against (Create React App 4 and the npm v1 lockfile).
  pkgs = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/refs/heads/nixos-21.11.tar.gz";
  }) {};
in
pkgs.mkShell {
  packages = [
    pkgs.nodejs-14_x
  ];

  # Avoid host libraries shadowing the ones bundled with this Nix toolchain.
  shellHook = ''
    unset LD_LIBRARY_PATH
  '';
}
