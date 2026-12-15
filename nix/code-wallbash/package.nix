{ inputs, ... }:
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages.code-wallbash = pkgs.callPackage ./_package.nix { src = inputs."src-code-wallbash"; };
      checks.code-wallbash = self'.packages.code-wallbash;
    };
}
