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
      cfg = config.hydenix.extensions.wallbash.telegram;
      allowUnfree = pkgs.config.allowUnfree or false;
    in
    {
      options.hydenix.extensions.wallbash.telegram = {
        enable = lib.mkEnableOption "Telegram wallbash theme generator";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.telegram;
          defaultText = lib.literalExpression "hydenix-wallbash.packages.\${system}.telegram";
          description = "The package to install from.";
        };
        wallbashDir = lib.mkOption {
          type = lib.types.enum [
            "always"
            "theme"
          ];
          default = "always";
          description = ''
            Which wallbash directory the template goes into:
            "always" is applied for every wallpaper, "theme" only when the active theme asks for it.
          '';
        };
        installApps = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Also install the application(s) this extension themes (unfree ones only when allowUnfree is set).";
        };
      };

      config = lib.mkIf cfg.enable {
        home.packages = [ cfg.package ] ++ lib.optional cfg.installApps pkgs.telegram-desktop;
        xdg.configFile."hyde/wallbash/${cfg.wallbashDir}/telegram.dcol".source =
          "${cfg.package}/share/hyde/wallbash/telegram.dcol";
      };
    };
in
{
  flake = {
    modules.homeManager.telegram = module;
      };
}
