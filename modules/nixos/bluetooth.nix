{ ... }:
{
  hardware.bluetooth = {
    enable = true;
    # also writes [Policy] AutoEnable=false to /etc/bluetooth/main.conf
    powerOnBoot = false;
  };
}
