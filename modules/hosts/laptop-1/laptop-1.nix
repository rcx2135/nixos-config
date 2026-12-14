{ den, ... }:
{
  den.hosts.x86_64-linux.laptop-1 = {

  };

  den.aspects.laptop-1 = {

    nixos =
      { ... }:
      {
        imports = [ ./_hardware.nix ];
        programs.sway.extraSessionCommands = ''
          export WLR_RENDERER=vulkan
        '';
        networking.hostName = "laptop-1";
        networking.networkmanager.enable = true;
        boot.loader.grub.enable = false;
        boot.loader.systemd-boot.enable = true;
        boot.loader.efi.canTouchEfiVariables = true;
        services.hardware.openrgb.enable = true;
        boot.kernelModules = [ "ntsync" ];
        systemd.sleep.settings.Sleep = {
          HibernateDelaySec = "15m";
        };

        zramSwap = {
          enable = true;
          memoryMax = 14 * 1024 * 1024 * 1024;
        };

        services.auto-cpufreq.enable = true;
        services.auto-cpufreq.settings = {
          battery = {
            governor = "powersave";
            turbo = "never";
          };
          charger = {
            governor = "performance";
            turbo = "auto";
          };
        };

      };

    includes = with den.aspects; [
      den.default
      system.kernel
      system.tmp
      system.graphics.amd

      system.desktop.xdg
      system.flatpak
      system.compatibility
      system.python
      system.docker

      system.desktop.themes.red-sway
      software.browsers
      software.editors
      software.tools
      software.btop
      software.torrent
      software.social
      software.image
      software.media

      software.ai
      software.git
      software.mullvad

      software.office
      software.file.luciole
      software.crypto
      system.fido2
      services.syncthing
      software.cad

    ];

  };
}
