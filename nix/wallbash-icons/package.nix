{ inputs, ... }:
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages.wallbash-icons = pkgs.callPackage ./_package.nix { src = inputs."src-wallbash-icons"; };
      checks.wallbash-icons = self'.packages.wallbash-icons;
    };
}
