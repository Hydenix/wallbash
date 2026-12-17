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
      cfg = config.hydenix.extensions.wallbash.zed;
      allowUnfree = pkgs.config.allowUnfree or false;
    in
    {
      options.hydenix.extensions.wallbash.zed = {
        enable = lib.mkEnableOption "Zed editor wallbash template";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.zed;
          defaultText = lib.literalExpression "hydenix-wallbash.packages.\${system}.zed";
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
        xdg.configFile."hyde/wallbash/${cfg.wallbashDir}/zeditor.dcol".source =
          "${cfg.package}/share/hyde/wallbash/zeditor.dcol";
        home.packages = lib.optional cfg.installApps pkgs.zed-editor;
      };
    };
in
{
  flake = {
    modules.homeManager.zed = module;
  };
}
