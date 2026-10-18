{
  lib,
  stdenvNoCC,
  fetchurl,
}:
stdenvNoCC.mkDerivation rec {
  pname = "jj-ryu";
  version = "0.0.1-alpha.12";

  src = fetchurl {
    url = "https://github.com/dmmulroy/jj-ryu/releases/download/v${version}/ryu-darwin-arm64.tar.gz";
    sha256 = "865e39ab0529dc5db9f1bf9fbc2af2696d8bdcbac50bc342d5ae2d64ccd2a557";
  };

  sourceRoot = ".";
  dontBuild = true;
  installPhase = ''
    runHook preInstall
    install -Dm755 ryu "$out/bin/ryu"
    runHook postInstall
  '';

  meta = {
    description = "Stacked pull requests for Jujutsu";
    homepage = "https://github.com/dmmulroy/jj-ryu";
    license = lib.licenses.mit;
    platforms = [ "aarch64-darwin" ];
    mainProgram = "ryu";
  };
}
