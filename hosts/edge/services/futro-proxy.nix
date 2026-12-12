# All public HTTP traffic enters via edge and is proxied over the Tailnet
# to futro's internal nginx (port 80, no TLS).
# TLS is terminated on edge only.
{ lib, constants, ... }:

let
  c = constants;
  futroIP = c.hosts.futro.ip;
  s = c.services;

  mkProxy = subdomain: extraConfig: proxyWebsockets: {
    # mkProxy =
    #   {
    #     subdomain ? "",
    #     extraConfig ? "",
    #     proxyWebsockets ? false,
    #   }:
    # {
    "${subdomain}.${c.domain}" = {
      enableACME = true;
      forceSSL = true;
      locations."/" = {
        proxyPass = "http://${futroIP}";
        inherit extraConfig;
        inherit proxyWebsockets;
      };
    };
  };
in
{
  services.nginx.virtualHosts = lib.mkMerge [
    (mkProxy s.forgejo.subdomain "client_max_body_size 0;" false)
    # (mkProxy s.gitlab-pages.subdomain "")
    (mkProxy s.nextcloud.subdomain "client_max_body_size 1G;" false)
    (mkProxy s.vaultwarden.subdomain "" false)
    (mkProxy s.radicale.subdomain "" false)
    (mkProxy s.donetick.subdomain ''
      proxy_buffering off;
      proxy_set_header X-Accel-Buffering no;
    '' true)
    (mkProxy "riichi" "" true)
    # (mkProxy "office" "" true)
    # (mkProxy "ai" "" true)

    {
      "riichi.kokushi-musou.de" = {
        enableACME = true;
        forceSSL = true;
        locations."/" = {
          proxyPass = "http://${futroIP}";
          proxyWebsockets = true;
        };
      };
    }
    {
      "ai.${c.domain}" = {
        enableACME = true;
        forceSSL = true;
        locations."/" = {
          proxyPass = "http://${futroIP}:8083";
          proxyWebsockets = true;
          extraConfig = ''
            proxy_set_header X-Accel-Buffering no;
            proxy_buffering off;
          '';
        };
      };
    }
    # Matrix Synapse + Maubot (on root domain)
    {
      "${c.domain}" = {
        enableACME = true;
        forceSSL = true;
        locations = {
          "/_matrix".proxyPass = "http://${futroIP}";
          "/_synapse".proxyPass = "http://${futroIP}";
          "^~ /_matrix/maubot/" = {
            proxyPass = "http://${futroIP}";
            proxyWebsockets = true;
          };
          "= /.well-known/matrix/server".extraConfig = ''
            default_type application/json;
            return 200 '{"m.server":"${c.domain}:443"}';
          '';
          "= /.well-known/matrix/client".extraConfig = ''
            default_type application/json;
            add_header Access-Control-Allow-Origin "*";
            return 200 '{"m.homeserver":{"base_url":"https://${c.domain}"}}';
          '';
        };
      };
    }
  ];
}
