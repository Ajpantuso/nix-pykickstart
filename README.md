# nix-pykickstart

A Nix flake that provides the pykickstart Python package.

## Usage

### Build

```bash
nix build
```

### Run

```bash
nix run
```

### Install

```bash
nix profile install github:ajpantuso/nix-pykickstart
```

## Importing the Flake

Add this flake as an input to your `flake.nix`:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nix-pykickstart.url = "github:ajpantuso/nix-pykickstart";
  };

  outputs = { self, nixpkgs, nix-pykickstart }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.stdenv.mkDerivation {
        name = "my-project";
        buildInputs = [
          nix-pykickstart.packages.${system}.pykickstart
        ];
      };
    };
}
```

## Development

To enable pre-commit hooks:

```bash
pre-commit install
```

## License

This project is released into the public domain under the [Unlicense](UNLICENSE).
