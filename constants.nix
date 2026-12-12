########################## TO BE EDITED ##############################

rec {
  domain = "negitorodon.de";

  hosts = {
    edge = {
      ip = "100.64.0.1";
    };
    futro = {
      ip = "100.64.0.3";
    };
  };

  services = {
    forgejo = {
      subdomain = "git";
      fqdn = "git." + domain;
      sshPort = 30715;
    };
    open-webui = {
      subdomain = "ai";
      fqdn = "ai." + domain;
      port = 8083;
    };
    headscale = {
      subdomain = "head";
      fqdn = "head." + domain;
    };
    matrix-synapse = {
      fqdn = domain;
      port = 8008;
    };
    nextcloud = {
      subdomain = "cloud";
      fqdn = "cloud." + domain;
    };
    radicale = {
      subdomain = "dav";
      fqdn = "dav." + domain;
    };
    vaultwarden = {
      subdomain = "vault";
      fqdn = "vault." + domain;
      port = 8222;
    };
    donetick = {
      subdomain = "tick";
      fqdn = "tick." + domain;
    };
  };

  mail = {
    smtp = 25;
    submission-tls = 465;
    submission = 587;
    imap = 993;
  };
}
