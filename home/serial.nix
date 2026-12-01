{ pkgs, ... }:

{
  home.packages = [ pkgs.tio ];

  # tio <ボーレート> で接続（終了は Ctrl+t q）
  # IX3315: 9600 / D2024: 115200
  xdg.configFile."tio/config".text = ''
    [default]
    device = /dev/ttyUSB0
    databits = 8
    parity = none
    stopbits = 1
    flow = none

    [9600]
    baudrate = 9600

    [115200]
    baudrate = 115200
  '';
}
