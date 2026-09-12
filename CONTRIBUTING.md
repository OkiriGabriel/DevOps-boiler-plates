# Contributing

Thanks for helping improve this boilerplate. The goal is a small, readable set of Ubuntu/Debian install scripts that people can copy onto a server and adapt.

Please read the [Code of Conduct](CODE_OF_CONDUCT.md) before you open a pull request.

## What belongs here

- A new **module directory** with a single `install.sh` that does one job
- Safer defaults, clearer comments, or architecture support (`x86_64` / `aarch64`)
- Docs that match the scripts

Please do **not** add CI/CD for this repository (no GitHub Actions, GitLab CI, or similar). Server-side runner packages already live under `cicd-*` as optional host modules.

## How to work

1. Fork the repository and create a branch from the default branch.
2. Keep the change focused: one module or one docs fix per pull request is easiest to review.
3. Run the script on a disposable Ubuntu/Debian VM or container, not on a machine you cannot recover.
4. Open a pull request that says **what** you changed and **how you tested it**.

## Module conventions

Every `install.sh` should:

- Start with `#!/usr/bin/env bash` and `set -euo pipefail`
- Refuse to run as root (`EUID` check) unless the tool truly must be installed that way
- Use `sudo` for privileged steps
- Stay Ubuntu/Debian (`apt-get`) unless the module is a documented exception
- Print a short comment at the top describing what it installs
- Leave destructive or remote-pipe installers **commented**, with a link to official docs
- Prefer environment variables for secrets, with placeholders such as `change_me_password`

Directory name: `<area>-<tool>` (examples: `db-postgres-docker`, `security-ufw`, `runtime-node`).

If the module needs Compose, keep `docker-compose.yml` next to `install.sh` and have the script `cd` to its own directory.

When you add a variable that operators should set, also add it to [config.example.env](config.example.env) and mention it in the README module table.

## Style

- Two-space indent, LF line endings (see [.editorconfig](.editorconfig))
- No unused files, lockfiles, or generated data
- Do not commit `.env`, keys, kubeconfigs, or Terraform state (see [.gitignore](.gitignore))

## Testing a change

On a clean Ubuntu host (or a VM):

```bash
bash -n path/to/install.sh
bash path/to/install.sh
```

`bash -n` only syntax-checks. For Docker modules, install `docker` first and confirm the container is running (`docker ps`) and the port answers locally.

For firewall or SSH modules, test with a second session already logged in.

## Reporting issues

- Bugs and module requests: open an issue with OS version, the exact command, and the output.
- Security problems that could compromise a host: follow [SECURITY.md](SECURITY.md) instead of filing a public issue.

## License

By contributing, you agree that your work is licensed under the [MIT License](LICENSE) that covers this repository.
