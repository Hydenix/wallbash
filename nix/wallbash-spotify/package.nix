{ inputs, ... }:
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages.wallbash-spotify = pkgs.callPackage ./_package.nix { src = inputs."src-wallbash-spotify"; };
      checks.wallbash-spotify = self'.packages.wallbash-spotify;
    };
}
