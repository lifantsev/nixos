{ config, lib, ... }: let
    chromium = "chromium --js-flags=--no-decommit-pooled-pages";
in {
    spotify = {
        app_id = "chrome-open.spotify.com__-Default";
        cmd = ''${chromium} --app="https://open.spotify.com"'';
        lazy = true;
    };

    calendar = {
        app_id = "chrome-calendar.google.com__-Default";
        cmd = ''${chromium} --app="https://calendar.google.com"'';
        lazy = true;
    };

    obsidian = {
        app_id = "md.obsidian.Obsidian";
        cmd = ''obsidian'';
        lazy = true;
    };

        blueferry = {
            app_id = "io.weirdware.BlueFerry.Gtk";
            cmd = ''blueferry-gtk'';
            lazy = true;
        };
    } //
([ # terminal dropdowns
    { name = "term"; cmd = ""; }
    { name = "nixbuild"; cmd = "nixbuild loop"; }
    { name = "obsidian-nvim"; cmd = "nvim -c 'cd ~/obsidian/main'"; }
    { name = "qalc"; }
    { name = "net"; }
    { name = "blue"; }
    # { name = "spotify"; cmd = "spotify_player"; lazy = true; }
] 
    |> map (let
        mk = attrs: let
            name = attrs.name;
            cmd = attrs.cmd or name;
            lazy = attrs.lazy or false;
        in {
            ${attrs.name} = let term = config.home.sessionVariables.TERMINAL; in {
                app_id = "dropdown-${name}";
                cmd = "${term} --class dropdown-${name} ${cmd}";
                inherit lazy;
            };
        };
    in mk) |> lib.mergeAttrsList
)
