{ inputs, ... }:
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages.spicetify = pkgs.callPackage ./_package.nix { src = inputs."src-spicetify"; };
      checks.spicetify = self'.packages.spicetify;
    };
}
