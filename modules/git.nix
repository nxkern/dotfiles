{ ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user.name = "Nxus";
      user.email = "nxusdev@protonmail.com";
    };
    extraConfig = {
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
        signingkey = "~/.ssh/git_signing.pub";
      };
    };
  };

}
