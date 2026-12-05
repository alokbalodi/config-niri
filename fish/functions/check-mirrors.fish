function check-mirrors --description "Generate and install an optimized Arch Linux mirrorlist"
    set TMPFILE (mktemp)

    echo "Ranking Arch mirrors..."

    command rate-mirrors arch \
        --fetch-mirrors-timeout 60000 \
        --fetch-mirrors-attempts 3 \
        --max-delay 43200 \
        --sort-mirrors-by score_asc \
        | grep '^Server = https' >"$TMPFILE"

    or begin
        rm -f "$TMPFILE"
        echo "Failed to rank mirrors."
        return 1
    end

    if not test -s "$TMPFILE"
        rm -f "$TMPFILE"
        echo "No valid HTTPS mirrors found."
        return 1
    end

    begin
        echo "## Official CDN"
        echo "Server = https://fastly.mirror.pkgbuild.com/\$repo/os/\$arch"
        echo

        echo "## Preferred India mirrors"
        grep 'archlinux.kushwanthreddy.com' "$TMPFILE"
        grep 'mirror.maa.albony.in' "$TMPFILE"
        grep 'in.arch.niranjan.co' "$TMPFILE"

        echo
        echo "## Preferred Asia mirrors"
        grep 'sg.arch.niranjan.co' "$TMPFILE"
        grep 'mirror.xtom.com.hk' "$TMPFILE"
        grep 'mirror-hk.koddos.net' "$TMPFILE"
        grep 'mirror.osbeck.com' "$TMPFILE"
        grep 'mirrors.aliyun.com' "$TMPFILE"
        grep 'mirrors.nepalicloud.com' "$TMPFILE"
        grep 'mirror.krfoss.org' "$TMPFILE"
        grep 'mirrors.logal.dev' "$TMPFILE"
        grep 'archlinux.mirror.server24.net' "$TMPFILE"

        echo
        echo "## Additional fast mirrors"
        grep '^Server' "$TMPFILE" \
            | grep -vE 'fastly|kushwanthreddy|maa\.albony|niranjan|xtom|koddos|osbeck|aliyun|nepalicloud|krfoss|logal|server24' \
            | head -n 5
    end | sudo tee /etc/pacman.d/mirrorlist >/dev/null

    rm -f "$TMPFILE"

    echo
    echo "Final mirrorlist:"
    cat /etc/pacman.d/mirrorlist

    echo
    echo "Refreshing pacman databases..."
    sudo pacman -Syy
end
