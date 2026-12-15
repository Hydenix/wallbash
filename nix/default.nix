{
  self,
  inputs,
  lib,
  ...
}:
let
  names = [
    "code-wallbash"
    "obsidian"
    "telegram"
    "terminal-emulators"
    "wallbash-gtk"
    "wallbash-icons"
    "wallbash-spotify"
    "zed"
  ];
in
{
  flake = {
    # `homeModules.default` brings in every module; each is still off until enabled.
    homeModules = {
      default.imports = map (n: self.modules.homeManager.${n}) names;
    }
    // lib.genAttrs names (n: self.modules.homeManager.${n});

    # Namespaced on purpose: a bare `obsidian`, `telegram` or `zed` would shadow the
    # real nixpkgs apps. Use it as `package = pkgs.hydenix-wallbash.<name>`.
    overlays.default = final: _prev: {
      hydenix-wallbash = lib.genAttrs names (
        n: final.callPackage ./${n}/_package.nix { src = inputs."src-${n}"; }
      );
    };
  };

  perSystem =
    { pkgs, self', ... }:
    {
      # Everything in one closure: `nix build`.
      packages.default = pkgs.symlinkJoin {
        name = "hydenix-wallbash";
        paths = map (n: self'.packages.${n}) names;
      };
    };
}
