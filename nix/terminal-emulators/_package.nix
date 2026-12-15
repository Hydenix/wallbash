{
  lib,
  stdenvNoCC,
  src,
}:
stdenvNoCC.mkDerivation {
  pname = "hyde-terminal-emulators";
  version = "0-unstable-${lib.substring 0 8 (src.lastModifiedDate or "00000000")}";

  inherit src;

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    for t in alacritty foot ghostty kitty wezterm; do
      install -Dm644 $t/$t.dcol $out/share/hyde/wallbash/$t.dcol
    done
    install -Dm644 warp/warp-terminal.dcol $out/share/hyde/wallbash/warp-terminal.dcol
    install -Dm644 wezterm/hyde.lua $out/share/hyde/wezterm/hyde.lua
    runHook postInstall
  '';

  meta = {
    description = "Wallbash templates for alacritty, foot, ghostty, kitty, warp and wezterm";
    homepage = "https://github.com/HyDE-Project/terminal-emulators";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.all;
  };
}
