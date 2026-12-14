{ den, ... }:
{
  den.hosts.x86_64-linux.desktop-1 = {

  };

  den.aspects.desktop-1 = {

    homeManager.wayland.windowManager.sway.config.output = {
      "ASUSTek COMPUTER INC XG27AQWMG W6LMTF080773" = {
        mode = "2560x1440@279.961Hz";
        pos = "1920 0";
        hdr = "on";
      };
      "Microstep MSI MAG241C 0x000000F9" = {
        mode = "1920x1080@143.855Hz";
        pos = "0 230";
      };
    };

    homeManager.wayland.windowManager.sway.config.workspaceOutputAssign = [
      {
        workspace = "1";
        output = "ASUSTek COMPUTER INC XG27AQWMG W6LMTF080773";
      }
      {
        workspace = "10";
        output = "Microstep MSI MAG241C 0x000000F9";
      }
    ];

    nixos =
      { pkgs, ... }:
      {
        imports = [ ./_hardware.nix ];
        programs.sway.extraSessionCommands = ''
          export WLR_RENDERER=vulkan
          export WLR_DRM_DEVICES=$(readlink -f /dev/dri/by-path/pci-0000:01:00.0-card)
        '';
        boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-zen4;
        networking.hostName = "desktop-1";
        # nixpkgs.config.allowUnfree = true;
        boot.loader.grub.enable = false;
        boot.loader.systemd-boot.enable = true;
        boot.loader.efi.canTouchEfiVariables = true;
        services.hardware.openrgb.enable = true;
        boot.kernelModules = [ "ntsync" ];

        boot.kernel.sysctl = {
          "fs.file-max" = 524288;
        };

        zramSwap = {
          enable = true;
          memoryMax = 32 * 1024 * 1024 * 1024;
        };

      };

    includes = with den.aspects; [
      den.default
      system.kernel
      nixos

      Repository
      navigation

      Code
      Issues
      Pull
      requests
      Actions
      Projects
      Wiki
      Security
      and
      quality
      Insights
      Settings

      system.swap
      system.tmp
      system.graphics.nvidia

      system.desktop.xdg
      system.flatpak
      system.compatibility
      system.python
      Insights
      Settings

      system.swap
      system.tmp
      system.graphics.nvidia

      system.desktop.xdg
      system.flatpak
      system.compatibility
      system.python
      system.docker
      system.libvirt
      # system.desktop.xfce
      # system.desktop.themes.darkcold-xfce
      system.desktop.themes.red-sway
      software.browsers
      software.editors
      software.tools
      software.btop
      software.torrent
      software.social
      software.image
      software.media
      software.gaming
      software.ai
      software.git
      software.mullvad
      software.re
      system.docker
      system.libvirt
      # system.desktop.xfce
      # system.desktop.themes.darkcold-xfce
      system.desktop.themes.red-sway
      software.browsers
      software.editors
      software.tools
      software.btop
      software.torrent
      software.social
      software.image
      software.media
      software.gaming
      software.ai
      software.git
      software.mullvad
      software.re
      software.obs
      software.office
      software.file.luciole
      software.crypto
      system.fido2
      # software.vpn
      software.cad
      services.syncthing
      #  system.audio.alc897

    ];
  };
}
