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

	  # Move tab
          "Mod+Up".move-window-up = {};
          "Mod+Down".move-window-down = {};
          "Mod+Left".move-column-left = {};
          "Mod+Right".move-column-right = {};
          "Mod+Shift+Left".move-window-to-monitor-left = {};
          "Mod+Shift+Right".move-window-to-monitor-right = {};

          # Move focus
          "Mod+Alt+Left".focus-column-left = {};
          "Mod+Alt+Right".focus-column-right = {};
          "Mod+Alt+Up".focus-window-up = {};
          "Mod+Alt+Down".focus-window-down = {};
        };
      };
    };
  };
}
