{ self, inputs, ... }: {

  flake.nixosModules.myMachineConfiguration = { pkgs, lib, ... }: {
    # import any other modules from here
    imports = [
      self.nixosModules.myMachineHardware
      self.nixosModules.niri
    ];

    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    nixpkgs.config.allowUnfree = true;
    
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
    networking.hostName = "nixos"; 
    networking.networkmanager.enable = true;
    time.timeZone = "America/Matamoros";
    i18n.defaultLocale = "en_US.UTF-8";

    # You can disable this if you're only using the Wayland session.
    services.xserver.enable = true;

	services.greetd = {
	  enable = true;
	  settings = {
	    default_session = {
	      command = "niri-session";
	      user = "keiran";
	    };
	  };
	};
	systemd.user.services.niri.enableDefaultPath = false;
    # Configure keymap in X11
    services.xserver.xkb = {
      layout = "us";
      variant = "";
    };

    # Enable CUPS to print documents.
    services.printing.enable = true;

    # Enable sound with pipewire.
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };


    users.users."keiran" = {
      isNormalUser = true;
      description = "Keiran";
      extraGroups = [ "networkmanager" "wheel" ];
      packages = with pkgs; [
#	kdePackages.kate
      ];
    };

    security.sudo.wheelNeedsPassword = false;

    programs.firefox.enable = true;
    programs.steam.enable = true;
    environment.systemPackages = with pkgs; [
      vim
      wget
      git
      discord
      neovim
      vscode
      spotify
    ];
    
    system.stateVersion = "26.05";
  };

}
