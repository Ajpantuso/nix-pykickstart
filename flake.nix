{
  description = "A Nix flake for pykickstart Python package";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages = {
          default = self.packages.${system}.pykickstart;

          pykickstart = pkgs.python3Packages.buildPythonPackage rec {
            pname = "pykickstart";
            version = "3.48";
            pyproject = true;

            src = pkgs.fetchPypi {
              inherit pname version;
              hash = "sha256-ycj22sf2RV0QHQFVLSZfEm3rSUfR4WtdhTpijK5x+Ek=";
            };

            build-system = with pkgs.python3Packages; [ setuptools ];

            dependencies = with pkgs.python3Packages; [ requests six ];

            doCheck = true;

            meta = with pkgs.lib; {
              description = "Python library for manipulating kickstart files";
              homepage = "https://github.com/pykickstart/pykickstart";
              license = licenses.gpl2Plus;
              maintainers = [ ];
            };
          };
        };

      });
}
