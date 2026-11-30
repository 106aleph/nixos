{
  programs.git = {
    enable = true;
    settings = {
      user.name = "aleph";
      user.email = "138615289+106aleph@users.noreply.github.com";
      user.signingkey = "/home/aleph/.ssh/id_ed25519.pub";
      gpg.format = "ssh";
      gpg.ssh.allowedSignersFile = "/home/aleph/.ssh/allowed_signers";
      commit.gpgsign = true;
      tag.gpgsign = true;
      init.defaultBranch = "main";
    };
  };
}
