{ inputs, ... }:
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages.zed = pkgs.callPackage ./_package.nix { src = inputs."src-zed"; };
      checks.zed = self'.packages.zed;
    };
}
