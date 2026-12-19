{
  config,
  lib,
  pkgs,
  username,
  ...
}:

let
  outputName = "sunshine";
  noctalia = lib.getExe' config.programs.noctalia.package "noctalia";
  umbriel = lib.getExe' config.programs.umbriel.package "umbriel";
  steam = lib.getExe' config.programs.steam.package "steam";
  timeout = lib.getExe' pkgs.coreutils "timeout";

  # Set noctalia's do not disturb
  setDnd = pkgs.writeShellScript "sunshine-set-dnd" ''
    ${timeout} --kill-after=1s 2s ${noctalia} msg notification-dnd-set "$1" || true
  '';
  createOutput = pkgs.writeShellScript "sunshine-create-output" ''
    ${umbriel} output-destroy ${outputName} >/dev/null 2>&1 || true
    exec ${umbriel} output-create ${outputName} 2560x1440@120 >/dev/null
  '';
in
{
  services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true;

    settings = {
      back_button_timeout = 500;
      capture = "wlr";
      output_name = outputName;
    };

    applications = {
      env.PATH = "$(PATH):$(HOME)/.local/bin";
      apps = [
        {
          name = "Steam Big Picture - 2K (1440p) 120 FPS";
          image-path = "steam.png";
          detached = [ "${steam} steam://open/bigpicture" ];
          prep-cmd = [
            {
              do = "${setDnd} on";
              undo = "${setDnd} off";
            }
            {
              do = "${createOutput}";
              undo = "${umbriel} output-destroy ${outputName}";
            }
            {
              do = "";
              undo = "${timeout} --kill-after=1s 3s ${steam} steam://close/bigpicture";
            }
          ];
        }
      ];
    };
  };

  home-manager.users.${username}.home.file = {
    ".config/sunshine/umbriel.toml".text = ''
      [general]
      xwayland_primary_output = "${outputName}"
    '';

    ".config/noctalia/sunshine.toml".text = ''
      [bar.default.monitor.${outputName}]
      enabled = false

      [wallpaper.monitor.${outputName}]
      enabled = false
    '';
  };

  users.users.${username}.extraGroups = [
    "uinput"
  ];
}
