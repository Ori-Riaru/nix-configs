{
  pkgs,
  inputs,
}: let
  zedKanata = pkgs.callPackage ./zed-kanata.nix {};
in {
  simple-kickoff = pkgs.callPackage ./simple-kickoff.nix {};
  sddm-theme-corners = pkgs.callPackage ./sddm-theme-corners.nix {};
  kde-geometry-change = pkgs.callPackage ./kde-geometry-change.nix {};
  clipse-gui = pkgs.callPackage ./clipse-gui.nix {};
  niri-taskbar = pkgs.callPackage ./niri-taskbar.nix {};
  eigen-blender = pkgs.callPackage ./eigen-blender.nix {};
  zed-nix-with-injections = pkgs.zed-extensions.nix.overrideAttrs (old: {
    patches = (old.patches or []) ++ [./nix-injections.patch];
  });
  zed-kanata-extension = zedKanata.extension;
  kanata-lsp = zedKanata.languageServer;
  path-server = pkgs.callPackage ./path-server.nix {};
  color-lsp = pkgs.callPackage ./color-lsp.nix {};
}
