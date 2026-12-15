{
  lib,
  stdenvNoCC,
  src,
  bash,
  zip,
  imagemagick,
  coreutils,
  gnused,
  gnugrep,
  file,
}:
stdenvNoCC.mkDerivation {
  pname = "hyde-telegram";
  version = "0-unstable-${lib.substring 0 8 (src.lastModifiedDate or "00000000")}";

  inherit src;

  dontConfigure = true;
  dontBuild = true;

  buildInputs = [ bash ];

  installPhase = ''
    runHook preInstall
    install -Dm644 telegram.dcol $out/share/hyde/wallbash/telegram.dcol
    install -Dm755 wallbash.telegram.sh $out/bin/wallbash.telegram.sh
    patchShebangs $out/bin

    # Upstream sources globalcontrol.sh from its own directory, which is
    # ~/.local/lib/hyde when HyDE installs it. In the store that file is not
    # next to the script, so read it from where HyDE puts it (LIB_DIR is set by hydenix).
    substituteInPlace $out/bin/wallbash.telegram.sh \
      --replace-fail 'source "''${scrDir}/globalcontrol.sh"' \
                     'source "''${LIB_DIR:-$HOME/.local/lib}/hyde/globalcontrol.sh"'

    # The script reads its own text ($0), so prepend to PATH instead of wrapping it.
    sed -i '1a export PATH="${
      lib.makeBinPath [
        zip
        imagemagick
        coreutils
        gnused
        gnugrep
        file
      ]
    }:$PATH"' $out/bin/wallbash.telegram.sh
    runHook postInstall
  '';

  meta = {
    description = "Wallbash theme generator for Telegram Desktop";
    homepage = "https://github.com/HyDE-Project/telegram";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.all;
  };
}