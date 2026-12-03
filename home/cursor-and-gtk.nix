{ pkgs, rice, config, ... }: let
    cursor = {
        size = 24;
        name = "apple-cursor";

        package = pkgs.runCommand "moveUp" {} ''
            mkdir -p $out/share/icons
            ln -s ${pkgs.fetchzip {
                stripRoot = false;
                url = "https://github.com/ful1e5/apple_cursor/releases/download/v2.0.1/macOS.tar.xz";
                hash = "sha256-nS4g+VwM+4q/S1ODb3ySi2SBk7Ha8vF8d9XpP5cEkok=";
            }}/macOS $out/share/icons/apple-cursor
        '';
    };
in {
    home.pointerCursor = cursor // {
        enable = true;
        hyprcursor.enable = true;
        gtk.enable = true; 
        x11.enable = true;
    };

    dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

    gtk = {
        enable = true;

        cursorTheme = cursor;

        gtk4.theme = config.gtk.theme;
        theme = {
            package = (pkgs.catppuccin-gtk.override {
                accents = [ "blue" ];
                size = "compact";
                variant = "mocha";
            });
            name = "catppuccin-mocha-blue-compact";
        };

        font = {
            name = rice.font.code.full.family;
            size = rice.font.code.size;
        };
    };
}
