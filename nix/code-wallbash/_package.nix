{
  lib,
  stdenvNoCC,
  vscode-utils,
  src,
}:
let
  extension = vscode-utils.buildVscodeExtension {
    pname = "wallbash";
    version = "0.3.6";
    src = "${src}/release/Code_Wallbash.vsix";
    vscodeExtPublisher = "TheHyDEProject";
    vscodeExtName = "wallbash";
    vscodeExtUniqueId = "TheHyDEProject.wallbash";
  };
in
stdenvNoCC.mkDerivation {
  pname = "hyde-code-wallbash";
  version = "0-unstable-${lib.substring 0 8 (src.lastModifiedDate or "00000000")}";

  inherit src;

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 wallbash/code.dcol $out/share/hyde/wallbash/code.dcol
    runHook postInstall
  '';

  passthru = { inherit extension; };

  meta = {
    description = "Wallbash theme extension for VS Code";
    homepage = "https://github.com/HyDE-Project/code-wallbash";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.all;
  };
}
