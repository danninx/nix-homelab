{ ... }:

{
  programs.ssh.matchBlocks."curry-code" = {
    enable = true;
    hostname = "curry.tail7268ae.ts.net";
    user = "code";
    serverAliveInterval = 30;     # notices a dead link quickly after the laptop sleeps
    serverAliveCountMax = 3;
  };

  programs.zed-editor.userSettings.ssh_connections = [
    {
      host = "curry.tail7268ae.ts.net";
      username = "code";
      nickname = "curry";
    }
  ];
}
