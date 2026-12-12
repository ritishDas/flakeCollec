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
        config.allowUnfree=true;
        };


        in {
        devShells.default=pkgs.mkShell{
        name="Flake template";

        packages=with pkgs;[
        typescript-language-server
        tailwindcss-language-server
        nodejs
        bun
        pnpm
        vscode-js-debug

        # pkgs.google-cloud-sdk
        # pkgs.firebase-tools
# nginx
        ];
        };
        }
        );
}
