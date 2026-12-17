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
      cfg = config.hydenix.extensions.wallbash.spicetify;
      allowUnfree = pkgs.config.allowUnfree or false;
      spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};

      defaultSleekTheme = {
        name = "Sleek";
        src = "${cfg.package}/share/spicetify/Themes/Sleek";
      };

      resolvedTheme =
        if builtins.isString cfg.theme then
          spicePkgs.themes.${cfg.theme}
        else
          cfg.theme;
    in
    {
      # Brings in `programs.spicetify.*`; it stays inert until it is enabled below.
      imports = [ inputs.spicetify-nix.homeManagerModules.spicetify ];

      options.hydenix.extensions.wallbash.spicetify = {
        enable = lib.mkEnableOption "Spicetify Sleek theme for wallbash";

        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.spicetify;
          defaultText = lib.literalExpression "wallbash.packages.\${system}.spicetify";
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

        theme = lib.mkOption {
          type = lib.types.either lib.types.str (lib.types.attrsOf lib.types.anything);
          default = {
            name = "Sleek";
            src = "${self.packages.${pkgs.stdenv.hostPlatform.system}.spicetify}/share/spicetify/Themes/Sleek";
          };
          defaultText = lib.literalExpression ''
            {
              name = "Sleek";
              src = "''${config.hydenix.extensions.spicetify.package}/share/spicetify/Themes/Sleek";
            }
          '';
          description = ''
            Spicetify theme to use. Pass a string to select an attribute from
            `spicePkgs.themes` (for example `"text"`), or an attribute set/derivation
            compatible with `programs.spicetify.theme`.
          '';
        };

        colorScheme = lib.mkOption {
          type = lib.types.str;
          default = "Wealthy";
          description = "Section of the theme's color.ini that spicetify-nix applies.";
        };

        extensions = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [];
          description = "List of Spicetify extension names from spicePkgs.extensions to enable.";
        };

        apps = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [];
          description = "List of Spicetify custom app names from spicePkgs.apps to enable.";
        };
      };

      config = lib.mkIf cfg.enable {
        # spicetify-nix builds the patched Spotify (theme included) in the Nix store,
        # so it installs the spiced Spotify itself through home.packages.
        programs.spicetify = lib.mkIf (cfg.installApps && allowUnfree) {
          enable = true;
          # mkDefault: your own programs.spicetify.theme / colorScheme win without mkForce.
          theme = lib.mkDefault (
            if cfg.theme == {
              name = "Sleek";
              src = "${self.packages.${pkgs.stdenv.hostPlatform.system}.spicetify}/share/spicetify/Themes/Sleek";
            } then
              defaultSleekTheme
            else
              resolvedTheme
          );
          colorScheme = lib.mkDefault cfg.colorScheme;
          enabledExtensions = map (ext: spicePkgs.extensions.${ext}) cfg.extensions;
          enabledCustomApps = map (app: spicePkgs.apps.${app}) cfg.apps;
        };

        warnings = lib.optional (cfg.installApps && !allowUnfree) (
          "hydenix extension: not installing unfree spotify (set nixpkgs.config.allowUnfree to install it)"
        );
      };
    };
in
{
  flake = {
    modules.homeManager.spicetify = module;
  };
}