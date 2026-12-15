{
  lib,
  stdenvNoCC,
  src,
}:
stdenvNoCC.mkDerivation {
  pname = "hyde-zed";
  version = "0-unstable-${lib.substring 0 8 (src.lastModifiedDate or "00000000")}";

  inherit src;

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 zeditor.dcol $out/share/hyde/wallbash/zeditor.dcol
    runHook postInstall
  '';

  meta = {
    description = "Wallbash template for the Zed editor";
    homepage = "https://github.com/HyDE-Project/zed";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.all;
  };
}
