#!/usr/bin/env fish
# Professional Linux audit collection framework

set DATE (date +"%d-%m-%Y|%H-%M")
set OUT /home/alokkk/System-Audit/Boot-Audit-$DATE
mkdir -p "$OUT"

systemd-analyze >"$OUT/00-summary.txt"

systemd-analyze >"$OUT/systemd-analyze.txt"
systemd-analyze blame >"$OUT/blame.txt"
systemd-analyze critical-chain >"$OUT/critical-chain.txt"

uname -a >"$OUT/kernel.txt"
cat /proc/cmdline >"$OUT/cmdline.txt"
cat /proc/version >"$OUT/kernel-version.txt"

lsmod >"$OUT/lsmod.txt"

journalctl -k -b | grep -i microcode >"$OUT/microcode.txt"

cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor >"$OUT/cpu-governor.txt" 2>/dev/null

journalctl -b -p warning >"$OUT/boot-warnings.txt"

journalctl -b -p err >"$OUT/journal-errors.txt"

journalctl -k -b >"$OUT/dmesg.txt"

sudo find /boot -maxdepth 2 -type f | sort >"$OUT/bootloader-files.txt"

tree /boot >"$OUT/boot-tree.txt" 2>/dev/null

sudo efibootmgr -v >"$OUT/efibootmgr.txt"

cp /etc/mkinitcpio.conf \
    "$OUT/mkinitcpio.conf"

grep '^HOOKS=' /etc/mkinitcpio.conf >"$OUT/mkinitcpio-hooks.txt"

ls -l /etc/mkinitcpio.d >"$OUT/mkinitcpio-presets.txt" 2>&1

sudo find /boot -maxdepth 1 -name "*initramfs*" -exec ls -lh {} \; >"$OUT/initramfs-images.txt" 2>&1

if test -f /boot/limine.conf
    sudo cp /boot/limine.conf "$OUT/limine.conf"
end

sudo find /boot -iname "*limine*" >"$OUT/limine-binaries.txt"

findmnt -R / >"$OUT/mounted-filesystems.txt"

lsblk -o NAME,FSTYPE,SIZE,MOUNTPOINTS,UUID >"$OUT/lsblk.txt"

df -h >"$OUT/disk-usage.txt"

cp /etc/fstab \
    "$OUT/fstab.conf"

mount | grep ' / ' >"$OUT/mount-options.txt"

swapon --show >"$OUT/swap.txt"

systemctl get-default >"$OUT/default-target.txt"

systemctl --failed >"$OUT/failed-units.txt"

systemctl list-unit-files --state=enabled >"$OUT/enabled-services.txt"

systemctl list-units --type=service --state=running >"$OUT/running-services.txt"

cp /etc/pacman.conf \
    "$OUT/pacman.conf"

cp /etc/makepkg.conf \
    "$OUT/makepkg.conf"

cat /etc/os-release >"$OUT/os-release.txt"

hostnamectl >"$OUT/hostnamectl.txt"

if test -f /etc/locale.conf
    cp /etc/locale.conf "$OUT/locale.conf"
end

if test -f /etc/locale.gen
    cp /etc/locale.gen "$OUT/locale.gen"
end

if test -f /etc/vconsole.conf
    cp /etc/vconsole.conf "$OUT/vconsole.conf"
end

env | sort >"$OUT/environment.txt"

if test -d /etc/modules-load.d
    tar -czf "$OUT/modules-load.conf.tar.gz" \
        -C /etc modules-load.d
end

if test -d /etc/modprobe.d
    tar -czf "$OUT/modprobe.d.tar.gz" \
        -C /etc modprobe.d
end

if test -f /etc/sysctl.conf
    cp /etc/sysctl.conf "$OUT/sysctl.conf"
end

if test -d /etc/sysctl.d
    tar -czf "$OUT/sysctl.d.tar.gz" \
        -C /etc sysctl.d
end

if test -f /etc/crypttab
    sudo cp /etc/crypttab "$OUT/crypttab"
end

if test -f /etc/crypttab.initramfs
    sudo cp /etc/crypttab.initramfs "$OUT/crypttab.initramfs"
end

sysctl -a 2>/dev/null >"$OUT/kernel-parameters.txt"

last reboot | head -20 >"$OUT/reboot-history.txt"

echo "Audit complete: $OUT"
