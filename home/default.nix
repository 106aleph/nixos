{ config, ... }:

{
  imports = [
    ./noctalia.nix
    ./apps.nix
    ./shell.nix
    ./media.nix
    ./mime.nix
  ];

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

  # niri: ~/nixos/home/niri/config.kdl を直接リンク（編集すると rebuild なしで即反映）
  xdg.configFile."niri/config.kdl".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos/home/niri/config.kdl";
  programs.bash.enable = true;

}
