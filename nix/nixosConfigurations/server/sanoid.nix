{ ... }:

{
  services.sanoid = {
    enable = true;

    templates.apps = {
      hourly = 24;
      daily = 30;
      monthly = 6;
      autosnap = true;
      autoprune = true;
    };

    datasets."tank/apps" = {
      useTemplate = ["apps"];
      recursive = "zfs";
    };
  };
}
