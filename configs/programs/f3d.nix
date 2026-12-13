{
  pkgs,
  config,
  ...
}: let
  hexToRgb = hex: let
    clean = builtins.substring 1 (builtins.stringLength hex - 1) hex;
    r = fromTOML "x=0x${builtins.substring 0 2 clean}";
    g = fromTOML "x=0x${builtins.substring 2 2 clean}";
    b = fromTOML "x=0x${builtins.substring 4 2 clean}";
  in "${toString (r.x / 255.0)},${toString (g.x / 255.0)},${toString (b.x / 255.0)}";
in {
  home.packages = with pkgs; [
    f3d
  ];

  home.file.".config/f3d/config.json".text = builtins.toJSON [
    {
      options = {
        background-color = "${hexToRgb config.theme.section}";
      };
    }
  ];
}
