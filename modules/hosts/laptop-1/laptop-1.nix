{ den, ... }:
{
  den.hosts.x86_64-linux.laptop-1 = {

  };

  den.aspects.laptop-1 = {

    nixos =
      {  ... }:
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
      system.swap
      system.tmp
      system.graphics.amd

      system.desktop.xdg
      system.flatpak
      system.compatibility
      system.python
      system.docker

      # system.desktop.xfce
      # system.desktop.themes.darkcold-xfce
      system.desktop.themes.red-sway
      software.browsers
      software.editors
      software.tools
      software.btop
      software.torrent
      # software.social
      software.image
      software.media
      #    software.gaming
      # software.ai
      software.git
      software.mullvad
      #software.re
      # software.obs
      software.office
      software.file.luciole
      software.crypto
      system.fido2
      # software.vpn
      #     software.cad
      #  system.audio.alc897

    ];

  };
}
