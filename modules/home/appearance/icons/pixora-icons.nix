{ lib, stdenvNoCC, fetchFromGitHub, kdePackages }:

stdenvNoCC.mkDerivation {
  pname = "pixora-icons";
  version = "0-unstable-2026-11-20";

  src = fetchFromGitHub {
    owner = "tsora1603";
    repo = "pixora-icons";
    rev = "4b3ba3616e128a893730d85dcbf0227f61699d0c";
    hash = "sha256-HbGzGEXp1cHbMl7uKm744eCXGibRx1bB6npeLqziW0o=";
  };

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/icons
    # -a keeps the relative symlinks from pixora-dark into pixora
    cp -a pixora pixora-dark pixora-accent $out/share/icons/
    runHook postInstall
  '';

  # The themes inherit icons they lack from Breeze
  propagatedUserEnvPkgs = [ kdePackages.breeze-icons ];

  meta = {
    description = "16-bit pixel art icon theme";
    homepage = "https://github.com/tsora1603/pixora-icons";
    license = lib.licenses.cc-by-40;
    platforms = lib.platforms.linux;
  };
}
