{ config, pkgs, ... }:

{
  # 新しいWi-Fiチップなどが動かない場合はコメントを外す
  # boot.kernelPackages = pkgs.linuxPackages_latest;

  hardware.enableRedistributableFirmware = true;
  hardware.graphics.enable = true;
  services.fwupd.enable = true;      # ThinkPad の BIOS/ファームウェア更新
  services.fstrim.enable = true;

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

  # 日本語入力
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.waylandFrontend = true;
    fcitx5.addons = with pkgs; [ fcitx5-mozc fcitx5-gtk ];
  };

  # フォント
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
  ];
  fonts.fontconfig.defaultFonts = {
    sansSerif = [ "Noto Sans CJK JP" "Noto Sans" ];
    serif     = [ "Noto Serif CJK JP" "Noto Serif" ];
    monospace = [ "Noto Sans Mono CJK JP" ];
    emoji     = [ "Noto Color Emoji" ];
  };

  # niri 周り
  security.pam.services.swaylock = {};
  environment.systemPackages = with pkgs; [
    waybar          # ステータスバー
    mako            # 通知
    swaylock        # 画面ロック
    swayidle        # 自動ロック・サスペンド
    wl-clipboard
    brightnessctl   # 輝度キー
    playerctl
    pavucontrol     # 音量ミキサー
    bluetui         # Bluetooth TUI
  ];

  users.users."aleph" = {
    isNormalUser = true;
    description = "aleph";
    extraGroups = [ "networkmanager" "wheel" "video" ];
  };
  # ダークモード
  programs.dconf = {
    enable = true;
    profiles.user.databases = [{
      settings."org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
        gtk-theme = "Adwaita-dark";
      };
    }];
  };

  qt = {
    enable = true;
    platformTheme = "gnome";
    style = "adwaita-dark";
  };
}
