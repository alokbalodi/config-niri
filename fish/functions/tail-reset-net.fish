function tail-reset-net --description "Restart Tailscale cleanly"
    sudo resolvectl flush-caches
    sudo systemctl restart tailscaled
    sleep 1
    sudo tailscale up --accept-dns=false
    tailscale status
end
