function file-logs --description "Follow Immich and Syncthing logs"
    podman logs -f immich_server &
    set imm_pid $last_pid

    podman logs -f syncthing &
    set syn_pid $last_pid

    wait $imm_pid $syn_pid
end
