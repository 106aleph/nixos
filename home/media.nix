{ pkgs, ... }:

{
  programs.mpv = {
    enable = true;
    scripts = with pkgs.mpvScripts; [ mpris ];
    config = {
      hwdec = "auto-safe";
      save-position-on-quit = true;
      alang = "ja,jpn,en,eng";
      slang = "ja,jpn,en,eng";
    };
  };

  # 音楽: Rhythmbox（ライブラリは SMB 共有 /mnt/music、modules/smb.nix）
  home.packages = [ pkgs.rhythmbox ];

  dconf.settings."org/gnome/rhythmbox/rhythmdb" = {
    locations = [ "file:///mnt/music" ];
    monitor-library = true;
  };
}
