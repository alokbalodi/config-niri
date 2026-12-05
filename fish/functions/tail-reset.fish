function tail-reset --description "Restart Tailscale cleanly"
    sudo resolvectl flush-caches; or return
    sudo systemctl restart tailscaled; or return

    sleep 1

    sudo tailscale up --accept-dns=false; or return

    command tailscale status
end
