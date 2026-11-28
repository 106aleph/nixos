{ config, pkgs, ... }:

{
  imports = [ ./noctalia.nix ];

  home.username = "aleph";
  home.homeDirectory = "/home/aleph";
  home.stateVersion = "26.05";

  # git
  programs.git = {
    enable = true;
    settings = {
      user.name = "aleph";
      user.email = "138615289+106aleph@users.noreply.github.com";
      init.defaultBranch = "main";
    };
  };

  # fuzzel
  programs.fuzzel = {
    enable = true;
    settings.main = {
      dpi-aware = "no";
      font = "Noto Sans CJK JP:size=11";
      lines = 12;
      width = 40;
    };
  };

  # niri: ~/nixos/niri/config.kdl を直接リンク（編集すると rebuild なしで即反映）
  xdg.configFile."niri/config.kdl".source =
    config.lib.file.mkOutOfStoreSymlink "/home/aleph/nixos/home/niri/config.kdl";
  programs.bash.enable = true;

  programs.yazi = {
    enable = true;
    enableBashIntegration = true;
  };
}
