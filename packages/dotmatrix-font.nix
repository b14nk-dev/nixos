{ lib, stdenv }:
let
  rev = "32b6de8d13ab080ed7a0b48790c1ab597521b77d";
in
stdenv.mkDerivation {
  pname = "dotmatrix-font";
  version = "git-${builtins.substring 0 7 rev}";
  src = ../fonts;
  dontBuild = true;
  installPhase = ''
    runHook preInstall
    install -Dm644 -t $out/share/fonts/opentype *.otf
    runHook postInstall
  '';
  meta = with lib; {
    description = "Dot-matrix coding font (DotMatrix Mono, Code, Sans)";
    homepage = "https://github.com/Gissio/font_DotMatrix";
    license = licenses.ofl;
  };
}
