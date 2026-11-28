_:

# Only desktop settings
{
  # This is set to the same value as the hostname for this configuration in the flake.nix
  networking.hostName = "nix-desktop"; # Define your hostname.

  # 48 GiB leaves room for a hibernation image and ordinary swap use with 32 GiB RAM.
  # The systemd initrd discovers the swapfile location and offset through UEFI.
  swapDevices = [
    {
      device = "/swapfile";
      size = 32 * 1024;
    }
  ];

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "gb";
    options = "grp:win_space_toggle,compose:ralt,ctrl:nocaps";
  };
}
