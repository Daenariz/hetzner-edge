{
  outputs,
  ...
}:

{
  imports = [
    ./coturn.nix
    ./headscale.nix
    ./nginx.nix
    ./openssh.nix
    ./futro-proxy.nix
    ./stream-proxy.nix

    outputs.nixosModules.tailscale
  ];
}
