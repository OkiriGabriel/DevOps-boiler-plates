# devops-server-boilerplate

Modular install scripts for a typical Ubuntu/Debian application server: Docker, runtimes, databases, reverse proxy, backups, monitoring, and a few cloud CLIs.

Each folder is independent. Copy what you need, read the script, then run it. Nothing here is a one-shot production installer.

Released under the [MIT License](LICENSE). Contributions are welcome — see [CONTRIBUTING.md](CONTRIBUTING.md).

## Requirements

- Ubuntu or Debian (scripts use `apt-get`)
- A normal user with `sudo` (do **not** run as root)
- Network access to vendor repos and container registries
- Docker already installed before you run any `*-docker` module

Most scripts target `x86_64` and `aarch64` where they download binaries.

## Quick start

```bash
git clone <this-repo-url> devops-server-boilerplate
cd devops-server-boilerplate

# Optional: local secrets (never commit .env)
cp config.example.env .env
# edit .env, then:
set -a && source .env && set +a

# Base tools, then Docker, then whatever else you need
bash utils-base/install.sh
bash docker/install.sh
# log out and back in so the docker group applies
bash db-postgres-docker/install.sh
```

Run one module at a time. Review commented-out lines (Certbot, UFW enable, k3s, CrowdSec, Netdata) before you uncomment them.

## Configuration

| File | Purpose |
| --- | --- |
| [config.example.env](config.example.env) | Environment variables used by database, queue, and tool scripts |
| [.editorconfig](.editorconfig) | Shared editor settings (LF, 2-space indent) |
| [queue-kafka-docker/docker-compose.yml](queue-kafka-docker/docker-compose.yml) | Single-node Kafka (KRaft), development only |

Copy `config.example.env` to `.env` on the host. Scripts that already read the environment (`POSTGRES_*`, `MONGO_*`, `RABBIT_*`, `RESTIC_VERSION`, `KUBECTL_VERSION`) pick those values up. MySQL and Grafana still use in-script defaults — change those values in the script or adapt them to read from `.env`.

## Modules

### Base and runtimes

| Directory | What it installs |
| --- | --- |
| `utils-base` | git, curl, jq, htop, tmux, build-essential, and similar CLI tools |
| `runtime-node` | Node.js LTS via NodeSource |
| `runtime-python` | Python 3, pip, venv |
| `runtime-java` | OpenJDK 17 |
| `runtime-ruby` | rbenv + ruby-build (pick a version before installing Ruby) |

### Containers and Kubernetes

| Directory | What it installs |
| --- | --- |
| `docker` | Docker Engine, Buildx, Compose plugin |
| `docker-compose-standalone` | Compose plugin only (if Engine is already present) |
| `kubernetes-k3s` | Prints the official k3s installer — review before running |
| `kubernetes-kubectl` | `kubectl` binary |

### Web

| Directory | What it installs |
| --- | --- |
| `web-nginx` | Nginx, enabled and started |
| `web-certbot` | Certbot + Nginx plugin (issue command is commented) |

### Databases and queues

| Directory | What it starts |
| --- | --- |
| `db-postgres-docker` | PostgreSQL 16 on `:5432` |
| `db-mysql-docker` | MySQL 8 on `:3306` |
| `db-mongo-docker` | MongoDB 7 on `:27017` |
| `db-redis-docker` | Redis 7 (AOF) on `:6379` |
| `queue-rabbitmq-docker` | RabbitMQ + management UI (`:5672`, `:15672`) |
| `queue-kafka-docker` | Kafka 3.7 KRaft via Compose (`:9092`) |

Default database passwords are placeholders. Change them before the ports are reachable from the internet.

### Security

| Directory | What it does |
| --- | --- |
| `security-ufw` | Installs UFW, allows OpenSSH and Nginx. Enable is commented on purpose |
| `security-fail2ban` | Fail2ban service |
| `security-crowdsec` | Prints the official CrowdSec install path |
| `security-ssh-hardening` | Suggested `sshd` settings — apply by hand with a second session open |

### Monitoring

| Directory | What it starts |
| --- | --- |
| `monitoring-prometheus` | Prometheus on `:9090` |
| `monitoring-grafana` | Grafana on `:3000` |
| `monitoring-node-exporter` | Node Exporter (host network) |
| `monitoring-loki-promtail` | Loki + Promtail under `~/loki-stack` |
| `monitoring-netdata` | Prints the official Netdata kickstart |

### Storage and backups

| Directory | What it installs |
| --- | --- |
| `storage-restic` | restic binary |
| `storage-borgbackup` | BorgBackup from apt |
| `storage-rclone` | rclone via upstream installer |
| `storage-s3cmd` | s3cmd (`s3cmd --configure` is left to you) |

### Cloud CLIs and server-side runners

| Directory | What it installs |
| --- | --- |
| `cloud-aws-cli` | AWS CLI v2 |
| `cloud-terraform` | Terraform from the HashiCorp apt repo |
| `cloud-ansible` | ansible-core |
| `cicd-gitlab-runner` | GitLab Runner package (register it yourself) |
| `cicd-github-runner-sudoers` | Passwordless sudo for `docker` and `nginx` for the current user |

Those last two folders only prepare a **host** that will run a runner. This repository itself has no CI/CD pipeline.

## Safety

- Read a script before you execute it. Several modules refuse to run as root.
- Keep a second SSH session open before enabling the firewall or reloading `sshd`.
- Docker database modules bind to `0.0.0.0` on the published port. Restrict with UFW or bind to localhost if the host is public.
- Kafka, Loki, and single-node k3s are development starting points, not production topologies.

## Project layout

```
<module-name>/
  install.sh          # the only required file
  docker-compose.yml  # only where Compose is the installer
```

Shared project files:

- [CONTRIBUTING.md](CONTRIBUTING.md) — how to add or change a module
- [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) — community standards
- [SECURITY.md](SECURITY.md) — how to report vulnerabilities
- [LICENSE](LICENSE) — MIT

## License

[MIT](LICENSE). Use it, fork it, and ship it in your own server setup.
