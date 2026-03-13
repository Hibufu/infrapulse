# InfraPulse

Futuristic terminal health monitor for Linux servers, homelab systems and Proxmox nodes.

InfraPulse is a lightweight CLI tool designed to display the health of a machine in a clean and modern terminal interface. It can be used on a local machine first, and later extended for remote monitoring over SSH.

## Features

- Modern terminal dashboard
- Health score out of 100
- CPU, memory and disk usage indicators
- Network status check
- Docker status check
- Uptime display
- Human-readable advice section
- Color-based health bars:
  - green = healthy
  - orange = warning
  - red = critical

## Current version

This initial version supports local checks and is designed to work on macOS and Linux for basic monitoring.

Planned next steps:

- Remote SSH mode
- Proxmox node monitoring over SSH
- Watch/live refresh mode
- JSON export
- More advanced recommendations
- Better Linux-specific metrics

## Project structure

```text
.
├── docs/
│   └── runbook.md
├── logs/
├── scripts/
│   ├── checks_local.sh
│   ├── infrapulse.sh
│   ├── scoring.sh
│   └── ui.sh
├── .gitignore
└── README.md
```

## Quick start

Clone the repository:

```bash
git clone https://github.com/Hibufu/infrapulse.git
cd infrapulse
```

Make scripts executable:

```bash
chmod +x scripts/*.sh
```

Run InfraPulse:

```bash
./scripts/infrapulse.sh
```

Run without colors:

```bash
./scripts/infrapulse.sh --no-color
```

## Example output

```text
INFRA PULSE
node: proxmox-home      mode: remote      score: 87

cpu        42%   ■■■■□□□□□□
ram        68%   ■■■■■■□□□□
disk       37%   ■■■□□□□□□□
net        online
docker     running
uptime     12d 4h 31m

scan
ok         no critical issue detected

advice
· docker is healthy
· storage headroom is good
· host load is within normal range
```

## How it works

InfraPulse collects basic system information and transforms it into a simple health dashboard.

The current scoring model uses:

- CPU usage
- RAM usage
- Disk usage
- Network availability
- Docker availability/status

The final score is then translated into a global state:

- **stable**
- **degraded**
- **critical**

## Testing on your machine

### Local machine

Run directly on your Mac or Linux machine:

```bash
./scripts/infrapulse.sh
```

This is the easiest way to test the current version.

## Testing on a Linux server or Proxmox node

The current version is local-first, but the project is designed to be extended for remote checks over SSH.

There are two ways to test InfraPulse on another machine:

### Option 1 — run it directly on the target machine

Copy or clone the repository on the target Linux machine:

```bash
git clone https://github.com/Hibufu/infrapulse.git
cd infrapulse
chmod +x scripts/*.sh
./scripts/infrapulse.sh
```

This works well for:

- Debian / Ubuntu servers
- homelab nodes
- Proxmox hosts
- virtual machines

### Option 2 — future remote SSH mode

A future version of InfraPulse will support commands such as:

```bash
./scripts/infrapulse.sh --host root@192.168.1.169
```

This will allow running InfraPulse from your workstation and collecting metrics remotely over SSH.

## Proxmox note

InfraPulse can be used on a Proxmox node as long as the required system commands are available.

Typical useful checks for a Proxmox host include:

- CPU usage
- RAM usage
- Disk usage
- uptime
- network status
- Docker status if Docker is installed on the node

At this stage, the project is still focused on a clean local monitoring experience before expanding to more advanced remote capabilities.

## Compatibility

### Supported now
- macOS
- Linux

### Planned / partial
- Remote Linux monitoring over SSH
- Proxmox remote usage
- More Linux-native metrics

### Not supported natively
- Windows native shell

Windows users may be able to run future versions through:
- WSL
- Git Bash
- compatible Unix-like environments

## Why this project exists

InfraPulse was built as a practical DevOps / systems project to combine:

- shell scripting
- terminal UI/UX
- system observability
- homelab/server monitoring
- a clean GitHub portfolio presentation

The goal is to create something both useful and enjoyable to run.

## Roadmap

- [x] Initial local dashboard
- [x] Health scoring
- [x] Color-coded usage bars
- [x] Advice section
- [ ] Remote SSH mode
- [ ] Proxmox-oriented checks
- [ ] Watch mode
- [ ] JSON export
- [ ] Log file support
- [ ] Better cross-platform compatibility

## Limitations

- The current version is intentionally simple
- Some metrics are platform-dependent
- macOS and Linux do not expose system information in the same way
- Remote monitoring is not implemented yet
- This is a learning and portfolio project, not a production monitoring platform

## Author

Seb  
TSSR graduate building hands-on Linux, systems and DevOps projects

## License

This project currently has no explicit license.
