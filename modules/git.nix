{ ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user.name = "Nxus";
      user.email = "nxusdev@protonmail.com";
      gpg = {
        format = "ssh";
      };
      commit = {
        gpgsign = true;
      };
      "gpg \"ssh\"" = {
        program = "ssh-keygen";
      };
      user = {
        signingkey = "~/.ssh/id_ed25519.pub";
      };

    };
  };

}
