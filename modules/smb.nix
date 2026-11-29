let
  server = "truenas-scale.tailaf3f0.ts.net"; # Tailscale MagicDNS
  share = "share/DAP";
in
{
  # SMB の音楽共有。アクセス時に自動マウントし、5 分使わなければ外す（外出先・オフラインでも起動を妨げない）
  # 認証情報はリポジトリ外: /root/.smb/music（username= / password=、root 600）
  fileSystems."/mnt/music" = {
    device = "//${server}/${share}";
    fsType = "cifs";
    options = [
      "credentials=/root/.smb/music"
      "uid=aleph"
      "gid=users"
      "ro"
      "iocharset=utf8" # 日本語ファイル名
      "noauto"
      "nofail"
      "x-systemd.automount"
      "x-systemd.idle-timeout=300"
      "x-systemd.mount-timeout=10s"
    ];
  };
}
