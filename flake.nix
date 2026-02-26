{
  description = "Spec Kit - A toolkit for Spec-Driven Development";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        python = pkgs.python312;
      in
      {
        packages.default = python.pkgs.buildPythonApplication {
          pname = "specify-cli";
          version = "0.1.6";
          pyproject = true;

          src = pkgs.fetchFromGitHub {
            owner = "github";
            repo = "spec-kit";
            rev = "61b0637a6dc8d9a72372acc1200301d84c91470a";
            hash = "sha256-5HPEpWjY7eK7dq3fPboZ0mGCBcuUX6rwwX7OhNH7ANw=";
          };

          build-system = [ python.pkgs.hatchling ];

          dependencies = with python.pkgs; [
            typer
            click
            rich
            httpx
            socksio
            platformdirs
            readchar
            truststore
            pyyaml
            packaging
          ];

          meta = {
            description = "A toolkit for Spec-Driven Development";
            homepage = "https://github.com/github/spec-kit";
            license = pkgs.lib.licenses.mit;
            mainProgram = "specify";
          };
        };
      }
    );
}
