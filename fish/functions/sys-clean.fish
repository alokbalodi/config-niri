function sys-clean --description "Perform routine system cleanup"
    echo "==> Removing incomplete pacman downloads..."
    sudo rm -rf /var/cache/pacman/pkg/download-*

    echo
    echo "==> Cleaning package cache (keep 2 installed versions)..."
    sudo paccache -rk2
    sudo paccache -ruk0

    echo
    echo "==> Removing all remaining pacman cache..."
    sudo pacman -Sccc --noconfirm

    echo
    echo "==> Removing paru cache..."
    paru -Sccc --noconfirm

    echo
    echo "==> Cleaning user cache..."
    rm -rf ~/.cache/*

    echo
    echo "System cleanup complete."
end
