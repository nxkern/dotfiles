{ config, ... }:
{
  sops = {
    defaultSopsFile = ../secrets/secrets.yaml;

    age = {
      keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
      generateKey = false;
    };
    secrets = {
      memos_api = { };
      mac_homelab = { };
      ip_homelab = { };
      server_websocket = { };
      validate_websocket = { };
      GPG_SIGNING_KEY = { };
    };
  };
}
