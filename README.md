# Overleaf Skill

[![skills.sh](https://img.shields.io/badge/skills.sh-aloth%2Foverleaf--skill-blue)](https://www.skills.sh/aloth/overleaf-skill)
[![npm version](https://img.shields.io/npm/v/@aloth/olcli.svg)](https://www.npmjs.com/package/@aloth/olcli)
[![Homebrew](https://img.shields.io/badge/homebrew-aloth%2Ftap-orange)](https://github.com/aloth/homebrew-tap)
[![MCP Registry](https://img.shields.io/badge/MCP-Official%20Registry-brightgreen)](https://github.com/aloth/olcli/blob/main/docs/MCP.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

An [Agent Skill](https://agentskills.io) and workflow guide for connecting AI assistants (**Claude Code**, **OpenAI Codex**, **Cursor**, **Windsurf**, **OpenClaw**) to **Overleaf** LaTeX projects.

Powered by **[aloth/olcli](https://github.com/aloth/olcli)** (MIT licensed) - CLI, native Git remote helper, MCP server with write confirmation, and TypeScript library. Works on the **free Overleaf plan** and on **self-hosted Overleaf Community Edition** while your coauthors keep using the Overleaf web editor.

<p align="center">
  <img src="https://raw.githubusercontent.com/aloth/olcli/main/screenshots/demo.gif" alt="olcli demo" width="600">
</p>

## Install (Pick Your Client)

| Client / Ecosystem | Command |
|---|---|
| **AgentSkills / OpenClaw** | `npx skills add aloth/overleaf-skill` |
| **Claude Code (MCP)** | `claude mcp add overleaf -- npx -y --package @aloth/olcli olcli-mcp` |
| **Codex CLI (MCP)** | `codex mcp add overleaf -- npx -y --package @aloth/olcli olcli-mcp` |
| **CLI via Homebrew (macOS/Linux)** | `brew install aloth/tap/olcli` |
| **CLI via npm (Node 22+)** | `npm install -g @aloth/olcli` |

> Looking for native `.claude-plugin/`, `.cursor-plugin/`, and `.codex-plugin/` manifests or full MCP client configs (Claude Desktop, Cursor, Windsurf)? See [aloth/olcli](https://github.com/aloth/olcli) and [docs/MCP.md](https://github.com/aloth/olcli/blob/main/docs/MCP.md).

## What You Can Ask Your AI Agent

Once installed and signed in (`olcli auth --browser` or `OVERLEAF_SESSION`), you can ask your assistant things like:

- *"List my Overleaf projects and show the recent edit history on my conference paper."*
- *"Pull my paper, diff my local edits against Overleaf, and build a marked-up latexdiff PDF for my coauthors."*
- *"Apply a surgical real-time OT edit to `sections/results.tex` without overwriting coauthor changes."*
- *"Check open review comments and list pending tracked changes on `main.tex`."*
- *"Compile the paper on Overleaf and download `main.bbl` and the PDF for arXiv submission."*

Every MCP tool that changes an Overleaf project shows what it will do and waits for your confirmation before writing.

## What's Inside This Repository

- **[`SKILL.md`](SKILL.md)** - Canonical Agent Skill instructions (synced automatically from [aloth/olcli](https://github.com/aloth/olcli) releases).
- **[`references/WORKFLOWS.md`](references/WORKFLOWS.md)** - Practical agent playbooks: safe coauthor editing, compile-fix loops, arXiv packaging, and proxy/timeout troubleshooting.
- **[`references/API.md`](references/API.md)** - Credential precedence, exit codes, compile outputs, and self-hosted configuration reference.
- **[`scripts/install.sh`](scripts/install.sh)** - Helper script to install `olcli` via Homebrew or npm (checking for Node 22+).

## Quick Start (CLI)

```bash
olcli auth --browser                   # One-time sign-in (works with SSO / 2FA)
olcli auth status                      # Verify account and credential source (exits 4 if signed out)
olcli list                             # List Overleaf projects
olcli pull "My Paper"                  # Pull project locally
cd My_Paper && olcli diff              # Compare local changes against live Overleaf
olcli sync --ot                        # Sync changes using real-time collaborative OT edits
olcli pdf -o paper.pdf                 # Compile on Overleaf and download PDF
olcli output bbl -o main.bbl           # Download compiled .bbl for arXiv
```

## Links

- **[Project Website (olcli)](https://aloth.github.io/olcli/)**
- **[olcli on GitHub](https://github.com/aloth/olcli)** (source, MCP server, plugins, issue tracker)
- **[olcli MCP Documentation](https://github.com/aloth/olcli/blob/main/docs/MCP.md)**
- **[olcli on npm](https://www.npmjs.com/package/@aloth/olcli)**
- **[Homebrew Tap](https://github.com/aloth/homebrew-tap)**
- **[AgentSkills Directory](https://www.skills.sh/aloth/overleaf-skill)**

## License

MIT
