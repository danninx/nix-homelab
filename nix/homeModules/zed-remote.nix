{ ... }:

{
  programs.ssh.enable = true;
  programs.ssh.matchBlocks."curry-code" = {
    hostname = "curry.tail7268ae.ts.net";
    user = "code";
    port = 2222;
    serverAliveInterval = 30;     # notices a dead link quickly after the laptop sleeps
    serverAliveCountMax = 3;
    remoteForwards = [{
      bind.address = "/run/user/1000/gnupg/S.gpg-agent";
      host.address = "/run/user/1000/gnupg/S.gpg-agent.extra";
    }];
  };

  programs.zed-editor.userSettings.ssh_connections = [
    {
      host = "curry.tail7268ae.ts.net";
      username = "code";
      nickname = "curry";
    }
  ];
}
