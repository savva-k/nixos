
{ ... }:

{
  # Screen locker
  programs.hyprlock = {
    enable = true;

    settings = {
      general = {
        hide_cursor = true;
        ignore_empty_input = true;
        grace = 0;
      };

      animations = {
        enabled = true;
        bezier = [
          "easeOutQuint, 0.2, 0.8, 0.2, 1.0"
        ];
        animation = [
          "fadeIn, 1, 5, easeOutQuint"
          "fadeOut, 1, 5, easeOutQuint"
          "inputFieldDots, 1, 2, easeOutQuint"
        ];
      };

      background = [
        {
          monitor = "";
          path = "screenshot";
          blur_passes = 3;
          blur_size = 8;
          noise = 0.02;
          contrast = 0.9;
          brightness = 0.55;
          vibrancy = 0.18;
          vibrancy_darkness = 0.2;
        }
      ];

      # Large clock
      label = [
        {
          monitor = "";
          text = "$TIME";
          color = "rgba(255, 255, 255, 0.96)";
          font_size = 100;
          font_family = "sans-serif";
          font_weight = 300;
          position = "0, 125";
          halign = "center";
          valign = "center";
          shadow_passes = 2;
          shadow_size = 3;
          shadow_color = "rgba(0, 0, 0, 0.35)";
        }

        # Date
        {
          monitor = "";
          text = "cmd[update:60000] date +'%A, %d %B %Y'";
          color = "rgba(220, 215, 240, 0.85)";
          font_size = 17;
          font_family = "sans-serif";
          position = "0, 48";
          halign = "center";
          valign = "center";
        }

        # Greeting
        {
          monitor = "";
          text = "Welcome back, $USER";
          color = "rgba(220, 220, 235, 0.8)";
          font_size = 14;
          font_family = "sans-serif";
          position = "0, -45";
          halign = "center";
          valign = "center";
        }
      ];

      # Password field
      input-field = [
        {
          monitor = "";
          size = "320, 58";
          outline_thickness = 2;
          rounding = 18;

          dots_size = 0.25;
          dots_spacing = 0.3;
          dots_center = true;

          outer_color = "rgba(190, 165, 255, 0.75)";
          inner_color = "rgba(20, 20, 30, 0.75)";
          font_color = "rgba(255, 255, 255, 1.0)";

          check_color = "rgba(150, 220, 180, 1.0)";
          fail_color = "rgba(255, 100, 120, 1.0)";
          capslock_color = "rgba(255, 200, 100, 1.0)";

          placeholder_text = "Enter password";
          fail_text = "Incorrect password";
          fade_on_empty = false;
          hide_input = false;

          shadow_passes = 2;
          shadow_size = 4;
          shadow_color = "rgba(0, 0, 0, 0.3)";

          position = "0, -130";
          halign = "center";
          valign = "center";
        }
      ];
    };
  };

  # Idle manager
  services.hypridle = {
    enable = true;

    settings = {
      general = {
        lock_cmd = "pidof hyprlock || hyprlock";
      };

      listener = [
        {
          timeout = 600;
          on-timeout = ''
            loginctl lock-session && sleep 1 && hyprctl dispatch 'hl.dsp.dpms({ action = "disable" })'
          '';
        }
      ];
    };
  };
}
