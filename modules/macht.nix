{
  config,
  inputs,
  pkgs,
  ...
}:
{
  sops.secrets.FEMME_URL = { };
  sops.secrets.FEMME_TOKEN = { };
  sops.templates."macht.env".content = ''
    FEMME_URL=${config.sops.placeholder.FEMME_URL}
    FEMME_TOKEN=${config.sops.placeholder.FEMME_TOKEN}
  '';
  systemd.user.services.macht = {
    Unit.Description = "Send MPRIS plays to femme";
    Service = {
      ExecStart = "${inputs.macht.packages.${pkgs.stdenv.hostPlatform.system}.default}/bin/macht";
      EnvironmentFile = config.sops.templates."macht.env".path;
      Restart = "always";
      RestartSec = 5;
    };
    Install.WantedBy = [ "default.target" ];
  };
}
