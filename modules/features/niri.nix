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
        spawn-sh-at-startup = [
          "${lib.getExe self'.packages.myNoctalia} ipc call lockScreen lock"
        ];

        xwayland-satellite.path = lib.getExe pkgs.xwayland-satellite;

        input.keyboard.xkb.layout = "us,ua";

        layout.gaps = 5;

        binds = {
          # Start Commands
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

          # Move focus
	  "Mod+Alt+Up".focus-window-up = {};
          "Mod+Alt+Down".focus-window-down = {};
          "Mod+Alt+Left".focus-column-left = {};
          "Mod+Alt+Right".focus-column-right = {};

	
        };
      };
    };
  };
}
