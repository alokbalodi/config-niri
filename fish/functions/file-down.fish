function file-down --description "Stop Syncthing and Immich containers"
    podman-compose -f ~/Mains/Podman/compose/immich/compose.yml down; or return
    podman-compose -f ~/Mains/Podman/compose/syncthing/compose.yml down; or return

    echo
    podman ps --filter name=syncthing --filter name=immich
end
