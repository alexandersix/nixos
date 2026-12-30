let
  frame = position:
    {
      inherit position;
      thickness = 12;
      background_opacity = 1.0;
      radius = 0;
      concave_edge_corners = false;
      margin_ends = 0;
      margin_edge = 0;
      reserve_space = true;
      shadow = false;
      padding = 0;
      widget_spacing = 0;
      start = [];
      center = [];
      end = [];
    }
    // (
      if position == "bottom"
      then {
        radius_bottom_left = 0;
        radius_bottom_right = 0;
      }
      else if position == "left"
      then {
        radius_top_left = 0;
        radius_bottom_left = 0;
      }
      else {
        radius_top_right = 0;
        radius_bottom_right = 0;
      }
    );
in {
  glass = {
    mango = ''
      blur_layer = 1
      gap_outer_vertical = 8
      # Frost the current backdrop when floating panels cover an application.
      blur_optimized = 0

      # Mango applies matching layer rules in order. SceneFX masks the
      # wallpaper blur to the painted parts of Noctalia's bar and floating panels.
      layer_rule = layer_name:.*,no_blur:1
      layer_rule = layer_name:^noctalia-bar-top$,no_blur:0
      layer_rule = layer_name:^noctalia-panel$,no_blur:0

      border_radius = 12
      tab_bar_decorate_corner_radius = 8
      group_bar_decorate_corner_radius = 8
      jump_label_decorate_corner_radius = 8
    '';

    noctalia = {
      accessibility.font_scale = 0.92;
      shell = {
        corner_radius_scale = 1.0;
        panel = {
          transparency_mode = "glass";
          floating_offset = 12;
          shadow = false;
          control_center_placement = "floating";
          wallpaper_placement = "floating";
          session_placement = "floating";
          open_near_click_control_center = true;
          open_near_click_wallpaper = true;
          open_near_click_session = true;
        };
      };
      lockscreen_widgets.widget."lockscreen-login-box@DP-4".settings = {
        background_radius = 12.0;
        input_radius = 6.0;
      };
      bar = {
        order = ["top"];
        top = {
          position = "top";
          thickness = 40;
          margin_edge = 4;
          margin_ends = 0;
          padding = 12;
          reserve_space = true;
          widget_spacing = 8;
          background_opacity = 0.0;
          compositor_blur = false;
          concave_edge_corners = false;
          shadow = false;
          capsule = true;
          capsule_fill = "surface";
          capsule_foreground = "on_surface_variant";
          capsule_opacity = 0.05;
          capsule_thickness = 0.85;
          capsule_padding = 8.0;
          start = ["mango-tags"];
          center = ["clock"];
          end = ["volume" "notifications" "session"];
          dead_zone.click_through = true;
        };
      };
      widget = {
        clock.capsule_padding = 14.0;
        mango-tags = {
          type = "alexandersix/mango-layout:tags";
          capsule_foreground = "primary";
          capsule_padding = 13.0;
        };
        volume.show_label = false;
      };
    };
  };

  classic = {
    mango = ''
      blur_layer = 0
      gap_outer_vertical = 12
      blur_optimized = 1
      border_radius = 0
      tab_bar_decorate_corner_radius = 0
      group_bar_decorate_corner_radius = 0
      jump_label_decorate_corner_radius = 0
    '';

    noctalia = {
      shell.corner_radius_scale = 0.0;
      lockscreen_widgets.widget."lockscreen-login-box@DP-4".settings = {
        background_radius = 0.0;
        input_radius = 0.0;
      };
      bar = {
        order = ["left" "right" "top" "bottom"];
        left = frame "left";
        right = frame "right";
        bottom = frame "bottom";
        top = {
          position = "top";
          thickness = 40;
          background_opacity = 1.0;
          radius = 0;
          radius_top_left = 0;
          radius_top_right = 0;
          concave_edge_corners = false;
          margin_ends = 0;
          margin_edge = 0;
          reserve_space = true;
          shadow = false;
          widget_spacing = 6;
          start = ["workspaces" "workspace-layout-gap" "mango-layout"];
          center = ["clock"];
          end = [
            "tray"
            "screen-recorder"
            "top-bar-gap"
            "media"
            "clipboard"
            "network"
            "top-bar-gap"
            "bluetooth"
            "top-bar-gap"
            "volume"
            "brightness"
            "top-bar-gap"
            "battery"
            "control-center"
            "top-bar-gap"
            "notifications"
            "top-bar-gap"
            "session"
          ];
        };
      };
      widget = {
        top-bar-gap = {
          type = "spacer";
          length = 16;
        };
        workspace-layout-gap = {
          type = "spacer";
          length = 4;
        };
        volume.show_label = true;
        workspaces.capsule_radius = 0.0;
      };
    };
  };
}
