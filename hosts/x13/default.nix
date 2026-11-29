{
  imports = [
    ./hardware-configuration.nix
    ../../modules/base.nix
    ../../modules/nix.nix
    ../../modules/hardware.nix
    ../../modules/desktop.nix
    ../../modules/input.nix
    ../../modules/files.nix
    ../../modules/smb.nix
    ../../modules/chrome.nix
    ../../modules/editor.nix
    ../../modules/tailscale.nix
    ../../modules/mic-relay.nix
  ];

  # ブート
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # LUKS（root の device は hardware-configuration.nix 側）。TRIM を通す
  boot.initrd.luks.devices."luks-91eba279-c338-4876-9c8d-b5bced8c8f41".device =
    "/dev/disk/by-uuid/91eba279-c338-4876-9c8d-b5bced8c8f41";
  boot.initrd.luks.devices."luks-91eba279-c338-4876-9c8d-b5bced8c8f41".allowDiscards = true;
  boot.initrd.luks.devices."luks-4c3c3854-5129-48c6-8be6-a2d26f84eb58".allowDiscards = true;

  networking.hostName = "x13";

  system.stateVersion = "26.05"; # 変更しない
}
