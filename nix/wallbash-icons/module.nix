{ self, ... }:
let
  module =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.hydenix.extensions.wallbash-icons;
      allowUnfree = pkgs.config.allowUnfree or false;
    in
    {
      options.hydenix.extensions.wallbash-icons = {
        enable = lib.mkEnableOption "Wallbash icon set";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.wallbash-icons;
          defaultText = lib.literalExpression "hydenix-wallbash.packages.\${system}.wallbash-icons";
          description = "The package to install from.";
        };
      };

      config = lib.mkIf cfg.enable {
        # Replaces the copy bundled with hydenix, if any.
        xdg.dataFile."icons/Wallbash-Icon".source =
          lib.mkForce "${cfg.package}/share/icons/Wallbash-Icon";
      };
    };
in
{
  flake = {
    modules.homeManager.wallbash-icons = module;
      };
}
