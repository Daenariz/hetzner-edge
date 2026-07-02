{
  normalUsers.susagi = {
    extraGroups = [
      "wheel"
    ];
    sshKeyFiles = [ ./pubkeys/key.pub ];
  };
}
