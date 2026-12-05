function file-up --description "Start Syncthing and Immich containers"
    podman-compose -f ~/Mains/Podman/compose/syncthing/compose.yml up -d; or return
    podman-compose -f ~/Mains/Podman/compose/immich/compose.yml up -d; or return

    echo
    podman ps --filter name=syncthing --filter name=immich
end
