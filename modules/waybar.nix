{
  flake.modules.homeManager.waybar = { pkgs, ... }: {
    programs.waybar = {
      enable = true;
      systemd.enable = true;
    };

    systemd.user.services.waybar = {
      Unit.After = [
        "pipewire.service"
        "pipewire-pulse.service"
        "wireplumber.service"
      ];
      Unit.Wants = [ "pipewire.service" "wireplumber.service" ];
      Service = {
        ExecStartPre = "${pkgs.bash}/bin/bash -c 'until ${pkgs.wireplumber}/bin/wpctl status >/dev/null 2>&1; do sleep 0.5; done'";
        Restart = "on-failure";
        RestartSec = 2;
      };
    };
  };
}
