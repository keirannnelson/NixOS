{ self, inputs, ... }: {
  flake.nixosModules.niri = { pkgs, lib, ... }: {
    programs.niri = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.myNiri;
    };
  };

  perSystem = { pkgs, lib, self', ... }: {
    packages.myNiri = inputs.wrapper-modules.wrappers.niri.wrap {
      inherit pkgs;
      settings = {
        spawn-at-startup = [
	  (lib.getExe self'.packages.myNoctalia)
        ];

        xwayland-satellite.path = lib.getExe pkgs.xwayland-satellite;

        input.keyboard.xkb.layout = "us,ua";

        layout = {
	  gaps = 8;
	  focus-ring = {
	    width = 2;
	    urgent-color = "#ff0055";
            active-color = "#38B7FF";
	  };
	  border.off = {};
	  always-center-single-column = true; 
	};
        
	window-rule = {
	  geometry-corner-radius = 5;
	  clip-to-geometry = true;
	  draw-border-with-background = false;
	};
	
        

	# Fix monitor arrangement
	outputs = {
	  "DP-1"= {
	    position = _: {
	      props = { x = 0; y = 0; };
	    };
	  };
	  "DP-2"= {
	    position = _: {
	      props = { x = 1920; y = 0; };
	    };
	  };
	};

        binds = {
          # Launch Commands
          "Mod+T".spawn-sh = lib.getExe pkgs.kitty;
          "Mod+C".close-window = {};
          "Mod+L".spawn-sh = "${lib.getExe self'.packages.myNoctalia} ipc call launcher toggle";
          
          # Window Commands
	  # Resizing
          "Mod+Shift+f".fullscreen-window = {};
          "Mod+f".maximize-column = {};
          "Mod+Ctrl+F1".set-window-height = "100%";
          "Mod+Ctrl+F2".set-window-height = "50%";
          "Mod+Ctrl+F3".set-window-height = "33%";
          "Mod+Ctrl+F4".set-window-height = "25%";
          "Mod+Ctrl+F10".set-window-height = "0%";

          "Mod+F1".set-column-width = "100%";
          "Mod+F2".set-column-width = "50%";
          "Mod+F3".set-column-width = "33%";
          "Mod+F4".set-column-width = "25%";
          "Mod+F10".set-column-width = "0%";

	  # Move tab
          "Mod+Up".move-window-up = {};
          "Mod+Down".move-window-down = {};
          "Mod+Left".move-column-left = {};
          "Mod+Right".move-column-right = {};
          "Mod+Shift+Left".move-window-to-monitor-left = {};
          "Mod+Shift+Right".move-window-to-monitor-right = {};

          "Mod+Ctrl+Shift+Left".consume-or-expel-window-left = {};
          "Mod+Ctrl+Shift+Right".consume-or-expel-window-right = {};


          # Move focus
	  "Mod+Alt+Up".focus-window-up = {};
          "Mod+Alt+Down".focus-window-down = {};
          "Mod+Alt+Left".focus-column-left = {};
          "Mod+Alt+Right".focus-column-right = {};
	  
	  "Mod+1".focus-workspace = 1;
	  "Mod+2".focus-workspace = 2;
	  "Mod+3".focus-workspace = 3;
	  "Mod+4".focus-workspace = 4;
	  "Mod+5".focus-workspace = 5;
	  "Mod+6".focus-workspace = 6;
	  "Mod+7".focus-workspace = 7;
	  "Mod+8".focus-workspace = 8;
	  "Mod+9".focus-workspace = 9;
        };
      };
    };
  };
}
