{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    pkgs.SDL2
    pkgs.SDL2.dev
    pkgs.pkg-config
  ];

  shellHook = ''
    export PKG_CONFIG_PATH=${pkgs.SDL2.dev}/lib/pkgconfig
    export DISPLAY=${builtins.getEnv "DISPLAY"}
    export XAUTHORITY=${builtins.getEnv "XAUTHORITY"}
  '';
}
