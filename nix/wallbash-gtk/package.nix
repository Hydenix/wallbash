{ inputs, ... }:
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages.wallbash-gtk = pkgs.callPackage ./_package.nix { src = inputs."src-wallbash-gtk"; };
      checks.wallbash-gtk = self'.packages.wallbash-gtk;
    };
}
