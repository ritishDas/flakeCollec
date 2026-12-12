{
  description="A flake template";
  inputs={
    nixpkgs.url="nixpkgs";
    flake-utils.url="github:numtide/flake-utils";
  };
    outputs={self,nixpkgs,flake-utils}:
  flake-utils.lib.eachDefaultSystem(system:
      let
        pkgs=import nixpkgs{
          inherit system;
  };
      in {

devShells.default=pkgs.mkShell{
          name="Flake template";

# buildInputs=[
#
#       pkgs.libxkbcommon
#       pkgs.wayland-scanner
#       pkgs.gdb
#       pkgs.wayland
#       pkgs.pkg-config
#       pkgs.glfw
#       pkgs.libffi
#       pkgs.raylib
#       pkgs.libpq
#       pkgs.jam
#       pkgs.boost-build
#       pkgs.check
#
# ];


buildInputs=[
pkgs.sqlite
pkgs.blend2d
pkgs.raylib
pkgs.pkg-config
];


      packages = with pkgs;[
      clang-tools
      gcc
      bear
      gnumake
      luajit
      cmake
      gdb
      ];

        };
      }
    );
}
