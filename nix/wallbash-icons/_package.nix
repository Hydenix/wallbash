{
  lib,
  stdenvNoCC,
  src,
}:
stdenvNoCC.mkDerivation {
  pname = "hyde-wallbash-icons";
  version = "0-unstable-${lib.substring 0 8 (src.lastModifiedDate or "00000000")}";

  inherit src;

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/icons
    cp -r wallbash-icons $out/share/icons/Wallbash-Icon
    runHook postInstall
  '';

  meta = {
    description = "Wallbash icon set";
    homepage = "https://github.com/HyDE-Project/wallbash-icons";
    platforms = lib.platforms.all;
  };
}
