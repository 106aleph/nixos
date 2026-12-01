{ lib, pkgs, ... }:

let
  # ネットワーク機器のコンソールで使われるボーレート
  # 9600: Cisco / NEC IX / YAMAHA / HPE Comware / Juniper / Arista など大半
  # 19200, 38400, 57600: 一部の機種・変更後の設定
  # 115200: ホワイトボックス（ONIE / SONiC、D2024）/ MikroTik / Ubiquiti など
  baudrates = [
    9600
    19200
    38400
    57600
    115200
  ];
in
{
  home.packages = [ pkgs.tio ];

  # tio <ボーレート> で接続（終了は Ctrl+t q）
  xdg.configFile."tio/config".text = ''
    [default]
    device = /dev/ttyUSB0
    databits = 8
    parity = none
    stopbits = 1
    flow = none
  ''
  + lib.concatMapStrings (b: ''

    [${toString b}]
    baudrate = ${toString b}
  '') baudrates;
}
