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
      cfg = config.hydenix.extensions.code-wallbash;
      allowUnfree = pkgs.config.allowUnfree or false;
    in
    {
      options.hydenix.extensions.code-wallbash = {
        enable = lib.mkEnableOption "VS Code wallbash extension";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.code-wallbash;
          defaultText = lib.literalExpression "hydenix-wallbash.packages.\${system}.code-wallbash";
          description = "The package to install from.";
        };
        installApps = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Also install the application(s) this extension themes (unfree ones only when allowUnfree is set).";
        };
        installDcol = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = ''
            Also link code.dcol into the wallbash directory. Leave this off while the
            extension copies the template itself (its default); enable it if you turn that off.
          '';
        };
      };

      config = lib.mkIf cfg.enable {
        # installApps turns programs.vscode on (unfree, so only with allowUnfree).
        programs.vscode.enable = lib.mkIf (cfg.installApps && allowUnfree) (lib.mkDefault true);
        warnings = lib.optional (cfg.installApps && !allowUnfree) "hydenix extension: not enabling unfree vscode (set nixpkgs.config.allowUnfree to install it)";
        programs.vscode.profiles.default.extensions = lib.mkIf config.programs.vscode.enable [
          cfg.package.extension
        ];
        xdg.configFile."hyde/wallbash/theme/code.dcol" = lib.mkIf cfg.installDcol {
          source = "${cfg.package}/share/hyde/wallbash/code.dcol";
        };
      };
    };
in
{
  flake = {
    modules.homeManager.code-wallbash = module;
      };
}
