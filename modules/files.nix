{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    nautilus
    glycin-thumbnailer # HEIC / AVIF / JXL などのサムネイル
  ];

  services.gvfs.enable = true; # ゴミ箱・USB・スマホ(MTP)
  services.udisks2.enable = true; # リムーバブルメディアのマウント
}
