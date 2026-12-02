# 02 — Networking

## Goal
Diagnose network issues using CLI tools. Practice on RHEL 9 VMs.

## Identify network config
```bash
ip addr       # IP addresses
ip route      # routing table
ip link       # interfaces
```

## Test connectivity between VMs
```bash
ping SERVER_2_IP          # from VM1
ping SERVER_1_IP          # from VM2
```

## SSH setup
```bash
sudo systemctl enable --now sshd
sudo systemctl status sshd
```
From VM1:
```bash
ssh labuser@SERVER_2_IP
```

## Diagnose these problems (practice each)

| Problem | Commands to use | What to look for |
|---|---|---|
| SSH service stopped | `systemctl status sshd`, `journalctl -u sshd` | Service inactive, connection refused |
| Incorrect IP config | `ip addr`, `ip route` | Wrong subnet, missing gateway |
| DNS resolution failure | `dig`, `nslookup`, `cat /etc/resolv.conf` | NXDOMAIN, no DNS server |
| Network interface down | `ip link`, `ip addr` | Interface state DOWN |
| Incorrect routing | `ip route`, `traceroute` | Wrong gateway, missing route |

## Useful tools
```bash
ping          # connectivity
traceroute    # path tracing
dig / nslookup # DNS lookup
ss -tulpn     # listening ports
ip route      # routing table
tcpdump       # packet capture (sudo tcpdump -i eth0)
```