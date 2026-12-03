{ spawn, mode, sh, ... }: {
    default.Period = mode "dropdown";

    dropdown = let
        drop = name: sh "niridrop ${name}";
    in {
        W = spawn "niridrop";

        T = drop "term";

        S = drop "spotify";
        C = drop "calendar";
        B = drop "obsidian";
        O = drop "obsidian-nvim";
        F = drop "blueferry";

        Q = drop "qalc";
        N = drop "nixbuild";
        M = drop "net";
        U = drop "blue";
    };
}
