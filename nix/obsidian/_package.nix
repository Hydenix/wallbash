{
  lib,
  stdenvNoCC,
  src,
}:
stdenvNoCC.mkDerivation {
  pname = "hyde-obsidian";
  version = "0-unstable-${lib.substring 0 8 (src.lastModifiedDate or "00000000")}";

  inherit src;

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 obsidian.dcol $out/share/hyde/wallbash/obsidian.dcol
    install -Dm644 manifest.json $out/share/obsidian/themes/Wallbash/manifest.json
    runHook postInstall
  '';

  meta = {
    description = "Wallbash theme for Obsidian";
    homepage = "https://github.com/HyDE-Project/obsidian";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.all;
  };
}
