{ config, ... }:

{
  services.tailscale = {
    enable = true;
    openFirewall = true;          # 直接接続（P2P）用の UDP 41641 を開ける
    useRoutingFeatures = "client"; # サブネットルート / exit node を使う側
  };

  # MagicDNS を NetworkManager と共存させる
  services.resolved.enable = true;
}
