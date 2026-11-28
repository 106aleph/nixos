{ inputs, ... }:

{
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia.enable = true;
  # settings はまず GUI で調整する。ここに書くと設定ファイルが読み取り専用になる
}
