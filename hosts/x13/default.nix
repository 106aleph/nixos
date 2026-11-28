{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/files.nix
    ../../modules/nix.nix
    ../../modules/laptop.nix
    ../../modules/chrome.nix
    ../../modules/tailscale.nix
    ../../modules/mic-relay.nix
    ../../modules/editor.nix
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
  networking.networkmanager.enable = true;

  # ロケール・キーボード
  time.timeZone = "Asia/Tokyo";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ja_JP.UTF-8";
    LC_IDENTIFICATION = "ja_JP.UTF-8";
    LC_MEASUREMENT = "ja_JP.UTF-8";
    LC_MONETARY = "ja_JP.UTF-8";
    LC_NAME = "ja_JP.UTF-8";
    LC_NUMERIC = "ja_JP.UTF-8";
    LC_PAPER = "ja_JP.UTF-8";
    LC_TELEPHONE = "ja_JP.UTF-8";
    LC_TIME = "ja_JP.UTF-8";
  };
  services.xserver.xkb = {
    layout = "jp";
    variant = "";
  };
  console.earlySetup = true;

  nixpkgs.config.allowUnfree = true;

  programs.niri.enable = true;

  environment.systemPackages = with pkgs; [
    alacritty
    xwayland-satellite
    git
  ];

  system.stateVersion = "26.05"; # 変更しない
}
