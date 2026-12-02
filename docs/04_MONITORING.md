# 04 — Monitoring

## Goal
Install and practice basic infrastructure monitoring on RHEL 9.

## Install tools
```bash
sudo dnf install -y sysstat
```

## Practice
```bash
# CPU usage (1-second intervals)
mpstat 1

# Memory usage
free -h

# Disk activity
iostat -xz 1

# Disk space
df -h

# Running processes
ps aux

# System logs (live)
journalctl -f
```

## Health-check script
Save as `scripts/health-check.sh` (already in repo), then:
```bash
chmod +x scripts/health-check.sh
./scripts/health-check.sh
```

## Pass/Fail
| Check | Expected | Result |
|---|---|---|
| mpstat shows CPU stats | Per-core usage displayed | |
| iostat shows disk I/O | Read/write stats per device | |
| health-check.sh runs | Full report printed, no errors | |
| journalctl shows logs | Recent log entries displayed | |