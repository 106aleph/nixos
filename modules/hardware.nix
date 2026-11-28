{
  # 新しいWi-Fiチップなどが動かない場合（引数に pkgs を追加して使う）
  # boot.kernelPackages = pkgs.linuxPackages_latest;

  hardware.enableRedistributableFirmware = true;
  hardware.graphics.enable = true;
  services.fwupd.enable = true; # ThinkPad の BIOS/ファームウェア更新
  services.fstrim.enable = true;
  zramSwap.enable = true;

  # 音声
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # 電源管理
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
}
