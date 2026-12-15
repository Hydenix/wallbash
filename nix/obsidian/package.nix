{ inputs, ... }:
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages.obsidian = pkgs.callPackage ./_package.nix { src = inputs."src-obsidian"; };
      checks.obsidian = self'.packages.obsidian;
    };
}
