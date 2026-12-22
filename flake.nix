{
  description = "A Java and Gradle development shell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
        jdkVersion = "17";
        jdk = pkgs.${"jdk${jdkVersion}"};
      in
      {
        devShells.default = pkgs.mkShell {
          JAVA_HOME = "${jdk}";

          packages = [
            jdk
            (pkgs.gradle.override { java = jdk; })
            pkgs.jdt-language-server

            # nix tools
            pkgs.nixfmt
            pkgs.statix
            pkgs.deadnix

            # other tools
            pkgs.just
            pkgs.fd
          ];
        };
      }
    );
}
