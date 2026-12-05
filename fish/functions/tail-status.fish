function tail-status --description "Show Tailscale status, health, network, and DNS"
    echo "=== Status ==="
    command tailscale status; or return

    echo
    echo "=== Health ==="
    command tailscale debug health

    echo
    echo "=== Netcheck ==="
    command tailscale netcheck

    echo
    echo "=== DNS ==="
    command resolvectl dns tailscale0 2>/dev/null
end
