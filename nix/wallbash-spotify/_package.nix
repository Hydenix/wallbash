{
  lib,
  stdenvNoCC,
  src,
}:
stdenvNoCC.mkDerivation {
  pname = "hyde-wallbash-spotify";
  version = "0-unstable-${lib.substring 0 8 (src.lastModifiedDate or "00000000")}";

  inherit src;

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 Sleek/color.ini $out/share/spicetify/Themes/Sleek/color.ini
    install -Dm644 Sleek/user.css $out/share/spicetify/Themes/Sleek/user.css
    runHook postInstall
  '';

  meta = {
    description = "Spicetify Sleek theme used by the wallbash spotify template";
    homepage = "https://github.com/HyDE-Project/wallbash-spotify";
    platforms = lib.platforms.all;
  };
}
