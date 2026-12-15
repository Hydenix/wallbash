{ inputs, ... }:
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages.telegram = pkgs.callPackage ./_package.nix { src = inputs."src-telegram"; };
      checks.telegram = self'.packages.telegram;
    };
}
