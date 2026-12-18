{ pkgs, username, ... }:
{
  users.users.${username} = {
    initialPassword = "defaultPass";
    isNormalUser = true;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILgO9M53gSwDCnfPMUNctkcLmqwVtvnzskbjyGVspNp5 zspher@ls-2000"
    ];

    extraGroups = [
      "gamemode"
      "i2c"
      "kvm"
      "libvirtd"
      "networkmanager"
      "syncthing"
      "uinput"
      "wheel"
    ];
  };
}
