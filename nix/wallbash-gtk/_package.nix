{
  lib,
  stdenvNoCC,
  src,
}:
stdenvNoCC.mkDerivation {
  pname = "hyde-wallbash-gtk";
  version = "0-unstable-${lib.substring 0 8 (src.lastModifiedDate or "00000000")}";

  inherit src;

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/themes
    cp -r Wallbash-Gtk $out/share/themes/Wallbash-Gtk
    runHook postInstall
  '';

  meta = {
    description = "Wallbash GTK theme";
    homepage = "https://github.com/HyDE-Project/wallbash-gtk";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.all;
  };
}
