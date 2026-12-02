# Data Center Operations Lab

## What this project is
This is a hands-on practice project that shows how I troubleshoot and operate Linux servers, similar to the work done in a data center operations role.

I used two Linux practice servers and my Mac to:
- check server health
- test and fix network problems
- build and recover a mirrored disk setup
- watch system performance
- handle 10 practice incidents
- write clear incident reports with proof

## Why I built this
I built this project to practice real-world data center skills: staying calm during problems, finding the root cause, fixing issues safely, confirming the fix, and documenting what happened.

## Environment
- **My computer:** Mac (used as the main control point)
- **Server 1:** RHEL 9 Linux virtual machine (192.168.64.2)
- **Server 2:** RHEL 9 Linux virtual machine (192.168.64.5)
- **How I worked:** I ran commands from my Mac by securely connecting to the servers over a private local network (no internet required).

## What I did

### Phase 1 — Server health checks
- Checked processor, memory, disk space, hardware, and recent system errors on both servers.
- Ran a health-check script and saved the output as proof.
- Proof: `screenshots/phase1/`

### Phase 2 — Networking
- Checked network addresses, routes, interfaces, and remote login service status.
- Confirmed both servers could reach each other.
- Saved network check results as proof.
- Proof: `screenshots/phase2/`

### Phase 3 — Storage and mirrored disks
- Created a mirrored disk setup on one server using two virtual disk files.
- Tested failure by removing one disk and confirmed the system showed a degraded state.
- Added the disk back, watched recovery, and confirmed it returned to healthy.
- Proof: `screenshots/phase3/`

### Phase 4 — Monitoring
- Collected processor, memory, disk activity, disk space, and top running program information.
- Ran the health report again.
- Proof: `screenshots/phase4/`

### Phase 5 — 10 practice incidents
For each incident, I simulated the problem, investigated it, fixed it, verified the fix, and wrote a report.

| ID | Incident | What happened | Result |
|---|---|---|---|
| DC-001 | Remote login failure | Remote login service stopped | Restarted and verified |
| DC-002 | Disk full | Main disk filled to 100% | Found large file, removed it, verified |
| DC-003 | Name lookup failure | Server could not resolve website names | Restored correct settings, verified |
| DC-004 | High processor usage | Processor was overloaded | Identified cause, stopped it, verified |
| DC-005 | Memory pressure | Memory usage spiked | Identified cause, stopped it, verified |
| DC-006 | Network connection down | Test network interface went down | Brought it back up, verified |
| DC-007 | Failed service | A background service stopped | Restarted service, verified |
| DC-008 | Mirrored disk degraded | One disk in mirror was removed | Re-added disk, recovered, verified |
| DC-009 | Unexpected reboot check | Investigated reboot/log history | Confirmed system stable; noted logging improvement |
| DC-010 | Bad network route | Wrong route blocked connectivity | Removed bad route, verified |

Proof: `screenshots/phase5/`

## Repository layout
```text
scripts/                  # Health check script
docs/                     # Phase guides and notes
screenshots/
  phase1/                 # Server health proof
  phase2/                 # Network proof
  phase3/                 # Mirrored disk proof
  phase4/                 # Monitoring proof
  phase5/                 # Incident reports (DC-001 to DC-010)
```

## Skills demonstrated
- Linux server health checks
- Network troubleshooting
- Storage/mirrored disk recovery
- Monitoring and performance checks
- Incident response: investigate, fix, verify, document
- Clear technical communication and evidence collection
