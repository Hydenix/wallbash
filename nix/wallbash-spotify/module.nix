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
      cfg = config.hydenix.extensions.wallbash-spotify;
      allowUnfree = pkgs.config.allowUnfree or false;
    in
    {
      options.hydenix.extensions.wallbash-spotify = {
        enable = lib.mkEnableOption "Spicetify Sleek theme for wallbash";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.wallbash-spotify;
          defaultText = lib.literalExpression "hydenix-wallbash.packages.\${system}.wallbash-spotify";
          description = "The package to install from.";
        };
        installApps = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Also install the application(s) this extension themes (unfree ones only when allowUnfree is set).";
        };
      };

      config = lib.mkIf cfg.enable {
        xdg.configFile."spicetify/Themes/Sleek/user.css".source =
          "${cfg.package}/share/spicetify/Themes/Sleek/user.css";
        # color.ini is rewritten by wallbash, so it is copied once and left writable.
        home.activation.hydenixSpotifyColors = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
          dest="${config.xdg.configHome}/spicetify/Themes/Sleek/color.ini"
          if [ ! -e "$dest" ]; then
            run install -Dm644 "${cfg.package}/share/spicetify/Themes/Sleek/color.ini" "$dest"
          fi
        '';
        home.packages = lib.optionals cfg.installApps (
          [  ] ++ lib.optionals allowUnfree [ pkgs.spotify ]
        );
        warnings = lib.optional (cfg.installApps && !allowUnfree && "pkgs.spotify" != "") (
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
