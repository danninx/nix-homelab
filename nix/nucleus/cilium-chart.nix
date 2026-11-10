{
  repo = "https://helm.cilium.io/";
  name = "cilium";
  version = "1.20.4";

  values = {
    ipam.mode = "kubernetes";
    kubeProxyReplacement = true;

    securityContext = {
      capabilities = {
        ciliumAgent = [
          "CHOWN"
          "KILL"
          "NET_ADMIN"
          "NET_RAW"
          "IPC_LOCK"
          "SYS_ADMIN"
          "SYS_RESOURCE"
          "DAC_OVERRIDE"
          "FOWNER"
          "SETGID"
          "SETUID"
        ];  

        cleanCiliumState = [
          "NET_ADMIN"
          "SYS_ADMIN"
          "SYS_RESOURCE"
        ];
      };
    };

    cgroup.autoMount.enabled = true;
    cgroup.hostRoot = "/sys/fs/cgroup";

  };
}
