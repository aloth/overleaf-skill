# Overleaf API & Configuration Reference

Reference details for AI agents and scripts using `olcli` (v1.x, requires Node.js 22+).

## Authentication & Credential Precedence

`olcli` checks credentials in this exact order:

1. `OVERLEAF_SESSION` environment variable (cookie value)
2. `.olauth` file in the current directory (written by `olcli auth --save-local`)
3. Global config file:
   - macOS: `~/Library/Preferences/olcli-nodejs/config.json`
   - Linux: `~/.config/olcli-nodejs/config.json`

Preferred sign-in commands:

- Interactive browser login (supports SSO, Google, ORCID, 2FA): `olcli auth --browser`
- Cookie prompt (hidden input, avoids shell history): `olcli auth --cookie`
- Pipe cookie via stdin (for scripts/containers): `printf '%s' "$COOKIE" | olcli auth --cookie -`
- Verify active session: `olcli auth status` (exits `0` when valid, `4` when not signed in or expired)

## Self-Hosted Overleaf (Community Edition)

Set the instance URL and cookie name once (or pass `--base-url` / `--cookie-name` per command, or set `OVERLEAF_BASE_URL` / `OVERLEAF_COOKIE_NAME`):

```bash
olcli config set-url https://latex.example.org
olcli config set-cookie-name overleaf.sid   # or sharelatex.sid on older instances
olcli auth --browser
```

## Exit Codes

| Code | Meaning |
|------|---------|
| `0` | Success (or no differences for `olcli diff --exit-code`) |
| `1` | Runtime, network, compile, or differences found (`diff --exit-code`) |
| `2` | Usage error (bad flags, missing arguments) |
| `3` | Resource or entity not found |
| `4` | Not signed in or expired session |
| `5` | Conflict (for example concurrent coauthor edit during OT edit/push) |

Run `olcli help exit-codes` for the full contract.

## Project Sync Metadata

When you `pull` a project, `olcli` writes `.olcli.json` (project ID, name, remote paths) and `.olcli-base/` (last-synced text snapshots for 3-way merge during `push --ot` / `sync --ot`). Running commands inside a pulled directory auto-detects the project without passing a name or ID.

## Compile Outputs

`olcli output <type>` downloads build artifacts from Overleaf's compiler:

| Type | Description |
|------|-------------|
| `bbl` | Compiled bibliography (required by arXiv instead of `.bib`) |
| `log` | Full LaTeX compilation log |
| `aux` | Auxiliary references/labels file |
| `blg` | BibTeX / Biber log |
| `pdf` | Compiled PDF |
| `out` | Hyperref bookmarks/outline |

## Environment Variables & Proxies

- `HTTPS_PROXY`, `HTTP_PROXY`, `ALL_PROXY`, `NO_PROXY` (lower-case names take precedence): supported natively for all requests; loopback addresses are always direct.
- `OLCLI_OT_PUSH=1` / `OLCLI_OT_TRACK=1`: enable collaborative OT edits (and tracked suggestions) in `git-remote-overleaf`.
- `OLCLI_CONCURRENCY`: parallel document fetch concurrency (`1` to `8`, default `4`).
- `OLCLI_MCP_UNCONFIRMED_WRITES=1`: opt out of MCP write-confirmation dialogs (off by default).
- `NO_COLOR=1`: disable ANSI colors.

## Rate Limiting

Overleaf enforces rate limits on rapid requests. `olcli` automatically backs off and retries idempotent requests on HTTP `429` using `Retry-After`.
