# 03 — Storage & RAID

## Goal
Create a software RAID-1 array using virtual disk files (safe — no real disk risk).

## Setup (on one VM)
```bash
mkdir -p ~/raid-lab && cd ~/raid-lab

# Create two 1GB virtual disk files
sudo fallocate -l 1G disk1.img
sudo fallocate -l 1G disk2.img

# Associate with loop devices
sudo losetup -fP disk1.img
sudo losetup -fP disk2.img
sudo losetup -a    # note assigned devices (e.g., /dev/loop0, /dev/loop1)
```

## Create RAID 1
```bash
sudo mdadm --create /dev/md0 --level=1 --raid-devices=2 /dev/loop0 /dev/loop1
```

## Monitor
```bash
cat /proc/mdstat
sudo mdadm --detail /dev/md0
```

## Create filesystem and mount
```bash
sudo mkfs.ext4 /dev/md0
sudo mkdir -p /mnt/raid
sudo mount /dev/md0 /mnt/raid
df -h
```

## Practice exercises
1. **Inspect RAID health** — `mdadm --detail /dev/md0`, check State: clean.
2. **Simulate degraded array** — fail and remove one loop device:
   ```bash
   sudo mdadm --fail /dev/md0 /dev/loop1
   sudo mdadm --remove /dev/md0 /dev/loop1
   cat /proc/mdstat    # shows degraded
   ```
3. **Re-add replacement** — re-add the device:
   ```bash
   sudo mdadm --add /dev/md0 /dev/loop1
   cat /proc/mdstat    # shows recovery
   ```
4. **Monitor recovery** — watch `mdadm --detail` until State: clean.

## Pass/Fail
| Exercise | Expected | Result |
|---|---|---|
| RAID created | /dev/md0 active, State: clean | |
| Degraded simulation | State: degraded, 1 of 2 disks | |
| Recovery | State: clean after re-add | |

Do not use actual system disks for these exercises.