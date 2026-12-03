{ func = { config, pkgs, ... }: { spawn, sh, ... }: {
    default = let
        term = config.home.sessionVariables.TERMINAL;
        browser = config.home.sessionVariables.BROWSER;

        kitty-spawn = let
            niri = "${pkgs.niri}/bin/niri";
            jq = "${pkgs.jq}/bin/jq";
            wtype = "${pkgs.wtype}/bin/wtype";
        in pkgs.writeShellScriptBin "kitty-spawn" /*sh*/ ''
            if [ "$(${niri} msg -j focused-window | ${jq} -r .app_id)" == "kitty" ]; then
                ${wtype} -M ctrl -M alt -M shift -k t -m shift -m alt -m ctrl
            else
                ${niri} msg action spawn -- kitty
            fi
        '';
    in {
        H = spawn browser;
        T = if term == "kitty"
            then sh "${kitty-spawn}/bin/kitty-spawn"
            else spawn term;

        # utilities
        Q = spawn "qrcopy";
        Z = spawn "screenshot";
        SHIFT.Z = spawn "screenrecord";

        P = spawn "pass-autotype";
        SHIFT.P = sh "pass-autotype --interactive";

        Space = sh "makoctl dismiss -a";
    };
};}
