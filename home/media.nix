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
}
