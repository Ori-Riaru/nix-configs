{pkgs, ...}: {
  services.hardware.openrgb.enable = true;

  systemd.services.openrgb-resume = {
    description = "Re-apply OpenRGB profile after resume";
    wantedBy = ["post-resume.target"];
    after = ["post-resume.target"];
    serviceConfig = {
      Type = "oneshot";
      ExecStartPre = "${pkgs.coreutils}/bin/sleep 2";
      ExecStart = "${pkgs.openrgb}/bin/openrgb --profile off";
    };
  };
}
