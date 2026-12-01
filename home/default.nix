{
  imports = [
    ./git.nix
    ./niri.nix
    ./noctalia.nix
    ./apps.nix
    ./media.nix
    ./mime.nix
    ./cursor.nix
    ./serial.nix
  ];

  home.username = "aleph";
  home.homeDirectory = "/home/aleph";
  home.stateVersion = "26.05";

  programs.bash.enable = true;
}
