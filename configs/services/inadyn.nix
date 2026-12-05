{config, ...}: {
  services.inadyn = {
    enable = true;
    settings = {
      allow-ipv6 = false;
      provider = {
        "afraid.org" = {
          hostname = [
            "riaru.undo.it"
          ];
          username = "riaru";
          include = config.sops.templates."afraid_pass.conf".path;
        };
        "cloudflare.com" = {
          username = "riaru.xyz";
          hostname = [
            "riaru.xyz"
            "cloud.riaru.xyz"
            "derp.riaru.xyz"
            "git.riaru.xyz"
            "hs.riaru.xyz"
            "livekit.riaru.xyz"
            "mas.riaru.xyz"
            "matrix.riaru.xyz"
            "mov.riaru.xyz"
            "ori.riaru.xyz"
            "tail.riaru.xyz"
            "vault.riaru.xyz"
            "www.riaru.xyz"
          ];
          include = config.sops.templates."cloudflare_pass.conf".path;
        };
      };
      period = 600; # 10 minutes
    };
  };

  systemd.services.inadyn.serviceConfig.TimeoutStartSec = "5min";
}
