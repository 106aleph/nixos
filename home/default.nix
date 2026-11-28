{ config, pkgs, ... }:

{
  imports = [ ./noctalia.nix ./apps.nix ./shell.nix ];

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

  # niri: ~/nixos/niri/config.kdl を直接リンク（編集すると rebuild なしで即反映）
  xdg.configFile."niri/config.kdl".source =
    config.lib.file.mkOutOfStoreSymlink "/home/aleph/nixos/home/niri/config.kdl";
  programs.bash.enable = true;

}
