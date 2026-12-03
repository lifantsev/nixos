# "desktop environment"
{ ... }: {
    environment.sessionVariables.NIXOS_OZONE_WL=1;
    programs.hyprland.enable = true;
    programs.niri.enable = true;

    services.blueferry.enable = true;

    security.rtkit.enable = true;
    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
    };

    # this should fix audio crackling
    # https://bbs.archlinux.org/viewtopic.php?id=283324
    # https://gist.github.com/Pitometsu/6db6ec921e19a7b37472
    boot.postBootCommands = "echo 2048 > /sys/class/rtc/rtc0/max_user_freq";

    services.upower.enable = true;
    hardware.bluetooth.enable = true;
    environment.etc."wireguard".source = ../ignore/wireguard; # put wg.conf files for vpn here

    security.sudo.extraConfig = "Defaults pwfeedback"; # show asterisks on sudo prompt

    services.logind.settings.Login = {
        HandlePowerKey = "ignore";
        HandlePowerKeyLongPress = "poweroff";
    };

    services.usbmuxd.enable = true; # for interfacing with ios devices
}
