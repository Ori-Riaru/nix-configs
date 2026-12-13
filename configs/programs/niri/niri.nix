{
  pkgs,
  settings,
  config,
  ...
}: {
  home.packages = with pkgs; [
    xwayland-satellite
  ];

  programs.niri.settings = {
    input = {
      keyboard = {
        xkb = {
          layout = "us,us";
          variant = ",${settings.keyboard}";
          options = "";
        };
        repeat-delay = 180;
        repeat-rate = 30;
      };

      touchpad = {
        tap = true;
        natural-scroll = true;
      };
      # Pen tablet has no video output, so constrain its absolute range to the main monitor.
      tablet.map-to-output = "Dell Inc. DELL G3223Q C3PM6P3";

      focus-follows-mouse.enable = true;
      focus-follows-mouse.max-scroll-amount = "25%";
    };

    clipboard = {
      disable-primary = true;
    };

    outputs = {
      "eDP-1" = {
        mode = {
          height = 1920;
          width = 1080;
          refresh = 60.0;
        };
        scale = 1.25;
      };

      "HDMI-A-1" = {
        mode = {
          width = 1920;
          height = 1080;
          refresh = 60.0;
        };
        scale = 1;
        position = {
          x = 1920;
          y = 0;
        };
      };

      "Dell Inc. DELL G3223Q C3PM6P3" = {
        focus-at-startup = true;
        mode = {
          height = 2160;
          width = 3840;
          refresh = 143.963;
        };
        variable-refresh-rate = false;
        scale = 1.25;
        position = {
          x = 1152;
          y = 160;
        };
      };

      "Dell Inc. Dell S2417DG #ASMB1cSQQmDd" = {
        mode = {
          height = 1440;
          width = 2560;
          refresh = 143.998;
        };
        variable-refresh-rate = false;
        transform.rotation = 90;
        scale = 1.25;
        position = {
          x = 0;
          y = 0;
        };
      };

      "Seiko Epson Corporation SEC144A      0x58010025" = {
        mode = {
          height = 2880;
          width = 1600;
          refresh = 90.002;
        };
        scale = 1;
        position = {
          x = 4992;
          y = 160;
        };
      };

      # "Hewlett Packard HP 23cw 6CM5510JRK" = {
      #   mode = {
      #     height = 1080;
      #     width = 1920;
      #     refresh = 60.0;
      #   };
      #   transform.rotation = 180;
      #   scale = 1;
      #   position = {
      #     x = 1462;
      #     y = 0;
      #   };
      # };
    };

    layout = {
      gaps = config.theme.gap;
      center-focused-column = "never";
      default-column-display = "tabbed";
      empty-workspace-above-first = true;

      preset-column-widths = [
        {proportion = 0.3333333334;}
        {proportion = 0.5;}
        {proportion = 0.6666666667;}
        {proportion = 1.0;}
      ];
      preset-window-heights = [
        {proportion = 0.33333;}
        {proportion = 0.5;}
        {proportion = 0.66667;}
      ];

      default-column-width = {proportion = 0.5;};

      focus-ring = {
        enable = false;
        width = 1;
        active.color = "${config.theme.accent}";
        inactive.color = "${config.theme.card}";
      };

      background-color = "transparent";

      border = {
        enable = true;
        width = 3;
        active.color = "${config.theme.accent}";
        inactive.color = "${config.theme.card}";
        urgent.color = "${config.theme.red}";
      };

      # shadow = {
      #   softness = 30;
      #   spread = 5;
      #   offset = {
      #     x = 0;
      #     y = 5;
      #   };
      #   color = "#0007";
      # };
    };

    # Holds the previous frame until the resize is complete then immediately switches to the new frame
    animations.window-resize.custom-shader.text = ''
      vec4 resize_color(vec3 coords_curr_geo, vec3 size_curr_geo) {
          float eps = 0.00001;
          if (niri_clamped_progress < 1.0 - eps) {
              vec3 coords_prev_geo = niri_curr_geo_to_prev_geo * coords_curr_geo;
              if (coords_prev_geo.x < eps || coords_prev_geo.x > 1.0 - eps ||
                  coords_prev_geo.y < eps || coords_prev_geo.y > 1.0 - eps) {
                  return vec4(0.0784, 0.0784, 0.0784, 1.0);
              }
              vec3 coords_tex_prev = niri_geo_to_tex_prev * coords_prev_geo;
              return texture2D(niri_tex_prev, coords_tex_prev.st);
          } else {
              vec3 coords_tex_next = niri_geo_to_tex_next * coords_curr_geo;
              return texture2D(niri_tex_next, coords_tex_next.st);
          }
      }
    '';

    # overview.backdrop-color = "${config.theme.base}";

    layer-rules = [
      {
        matches = [
          {
            namespace = "^awww-daemon$";
          }
        ];
        place-within-backdrop = true;
      }
    ];

    spawn-at-startup = [
      {
        argv = ["openrgb" "--profile" "off"];
      }
    ];

    prefer-no-csd = true;
    screenshot-path = "~/Captures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";

    window-rules = [
      {
        matches = [
          {
            app-id = "firefox$";
            title = "^Picture-in-Picture$";
          }
        ];
        open-floating = true;
      }
      {
        matches = [
          {
            app-id = "org.gnome.Loupe";
          }
          {
            title = "AriaEx - Vivaldi";
          }
        ];
        open-floating = true;
      }
      {
        matches = [];
        geometry-corner-radius = {
          top-left = config.theme.radius + 0.0;
          top-right = config.theme.radius + 0.0;
          bottom-left = config.theme.radius + 0.0;
          bottom-right = config.theme.radius + 0.0;
        };
        clip-to-geometry = true;
      }
    ];

    hotkey-overlay.skip-at-startup = true;

    binds = {
      "Mod+slash".action.show-hotkey-overlay = {};

      "Mod+L".action.spawn = ["sh" "-c" "${pkgs.python314Packages.python-kasa}/bin/kasa --host ${settings.kasaIP} --username 'ori-riaru@proton.me' --password $(cat ${config.sops.secrets.kasa_pass.path}) toggle"];

      # System controls
      "Mod+Ctrl+L" = {
        action.spawn = "hyprlock";
        hotkey-overlay.title = "Lock the Screen";
      };
      "Mod+escape".action.quit = {};

      # Volume controls
      "XF86AudioRaiseVolume" = {
        action.spawn = ["wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "0.05+"];
        allow-when-locked = true;
      };
      "XF86AudioLowerVolume" = {
        action.spawn = ["wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "0.05-"];
        allow-when-locked = true;
      };
      "XF86AudioMute" = {
        action.spawn = ["wpctl" "set-mute" "@DEFAULT_AUDIO_SINK@" "toggle"];
        allow-when-locked = true;
      };
      "XF86AudioMicMute" = {
        action.spawn = ["wpctl" "set-mute" "@DEFAULT_AUDIO_SOURCE@" "toggle"];
        allow-when-locked = true;
      };

      # Brightness controls
      "XF86MonBrightnessUp" = {
        action.spawn = ["${pkgs.brightnessctl}/bin/brightnessctl" "set" "2.5%+"];
        allow-when-locked = true;
      };
      "XF86MonBrightnessDown" = {
        action.spawn = ["${pkgs.brightnessctl}/bin/brightnessctl" "set" "2.5%-"];
        allow-when-locked = true;
      };

      # Applications
      "Mod+G".action.spawn = ["walker"];
      "Mod+V".action.spawn = ["walker" "--provider" "clipboard"];
      "Mod+S".action.spawn = ["walker" "--provide" "websearch"];
      "Mod+Ctrl+G".action.spawn = ["systemd-run" "--user" "--scope" "ghostty"];
      "Mod+Ctrl+F".action.spawn = ["systemd-run" "--user" "--scope" "vivaldy"];
      "Mod+Ctrl+N".action.spawn = ["systemd-run" "--user" "--scope" "nautilus"];
      "Mod+Ctrl+C".action.spawn = ["systemd-run" "--user" "--scope" "zeditor"];
      "Mod+Ctrl+V".action.spawn = ["systemd-run" "--user" "--scope" "vesktop"];

      # Window Management
      "Mod+Q".action.close-window = {};
      "Mod+R".action.switch-preset-column-width = {};
      "Ctrl+Mod+R".action.switch-preset-column-width-back = {};
      "Mod+H".action.switch-preset-window-height-back = {};
      "Ctrl+Mod+H".action.switch-preset-window-height = {};
      "Shift+Mod+R".action.expand-column-to-available-width = {};

      "Mod+F".action.maximize-column = {};
      "Mod+Shift+F".action.fullscreen-window = {};
      "Mod+O" = {
        action.toggle-overview = {};
        repeat = false;
      };
      "Mod+W".action.toggle-window-floating = {};
      "Mod+T".action.toggle-column-tabbed-display = {};

      # Window Focus
      "Mod+Up".action.focus-window-or-workspace-up = {};
      "Mod+Down".action.focus-window-or-workspace-down = {};
      "Mod+Left".action.focus-column-left = {};
      "Mod+Right".action.focus-column-right = {};
      "Mod+Shift+W".action.switch-focus-between-floating-and-tiling = {};

      # Window Movement
      "Mod+Ctrl+Up".action.move-window-up-or-to-workspace-up = {};
      "Mod+Ctrl+Down".action.move-window-down-or-to-workspace-down = {};
      "Mod+Ctrl+Left".action.consume-or-expel-window-left = {};
      "Mod+Ctrl+Right".action.consume-or-expel-window-right = {};

      # Monitor Management
      "Mod+M" = {
        action.spawn = [
          "sh"
          "-c"
          "niri-msg output 'Dell Inc. Dell S2417DG #ASMB1cSQQmDd' toggle && niri-msg output 'Hewlett Packard HP 23cw 6CM5510JRK' toggle"
        ];
      };

      # Monitor Focus
      "Mod+D".action.focus-monitor-next = {};
      "Mod+1".action.focus-monitor = "Dell Inc. DELL G3223Q C3PM6P3";
      "Mod+2".action.focus-monitor = "Dell Inc. Dell S2417DG #ASMB1cSQQmDd";
      "Mod+3".action.focus-monitor = "Hewlett Packard HP 23cw 6CM5510JRK";
      "Ctrl+Mod+D".action.move-window-to-monitor-next = {};
      "Ctrl+Mod+1".action.move-window-to-monitor = "Dell Inc. DELL G3223Q C3PM6P3";
      "Ctrl+Mod+2".action.move-window-to-monitor = "Dell Inc. Dell S2417DG #ASMB1cSQQmDd";
      "Ctrl+Mod+3".action.move-window-to-monitor = "Hewlett Packard HP 23cw 6CM5510JRK";

      # Screenshots
      "Mod+P".action.screenshot = {};
      "Ctrl+Shift+Mod+P".action.screenshot-screen = {};
      "Ctrl+Mod+P".action.screenshot-window = {};
      "Mod+C".action.spawn = ["sh" "-c" "niri msg pick-color | grep -oE '#[0-9A-Fa-f]{6}' | tr -d '\\n' | wl-copy"];
    };
  };
}
