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
      cfg = config.hydenix.extensions.wallbash.terminal-emulators;
      allowUnfree = pkgs.config.allowUnfree or false;
    in
    {
      options.hydenix.extensions.wallbash.terminal-emulators = {
        enable = lib.mkEnableOption "Wallbash templates for terminal emulators";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.terminal-emulators;
          defaultText = lib.literalExpression "hydenix-wallbash.packages.\${system}.terminal-emulators";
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
        terminals = lib.mkOption {
          type = lib.types.listOf (
            lib.types.enum [
              "alacritty"
              "foot"
              "ghostty"
              "kitty"
              "warp-terminal"
              "wezterm"
            ]
          );
          default = [ "kitty" ];
          example = [
            "kitty"
            "foot"
          ];
          description = "Terminals to install the wallbash template for.";
        };
      };

      config = lib.mkIf cfg.enable {
        home.packages = lib.optionals cfg.installApps (
          map (t: pkgs.${t}) (lib.filter (t: t != "warp-terminal") cfg.terminals)
          ++ lib.optional (allowUnfree && builtins.elem "warp-terminal" cfg.terminals) pkgs.warp-terminal
        );
        warnings = lib.optional (cfg.installApps && !allowUnfree && builtins.elem "warp-terminal" cfg.terminals) "hydenix extension: not installing unfree warp-terminal (set nixpkgs.config.allowUnfree to install it)";
        xdg.configFile = lib.mkMerge [
          (lib.genAttrs (map (t: "hyde/wallbash/${cfg.wallbashDir}/${t}.dcol") cfg.terminals) (
            n: {
              source = "${cfg.package}/share/hyde/wallbash/${lib.removeSuffix ".dcol" (baseNameOf n)}.dcol";
            }
          ))
          (lib.mkIf (builtins.elem "wezterm" cfg.terminals) {
            "wezterm/hyde.lua".source = "${cfg.package}/share/hyde/wezterm/hyde.lua";
          })
        ];
      };
    };
in
{
  flake = {
    modules.homeManager.terminal-emulators = module;
  };
}
