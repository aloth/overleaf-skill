# Agent Workflows & Troubleshooting

Practical playbooks for AI assistants working with Overleaf projects via `olcli` and `olcli-mcp`.

## 1. Safe Collaborative Editing (Coauthors in Web Editor)

Prefer real-time operational-transform (OT) edits over whole-file uploads whenever collaborators may be active in the browser:

- **MCP:** Inspect the document first, then call `edit_doc` with surgical `old_text` + `new_text` and `expected_version` (plus `track: true` on premium projects to leave reviewable suggestions). Every write tool previews the diff and asks for confirmation first.
- **CLI:** Check drift before writing:
  ```bash
  olcli diff --name-only
  olcli edit sections/results.tex --old "90\\%" --new "91\\%" --dry-run
  olcli edit sections/results.tex --old "90\\%" --new "91\\%"
  ```
- **Sync with 3-way merge:** Use `olcli push --ot` or `olcli sync --ot` so non-overlapping collaborator edits merge cleanly instead of being overwritten.

## 2. Marked-Up Revision PDF for Advisors or Reviewers

Generate a `latexdiff` PDF compiled remotely on Overleaf (no local TeX installation required beyond `latexdiff`):

```bash
olcli diff --latexdiff --pdf
```

The output lands in `.olcli-diff/` (dot-prefixed so `olcli push` never uploads it back to Overleaf).

## 3. arXiv Submission Bundle

```bash
olcli pull "My Paper" paper
cd paper
olcli compile
olcli output bbl -o main.bbl
olcli zip -o arxiv-source.zip
```

For bulk backups across all projects, iterate by project ID rather than name so spaces, slashes, and duplicate names never collide:

```bash
mkdir -p backups
olcli list --json | jq -r '.[].id' | while IFS= read -r id; do
  olcli zip "$id" -o "backups/${id}.zip"
done
```

## 4. Troubleshooting

### Timeouts on large projects or slow compiles

Increase the request timeout per command or persistently:

```bash
olcli pdf --timeout 120000
olcli config set-timeout 60000
```

### Behind a corporate proxy or VPN (Clash, Surge, Shadowrocket)

`olcli` honors `HTTPS_PROXY`, `HTTP_PROXY`, `ALL_PROXY`, and `NO_PROXY` natively. If a transparent VPN proxy resets TLS connections to `overleaf.com`, either set `HTTPS_PROXY` explicitly or add `overleaf.com` to your proxy's `DIRECT` rule. Run with `--verbose` to see the exact proxy and request URL used.

### Verify installation and session

```bash
olcli --version
olcli auth status
```

If `brew install aloth/tap/olcli` hits local Homebrew/npm cache issues, `npm install -g @aloth/olcli` (with Node.js 22+) is an identical drop-in fallback.
