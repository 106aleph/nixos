{ pkgs, ... }:

{
  # niri の cursor {}（home/niri/config.kdl）と同じ名前・サイズにする
  home.pointerCursor = {
    enable = true;
    name = "Adwaita";
    package = pkgs.adwaita-icon-theme;
    size = 24;
    gtk.enable = true;
  };

  # pointerCursor.gtk の反映に必要（テーマは modules/desktop.nix の dconf で設定）
  gtk.enable = true;
}
