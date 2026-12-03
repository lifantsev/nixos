{ config, ... }: with config.programs.zsh.shellAliases; /*bash*/ ''
    e() { 
        local dir="$(xioxide paths "$1")"
        if [ -n "$dir" ]; then cd "$dir"; else cd; fi
        ${n}
    }
    ke() { ${k} "$1" && e "$1"; }
    a() {
        lastdir="$(lf -print-last-dir "$(xioxide paths "$1")")"
        if [ -f /tmp/lfcd ]; then e "$lastdir" ; rm /tmp/lfcd; fi
    }
    h() { if [ -z "$1" ]; then $EDITOR; else $EDITOR "$(xioxide paths "$1")"; fi; }
''
