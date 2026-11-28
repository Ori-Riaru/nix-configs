{
  home.file.".config/kanata/apps.json".text = builtins.toJSON [
      {
        "class" = "blender";
        "layer" = "blender";
      }
    ];
}
