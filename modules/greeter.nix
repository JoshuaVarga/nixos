{
  den.aspects.greeter.nixos =
    { pkgs, ... }:
    {
      services.displayManager.noctalia-greeter = {
        enable = true;
        cursorTheme = {
          package = pkgs.xcursor-pro;
          name = "XCursor-Pro-Red";
        };
        settings = {
          cursor.size = 24;
          session.default = "Niri";
        };
      };
    };
}
