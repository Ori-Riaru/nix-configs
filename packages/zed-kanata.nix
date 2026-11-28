{
  buildZedGrammar,
  buildZedRustExtension,
  fetchFromGitHub,
  rustPlatform,
}: let
  version = "0.1.2";

  src = fetchFromGitHub {
    owner = "willpuckett";
    repo = "zed-kanata";
    rev = "5a81a6453a09e2d14f836f49712dceabf56448ac";
    hash = "sha256-agqDS85MMTCZDKVhif08bRJ65E/gnK1PzUBai4IBBz0=";
  };

  grammar = buildZedGrammar {
    name = "kanata";
    version = "0.1.0";
    src = fetchFromGitHub {
      owner = "postsolar";
      repo = "tree-sitter-kanata";
      rev = "af53b4c35d6faa3b4ba7c317fb795a6eb679b42a";
      hash = "sha256-+7EiIkcSe4raApw1H1iQJC2aILLdSrM7Y3tAswbCO1o=";
    };
  };
in {
  extension = buildZedRustExtension {
    name = "kanata";
    inherit version src;
    grammars = [grammar];
    cargoHash = "sha256-13qNAdNj70y4p9dQsE1vB3KfOaR6WOQt2yRe2yRGSJo=";
  };

  languageServer = rustPlatform.buildRustPackage {
    pname = "kanata-lsp";
    inherit version;
    # Isolate the crate so Cargo doesn't pick up the workspace root, which
    # depends on zed_extension_api (only needed by the WASM extension).
    src = "${src}/kanata-lsp";
    cargoHash = "sha256-dXbO/cXIeQrhzd2jTzSzk6p+/HNJmyj0HBc2IFihlqE=";
  };
}
