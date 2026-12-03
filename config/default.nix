{ inputs, pkgs, lib, username, ... }: {
    imports = let
        fileset = lib.attrsets.filterAttrs (n: v: v == "regular" && n != "default.nix") (builtins.readDir ./.);
    in map (file: ./. + "/${file}") (builtins.attrNames fileset) ++ [
        ./ignore/hardware-configuration.nix # nixos hardware scan

        inputs.nixos-apple-silicon.nixosModules.default # apple silicon support module

        inputs.lg.nixosModules.default
        inputs.niridrop.nixosModules.default
        inputs.dropmenu.nixosModules.default
        inputs.pinentry-dropdown.nixosModules.default
        inputs.supervisor.nixosModules.default
        inputs.manager.nixosModules.default
        inputs.blueferry.nixosModules.default
    ];

    nixpkgs.overlays = [(final: prev: {
        zen-beta = inputs.zen-browser.packages.${final.system}.beta;
        chromium-widevine = inputs.chromium-widevine.packages.${final.system}.chromium-widevine;
    })];

    nixpkgs.config.allowUnfree = true;
    nix.settings = {
        experimental-features = [ "flakes" "nix-command" "pipe-operators" ];

        extra-substituters = [ "https://nixos-apple-silicon.cachix.org" ];
        extra-trusted-public-keys = [ "nixos-apple-silicon.cachix.org-1:8psDu5SA5dAD7qA0zMy5UT292TxeEPzIz8VVEr2Js20=" ];
    };
    users.users.${username} = {
        isNormalUser = true;
        description = "Mark Lifantsev";
        extraGroups = [
            "wheel"
            "networkmanager"
        ];
        shell = pkgs.zsh;
        ignoreShellProgramCheck = true;
        home = "/home/${username}";
    };

    # DONT CHANGE UNLESS YOU KNOW WHAT YOU ARE DOING
    system.stateVersion = "25.11"; # Did you read the comment?
}

