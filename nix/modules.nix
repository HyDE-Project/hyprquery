{ self, ... }:
let
  # The same options work in NixOS and Home Manager; only the list differs.
  hyprqueryModule =
    packageList:
    { config, lib, pkgs, ... }:
    let
      cfg = config.programs.hyprquery;
    in
    {
      options.programs.hyprquery = {
        enable = lib.mkEnableOption "hyprquery";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
          defaultText = lib.literalExpression "hyprquery.packages.\${system}.default";
          description = "The hyprquery package to install.";
        };
      };

      config = lib.mkIf cfg.enable (packageList cfg.package);
    };
in
{
  flake = {
    modules.nixos.hyprquery = hyprqueryModule (package: {
      environment.systemPackages = [ package ];
    });
    modules.homeManager.hyprquery = hyprqueryModule (package: {
      home.packages = [ package ];
    });

    nixosModules.default = self.modules.nixos.hyprquery;
    homeModules.default = self.modules.homeManager.hyprquery;
  };
}
