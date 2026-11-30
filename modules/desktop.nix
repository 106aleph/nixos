{ pkgs, ... }:

{
  programs.niri.enable = true;

  environment.systemPackages = with pkgs; [
    alacritty
    xwayland-satellite
    wl-clipboard
    brightnessctl # 輝度キー
    playerctl
    pavucontrol # 音量ミキサー
    bluetui # Bluetooth TUI
    adw-gtk3 # GTK3 を libadwaita 風に
  ];

  # ダークモード
  programs.dconf = {
    enable = true;
    profiles.user.databases = [
      {
        settings."org/gnome/desktop/interface" = {
          color-scheme = "prefer-dark";
          gtk-theme = "adw-gtk3-dark";
        };
      }
    ];
  };

  qt = {
    enable = true;
    platformTheme = "gnome";
    style = "adwaita-dark";
  };
}
