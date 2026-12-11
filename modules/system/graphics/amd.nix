{ ... }:
{
  den.aspects.system.graphics.amd = {
    nixos =  { ... }: {
      hardware.graphics = {
        enable = true;
        enable32Bit = true;

      };
    };
  };
}
