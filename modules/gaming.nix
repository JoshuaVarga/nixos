{ den, inputs, ... }:
{
  den.aspects.gaming = {
    includes = [
      den.aspects.steam
    ];

    nixos =
      { pkgs, ... }:
      {
        environment.systemPackages = [
          inputs.grimoire.packages.${pkgs.stdenv.hostPlatform.system}.default
          (pkgs.writeShellScriptBin "bolt-launcher" ''
            export _JAVA_AWT_WM_NONREPARENTING=1
            exec ${pkgs.bolt-launcher}/bin/bolt-launcher "$@"
          '')
          (pkgs.makeDesktopItem {
            name = "bolt-launcher";
            desktopName = "Bolt Launcher";
            exec = "bolt-launcher";
            categories = [ "Game" ];
          })
        ];
      };
  };
}
