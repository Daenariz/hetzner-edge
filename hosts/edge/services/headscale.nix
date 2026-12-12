{
  inputs,
  ...
}:

{
  imports = [
    inputs.synix.nixosModules.headscale
  ];

  services.headscale = {
    enable = true;
    openFirewall = true;
    settings.derp.server.stun_listen_addr = "0.0.0.0:3479";
    reverseProxy = {
      enable = true;
      subdomain = "head";
    };
  };

  # Override default synix ACL with our own policy
  # environment.etc."headscale/acl.hujson".source = lib.mkForce ./acl.hujson;
}
