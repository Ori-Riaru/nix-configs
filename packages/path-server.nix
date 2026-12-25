{
  stdenv,
  fetchurl,
  autoPatchelfHook,
}: let
  version = "1.4.4";
in
  stdenv.mkDerivation {
    pname = "path-server";
    inherit version;

    src = fetchurl {
      url = "https://github.com/kunlinglio/path-server/releases/download/v${version}/path-server_v${version}_x86_64-unknown-linux-gnu";
      hash = "sha256-J71FDivChX3HAAMT7ELJJSb6zlex3Kx1MtbWXkdfKuk=";
    };

    dontUnpack = true;

    nativeBuildInputs = [autoPatchelfHook];
    # The release binary is dynamically linked against glibc and libgcc_s.
    buildInputs = [stdenv.cc.cc.lib];

    installPhase = ''
      runHook preInstall
      install -Dm755 $src $out/bin/path-server
      runHook postInstall
    '';
  }
