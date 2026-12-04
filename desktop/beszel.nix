_:

{
  services.beszel.agent = {
    enable = true;
    smartmon.enable = true;
    environmentFile = "/etc/beszel-agent.env";

    environment = {
      HUB_URL = "http://192.168.0.91:8090";
      DISABLE_SSH = "true";
    };
  };
}
