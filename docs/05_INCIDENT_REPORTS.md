# 05 — Incident Reports

## Goal
Practice 10 real infrastructure incidents. For each: simulate, investigate, fix, verify, document.

## Incident report template

```
Incident Report: [Title]
Incident ID: DC-XXX
Severity: Low / Medium / High

1. Problem
What happened.

2. Investigation
Commands used and what they showed.

3. Root Cause
Why it happened.

4. Resolution
What you did to fix it.

5. Verification
How you confirmed it's fixed.

6. Prevention
How to prevent it in the future.

7. Evidence
Terminal screenshots and logs.
```

## 10 incidents

### 1. SSH failure (DC-001)
- **Simulate:** `sudo systemctl stop sshd`
- **Investigate:** `systemctl status sshd`, `journalctl -u sshd`, `ss -tulpn | grep 22`
- **Fix:** `sudo systemctl start sshd`
- **Verify:** `systemctl status sshd`, `ssh labuser@localhost`
- **Learn:** Service troubleshooting, systemctl, journalctl

### 2. Disk full (DC-002)
- **Simulate:** Fill a test filesystem: `dd if=/dev/zero of=/tmp/fill.img bs=1M count=...`
- **Investigate:** `df -h`, `du -sh /tmp`, `lsblk`
- **Fix:** Remove the file: `rm /tmp/fill.img`
- **Verify:** `df -h` shows free space
- **Learn:** Storage troubleshooting, disk usage analysis

### 3. DNS failure (DC-003)
- **Simulate:** Set invalid DNS: `echo "nameserver 1.2.3.4" | sudo tee /etc/resolv.conf`
- **Investigate:** `dig google.com`, `nslookup google.com`, `cat /etc/resolv.conf`
- **Fix:** Restore correct DNS: `echo "nameserver 8.8.8.8" | sudo tee /etc/resolv.conf`
- **Verify:** `dig google.com` resolves
- **Learn:** DNS diagnostics, resolv.conf

### 4. High CPU (DC-004)
- **Simulate:** `stress-ng --cpu 4 --timeout 60s`
- **Investigate:** `htop`, `mpstat 1`, `ps aux --sort=-%cpu | head`
- **Fix:** `kill` the stress-ng process (or wait for timeout)
- **Verify:** `uptime` shows normal load
- **Learn:** Performance diagnostics, process management

### 5. Memory pressure (DC-005)
- **Simulate:** `stress-ng --vm 2 --vm-bytes 80% --timeout 60s`
- **Investigate:** `free -h`, `vmstat 1`, `top`
- **Fix:** Kill stress-ng or wait for timeout
- **Verify:** `free -h` shows normal memory
- **Learn:** Memory troubleshooting, OOM killer

### 6. Network failure (DC-006)
- **Simulate:** `sudo ip link set eth0 down` (use a test interface, not your main one)
- **Investigate:** `ip link`, `ip addr`, `ping gateway`
- **Fix:** `sudo ip link set eth0 up`
- **Verify:** `ip link` shows UP, `ping` succeeds
- **Learn:** Network recovery, interface management

### 7. Failed service (DC-007)
- **Simulate:** `sudo systemctl stop crond` (or any non-critical service)
- **Investigate:** `systemctl status crond`, `journalctl -u crond`
- **Fix:** `sudo systemctl start crond`
- **Verify:** `systemctl status crond` shows active
- **Learn:** Linux service management, systemctl

### 8. RAID degradation (DC-008)
- **Simulate:** `sudo mdadm --fail /dev/md0 /dev/loop1` then `sudo mdadm --remove /dev/md0 /dev/loop1`
- **Investigate:** `cat /proc/mdstat`, `sudo mdadm --detail /dev/md0`
- **Fix:** `sudo mdadm --add /dev/md0 /dev/loop1`
- **Verify:** `mdadm --detail` shows State: clean
- **Learn:** Storage reliability, RAID monitoring

### 9. Unexpected reboot (DC-009)
- **Simulate:** `sudo reboot` (or inspect after a real reboot)
- **Investigate:** `journalctl -b -1`, `last reboot`, `uptime`
- **Fix:** N/A (investigation only)
- **Verify:** Logs show clean shutdown or crash reason
- **Learn:** Incident investigation, boot log analysis

### 10. Connectivity failure (DC-010)
- **Simulate:** Add bad route: `sudo ip route add 10.0.0.0/8 via 192.168.128.99`
- **Investigate:** `ip route`, `traceroute 10.0.0.1`, `ping 10.0.0.1`
- **Fix:** `sudo ip route del 10.0.0.0/8 via 192.168.128.99`
- **Verify:** `ip route` shows correct routes, ping works
- **Learn:** Network diagnostics, routing table analysis

## Pass/Fail
| Incident | Simulated | Investigated | Fixed | Verified | Documented |
|---|---|---|---|---|---|
| DC-001 SSH | | | | | |
| DC-002 Disk | | | | | |
| DC-003 DNS | | | | | |
| DC-004 CPU | | | | | |
| DC-005 Memory | | | | | |
| DC-006 Network | | | | | |
| DC-007 Service | | | | | |
| DC-008 RAID | | | | | |
| DC-009 Reboot | | | | | |
| DC-010 Connectivity | | | | | |