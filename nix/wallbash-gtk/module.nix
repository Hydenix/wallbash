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
      cfg = config.hydenix.extensions.wallbash-gtk;
      allowUnfree = pkgs.config.allowUnfree or false;
    in
    {
      options.hydenix.extensions.wallbash-gtk = {
        enable = lib.mkEnableOption "Wallbash GTK theme";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.wallbash-gtk;
          defaultText = lib.literalExpression "hydenix-wallbash.packages.\${system}.wallbash-gtk";
          description = "The package to install from.";
        };
      };

      config = lib.mkIf cfg.enable {
        # Replaces the copy bundled with hydenix, if any.
        xdg.dataFile."themes/Wallbash-Gtk".source =
          lib.mkForce "${cfg.package}/share/themes/Wallbash-Gtk";
      };
    };
in
{
  flake = {
    modules.homeManager.wallbash-gtk = module;
      };
}
