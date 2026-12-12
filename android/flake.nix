{
  description = "Minimal Android + Flutter Dev Shell";

  inputs = {
    nixpkgs.url = "nixpkgs";
    # nixpkgsUnstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    kotlinLsp.url = "path:./kotlinLsp";
  };

  outputs = { self, nixpkgs, flake-utils,  kotlinLsp }:

    flake-utils.lib.eachDefaultSystem (system:

        let
        pkgs = import nixpkgs {
        inherit system;
        config = {
        allowUnfree = true;
        android_sdk.accept_license = true;
        };
        };


        android = pkgs.androidenv.composeAndroidPackages {



        includeNDK = true;
        ndkVersions = [ "28.2.13676358" ]; 

        includeCmake = true;
        cmakeVersions = ["3.22.1"];


        # includeEmulator = true;
        # includeSystemImages=true;

        # systemImageTypes = [ "default" ];
        # abiVersions = [ "x86_64" ];

        platformVersions = ["35"  "36" ];
        buildToolsVersions = ["35.0.0"  "36.0.0" ];
        };

        # jetbrains-kotlin-lsp = pkgs.callPackage ./kotlin-lsp.nix {
        #   openjdk = pkgs.jdk21;
        # };

        in
        {
          devShells.default = pkgs.mkShell {
            packages = [
              android.androidsdk
                pkgs.flutter
                pkgs.jdk21
                pkgs.gradle_9
                pkgs.kotlin
                kotlinLsp.packages.${system}.default
                # latestpkgs.kotlin-language-server
                # jetbrains-kotlin-lsp
            ];


            JAVA_HOME = "${pkgs.jdk21}";

            shellHook = ''
              export ANDROID_HOME=${android.androidsdk}/libexec/android-sdk

              export ANDROID_CMAKE_HOME=$ANDROID_HOME/cmake/3.22.1
              export ANDROID_NDK_HOME=$ANDROID_HOME/ndk/28.2.13676358

              export XDG_DATA_DIRS="$GSETTINGS_SCHEMAS_PATH" 

              export ANDROID_SDK_ROOT=$ANDROID_HOME
              export ANDROID_SDK_HOME="$HOME/.android"

              export ANDROID_AVD_HOME="$HOME/.android/avd"
              # export QT_QPA_PLATFORM=xcb

              echo "Android Environment Ready 🚀🚀🚀"
'';
          };
        }
        );
}




