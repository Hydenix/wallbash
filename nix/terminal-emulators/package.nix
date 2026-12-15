{ inputs, ... }:
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages.terminal-emulators = pkgs.callPackage ./_package.nix { src = inputs."src-terminal-emulators"; };
      checks.terminal-emulators = self'.packages.terminal-emulators;
    };
}
