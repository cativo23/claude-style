# Security Policy

## Supported Versions

| Version | Supported          |
| ------- | ------------------ |
| 1.0.5   | :white_check_mark: |
| < 1.0.5 | :x:                |

## Reporting a Vulnerability

claude-style runs shell scripts that modify your Qwen Code configuration. If you discover a security vulnerability:

1. **Do NOT open a public issue** — email us at the address below
2. Include:
   - Description of the vulnerability
   - Steps to reproduce
   - Potential impact
   - Suggested fix (if any)

We will respond within **48 hours** with:
- Confirmation that we received your report
- An assessment of the severity
- A timeline for a fix

We do not offer bug bounties, but we will credit reporters in release notes (unless you prefer to remain anonymous).

## Security Design

- The package has **zero runtime dependencies**
- All scripts run with **user-level privileges** (no `sudo`)
- Configuration changes are **scoped to `~/.qwen/`** (user home)
- A **backup** of `settings.json` is created before any modification
- **No network calls** are made during installation or runtime

## Contact

**cativo23** — cativo23.kt@gmail.com
