{
  description = "Local OpenFOAM experimentation lab";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShells.${system} = {
        default = pkgs.mkShell {
          packages = with pkgs; [ openfoam paraview gmsh bash coreutils gawk ];
        };
        headless = pkgs.mkShell {
          packages = with pkgs; [ openfoam bash coreutils gawk ];
        };
      };
    };
}
