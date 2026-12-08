{ inputs, ... }:
{
  flake.modules.homeManager.waybar =
    { pkgs, ... }:
    let
      waybar-weather = pkgs.writeShellScriptBin "waybar-weather" ''
        exec ${pkgs.python3}/bin/python3 ${inputs.waybar-weather}/weather.py "$@"
      '';
    in
    {
      programs.waybar = {
        enable = true;
        systemd.enable = true;
      };

      home.packages = [
        waybar-weather
        pkgs.font-awesome_6
        pkgs.fantasque-sans-mono
        pkgs.nerd-fonts.jetbrains-mono
      ];
      fonts.fontconfig.enable = true;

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
