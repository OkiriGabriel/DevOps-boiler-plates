# Security Policy

These scripts install software and change host configuration. Treat them as
privileged operations, not as drop-in production automation.

## Supported versions

This repository is a living boilerplate. Security fixes land on the default
branch. There are no long-term support releases.

## Reporting a vulnerability

Please **do not** open a public issue for a vulnerability that could let
someone take over a host, steal credentials, or weaken SSH / firewall
settings.

Instead:

1. Open a **private** security advisory on the repository, if the host
   supports it (GitHub: Security → Advisories → New draft security advisory).
2. Or email the maintainers listed on the repository profile.

Include the module path, what you ran, the unexpected effect, and whether
you believe a default password or overly broad permission is involved.

We will acknowledge the report when we can and work on a fix before any
public write-up.

## Hardening reminders

- Review every script before you run it. Several installers print a command
  instead of executing a remote pipe.
- Change every `change_me_*` password before the service is reachable.
- Do not run scripts as root. They expect a normal user with `sudo`.
- Keep a second SSH session open before enabling UFW or reloading `sshd`.
- The GitHub runner sudoers module grants passwordless `docker` and `nginx`
  control. Tighten those paths on a real host.
- Copy `config.example.env` to a local `.env` and never commit secrets.
