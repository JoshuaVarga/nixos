{
  den.aspects.hyprland = {
    nixos =
      { pkgs, ... }:
      {
        programs.hyprland = {
          enable = true;
          # Drop the hyprland-uwsm entry so the greeter lists only Niri and Hyprland.
          package = pkgs.hyprland.overrideAttrs (old: {
            passthru = old.passthru // {
              providedSessions = [ "hyprland" ];
            };
          });
        };

        environment.systemPackages = [ pkgs.grimblast ];
      };

    provides.to-users.homeManager =
      { config, ... }:
      {
        xdg.configFile."hypr/hyprland.lua".source =
          config.lib.file.mkOutOfStoreSymlink "/etc/nixos/modules/hyprland.lua";

        systemd.user.targets.hyprland-session.Unit = {
          Description = "Hyprland compositor session";
          Documentation = [ "man:systemd.special(7)" ];
          BindsTo = [ "graphical-session.target" ];
          Wants = [ "graphical-session-pre.target" ];
          After = [ "graphical-session-pre.target" ];
          PropagatesStopTo = [ "graphical-session.target" ];
        };
      };
  };
}
