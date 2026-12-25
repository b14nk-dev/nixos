{ lib, stdenv, fetchzip, pkg-config, wayland, wayland-scanner }:
stdenv.mkDerivation {
  pname = "dwlmsg";
  version = "0.9-unstable";
  src = fetchzip {
    url = "https://codeberg.org/julmajustus/dwlmsg/archive/361e983914a32c59949c0422d36605486ba8213c.tar.gz";
    hash = "sha256-VGc3iDFsm38gKnWbb1Aegbi46JF4PMGFUc5J/iXSjkU=";
  };
  nativeBuildInputs = [ pkg-config wayland-scanner ];
  buildInputs = [ wayland ];
  makeFlags = [ "WAYLAND_SCANNER=wayland-scanner" "PREFIX=$(out)" ];
  meta = with lib; {
    description = "Send IPC messages to dwl";
    homepage = "https://codeberg.org/julmajustus/dwlmsg";
    license = licenses.mit;
    platforms = platforms.linux;
  };
}
