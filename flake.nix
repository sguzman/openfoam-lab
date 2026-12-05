{
  description = "Local OpenFOAM experimentation lab";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      # Keep a matched Mesa/GLVND stack local to the viewer on non-NixOS.
      paraviewSoftware = pkgs.writeShellScriptBin "lab-paraview-software" ''
        export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath [ pkgs.libglvnd pkgs.mesa ]}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
        export LIBGL_DRIVERS_PATH="${pkgs.mesa}/lib/dri"
        export __EGL_VENDOR_LIBRARY_DIRS="${pkgs.mesa}/share/glvnd/egl_vendor.d"
        unset __EGL_VENDOR_LIBRARY_FILENAMES
        export __GLX_VENDOR_LIBRARY_NAME=mesa
        export LIBGL_ALWAYS_SOFTWARE=1
        export GALLIUM_DRIVER=llvmpipe
        export QT_QPA_PLATFORM=xcb
        exec "${pkgs.paraview}/bin/paraview" "$@"
      '';
    in {
      devShells.${system} = {
        default = pkgs.mkShell {
          packages = with pkgs; [ openfoam paraview paraviewSoftware gmsh bash coreutils gawk ];
        };
        headless = pkgs.mkShell {
          packages = with pkgs; [ openfoam bash coreutils gawk ];
        };
      };
    };
}
