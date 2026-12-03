{ ... }: {
    programs.ssh = {
        enable = true;
        enableDefaultConfig = false;
        settings.seas = {
            hostname = "cs35l.seas.ucla.edu";
            user = "marklif";
        };
    };
}
