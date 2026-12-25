{
  stdenv,
  fetchurl,
  autoPatchelfHook,
}: let
  version = "0.3.0";
in
  stdenv.mkDerivation {
    pname = "color-lsp";
    inherit version;

    src = fetchurl {
      url = "https://github.com/huacnlee/color-lsp/releases/download/v${version}/color-lsp-linux-amd64.tar.gz";
      hash = "sha256-ZeiSSa+B+elVVRpSKgDn9V/RNmRjKEIPEPj7EMMblsU=";
    };

    sourceRoot = ".";

    nativeBuildInputs = [autoPatchelfHook];
    # The release binary is dynamically linked against glibc and libgcc_s.
    buildInputs = [stdenv.cc.cc.lib];

    installPhase = ''
      runHook preInstall
      install -Dm755 color-lsp $out/bin/color-lsp
      runHook postInstall
    '';
  }
