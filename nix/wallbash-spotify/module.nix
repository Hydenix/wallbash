{ self, inputs, ... }:
let
  module =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.hydenix.extensions.wallbash-spotify;
      allowUnfree = pkgs.config.allowUnfree or false;
    in
    {
      # Brings in `programs.spicetify.*`; it stays inert until it is enabled below.
      imports = [ inputs.spicetify-nix.homeManagerModules.spicetify ];

      options.hydenix.extensions.wallbash-spotify = {
        enable = lib.mkEnableOption "Spicetify Sleek theme for wallbash";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.wallbash-spotify;
          defaultText = lib.literalExpression "hydenix-wallbash.packages.\${system}.wallbash-spotify";
          description = "The package to install the Sleek theme from.";
        };
        installApps = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = ''
            Install Spotify through spicetify-nix (https://gerg-l.github.io/spicetify-nix/),
            already patched with the Sleek theme. Spotify is unfree, so this only happens
            when allowUnfree is set. Do not also install pkgs.spotify.
          '';
        };
        colorScheme = lib.mkOption {
          type = lib.types.str;
          default = "Wealthy";
          description = "Section of the theme's color.ini that spicetify-nix applies.";
        };
      };

      config = lib.mkIf cfg.enable {
        # spicetify-nix builds the patched Spotify (theme included) in the Nix store,
        # so it installs the spiced Spotify itself through home.packages.
        programs.spicetify = lib.mkIf (cfg.installApps && allowUnfree) {
          enable = true;
          # mkDefault: your own programs.spicetify.theme / colorScheme win without mkForce.
          theme = lib.mkDefault {
            name = "Sleek";
            src = "${cfg.package}/share/spicetify/Themes/Sleek";
          };
          colorScheme = lib.mkDefault cfg.colorScheme;
        };

        warnings = lib.optional (cfg.installApps && !allowUnfree) (
          "hydenix extension: not installing unfree spotify (set nixpkgs.config.allowUnfree to install it)"
        );
      };
    };
in
{
  flake = {
    modules.homeManager.wallbash-spotify = module;
  };
}
