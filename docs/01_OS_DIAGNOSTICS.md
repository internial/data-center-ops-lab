# 01 — OS Diagnostics

## Goal
Be comfortable diagnosing the OS without a GUI. All commands run on RHEL 9 VMs.

## Install tools
```bash
sudo dnf install -y curl wget git vim htop net-tools bind-utils iproute traceroute tcpdump smartmontools sysstat mdadm stress-ng
```

## System health checks
```bash
# CPU and memory
htop          # interactive (q to quit)
free -h       # memory summary

# Disk utilization
df -h         # filesystem usage
lsblk         # block devices

# CPU info
lscpu

# System info
uname -a

# System errors (current boot)
sudo journalctl -p err -b
```

## Pass/Fail
| Check | Expected | Result |
|---|---|---|
| All tools installed | No errors | |
| `free -h` shows memory | RAM + swap listed | |
| `df -h` shows filesystems | /, /var, /boot listed | |
| `journalctl -p err` | No critical errors (or documented) | |

## Health-check script
Save `scripts/health-check.sh`, then:
```bash
chmod +x scripts/health-check.sh
./scripts/health-check.sh
```
Screenshot the output for your report.