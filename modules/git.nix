{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.git = {
    enable = true;
    settings = {
      user.name = "Nxus";
      user.email = "kevinmarcano0921@gmail.com";
    };
    signing = {
      format = "openpgp";
      signByDefault = true;
    };
  };

  home.activation.writeGitSigningKey = lib.hm.dag.entryAfter [ "sops-nix" ] ''
    key="$(cat "${config.sops.secrets.GPG_SIGNING_KEY.path}")"
    if [ -n "$key" ]; then 
        run ${pkgs.git}/bin/git config --file "${config.home.homeDirectory}/.gitconfig" user.signingKey "$key"
    fi
  '';
}
