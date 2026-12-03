{ ... }: {
    gestures.hot-corners.bottom-left  = false;
    gestures.hot-corners.bottom-right = false;
    gestures.hot-corners.top-left     = false;
    gestures.hot-corners.top-right    = false;

    input = {
        keyboard = {
            repeat-delay = 160;
            repeat-rate = 60;

            xkb.options = "caps:none";
        };

        power-key-handling.enable = false;

        warp-mouse-to-focus.enable = true;
        focus-follows-mouse.enable = true;

        touchpad = {
            tap = true;
            dwt = true;

            natural-scroll = false;
            accel-speed = 0.8;
            accel-profile = "flat";
            click-method = "button-areas";
        };
    };
}
