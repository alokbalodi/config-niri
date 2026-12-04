function tail-health --description "Show Tailscale health"
    echo "=== Status ==="
    tailscale status

    echo
    echo "=== Health ==="
    tailscale debug health

    echo
    echo "=== Netcheck ==="
    tailscale netcheck
end
