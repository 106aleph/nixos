{
  programs.mic-relay.enable = true;

  # Tailscale 経由でのみ受ける（公衆 Wi-Fi では閉じる）
  networking.firewall.interfaces.tailscale0.allowedUDPPorts = [
    48100
    48101
  ];
}
