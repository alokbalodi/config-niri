function tail-down --description "Disconnect and stop Tailscale"
    sudo tailscale down; or return
    sudo systemctl stop tailscaled; or return
end
