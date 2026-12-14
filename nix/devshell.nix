{ inputs, ... }:
{
  perSystem =
    { pkgs, system, self', ... }:
    {
      devShells.default = pkgs.mkShell {
        # cmake, pkg-config and the libraries come from the package itself.
        inputsFrom = [ self'.packages.hyprquery ];
        packages = [
          pkgs.clang-tools
          pkgs.gdb
          pkgs.valgrind
          pkgs.nixfmt-rfc-style
          inputs.nixpkgs-tools.legacyPackages.${system}.tack
        ];

        CMAKE_EXPORT_COMPILE_COMMANDS = "ON";
      };
    };
}
