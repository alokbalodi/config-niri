function tail-up --description "Start and connect Tailscale"
    sudo systemctl start tailscaled; or return
    sudo tailscale up --accept-dns=false; or return

    command tailscale status
end
