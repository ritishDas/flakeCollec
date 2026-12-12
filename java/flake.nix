{
  description = "Java dev environment with Maven and JDTLS";

  inputs = {
    nixpkgs.url = "nixpkgs";

    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
      in
      {
        devShells.default = pkgs.mkShell {
          name = "java-maven-dev";
          buildInputs = with pkgs;[
             jdk21        
             # jdt-language-server
          ] ;

          packages = with pkgs; [
             # maven
             gradle_9
             # jdt-language-server
             # vscode-extensions.vscjava.vscode-java-debug
          ];

          # Optional but very nice
           JAVA_HOME = pkgs.jdk21;

          shellHook = ''
            echo "☕ Java dev shell ready"
            java -version
          '';
        };
      });
}



# or jdk21
            # awscli2
            # maven
