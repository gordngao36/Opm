# OPM — OpenCode Project Memory

<p align="center">
  <b>Give your AI coding agent a persistent, searchable project memory.</b><br>
  An MCP plugin for Qoder (and other MCP-compatible IDE agents) that remembers
  your decisions, tasks, prompts, and technical evaluations — across sessions, forever.
</p>

<p align="center">
  <a href="#license"><img alt="License" src="https://img.shields.io/badge/License-Apache_2.0-blue.svg"></a>
  <img alt="Platform" src="https://img.shields.io/badge/platform-Windows-lightgrey">
  <img alt="MCP" src="https://img.shields.io/badge/protocol-MCP-green">
  <img alt="Storage" src="https://img.shields.io/badge/storage-SQLite_+_Markdown-orange">
</p>

---

## Why OPM?

AI coding agents are amnesiacs. Every new conversation starts from zero: the agent
doesn't remember why you chose SQLite over PostgreSQL last week, what you already
tried for the OCR pipeline, or which prompts shaped the current architecture.

**OPM fixes that.** It gives any MCP-compatible agent a zero-config, per-project
memory that persists on your own disk:

- **Decisions** — technical choices *and* the comparison/evaluation behind them
- **Tasks** — what was implemented, fixed, or restructured
- **Prompts** — the significant requests that shaped the project
- **Sessions** — model, duration, token usage, and a recap of every work session
- **Architecture** — an auto-generated map of your project structure
- **Timeline** — a chronological view combining git history with recorded decisions

No cloud. No accounts. No token costs for storage. Your memory lives in your
project folder and belongs to you.

## How It Works

```mermaid
graph TB
    A[You: say the trigger word once] --> B[Agent calls pm_load]
    B --> C[OPM creates .project_memory/ in your project]
    C --> D[OPM writes AGENTS.md to project root]
    D --> E[Every future conversation: agent reads AGENTS.md and auto-activates]
    E --> F[Agent records decisions / tasks / prompts as you work]
    F --> G[Search, summarize, timeline — anytime]
```

**Activation model:**

| Project state | Activation |
|---------------|------------|
| Brand-new project | Say the trigger word **once** in the first conversation |
| Activated project (has AGENTS.md) | **Fully automatic** — every conversation, zero prompts |

The trigger word is the Chinese phrase:

```
林荫街码农老高
```

(“Lin Yin Street Coder Lao Gao”). It works regardless of your conversation language —
the agent recognizes the phrase itself.

## Features

- **Lazy initialization** — `.project_memory/` is only created when you activate a
  project, never in the wrong directory
- **Dual persistence** — SQLite for fast queries + human-readable Markdown files you
  can read, edit, and commit to git
- **Auto-bootstrap** — first activation writes an `AGENTS.md` to the project root so
  every future session activates automatically
- **Explicit recording rules** — OPM records meaningful events (choices, evaluations,
  completed work) and skips noise (small talk, failed attempts, clarifying questions)
- **Technology comparison tracking** — when you evaluate options (e.g. specialized
  OCR engine vs. VL model vs. local 35B LLM), the candidates, dimensions, and verdict
  are recorded as a decision with alternatives
- **Session tracking** — start/end of every work session with model, token usage, and
  cost when available
- **Multi-project** — unlimited projects, each with its own independent memory store

## Installation (Qoder, Windows)

1. Download or clone this repository and copy the `opm-dist` folder anywhere
   (e.g. `C:\tools\opm-dist\`).
2. **Close Qoder** if it is running (the installer checks and will ask).
3. Double-click `install.bat`. It writes the MCP configuration automatically —
   no project paths, no manual JSON editing.
4. Reopen Qoder.

To remove OPM, run `uninstall.bat` and choose:

- **Option 1** — remove OPM config only (keep project memories)
- **Option 2** — remove OPM config **and** delete all `.project_memory/` folders

## Quick Start

1. Open any project in Qoder.
2. In your first conversation with the agent, say:

   ```
   林荫街码农老高
   ```

3. That's it. OPM creates `.project_memory/`, writes `AGENTS.md`, loads your project
   context — and from then on activates automatically in every conversation.

## The Eight Tools

| Tool | Purpose | When it runs |
|------|---------|--------------|
| `pm_load` | Load context: architecture, recent tasks, recent decisions | Auto at conversation start (activated projects) or via trigger word |
| `pm_write` | Record a task, decision, or prompt | When something significant happens |
| `pm_search` | Search past memory semantically | When looking for past decisions/work |
| `pm_summary` | Generate an activity recap | At session end or milestones |
| `pm_scan` | Scan project structure, update architecture map | After structural changes |
| `pm_git_search` | Search git history for when/why changes were made | Investigating past changes |
| `pm_session` | Track session start/end with model, tokens, cost | Conversation start / end |
| `pm_timeline` | Chronological project timeline (git + decisions) | At session end |

## What Gets Recorded?

OPM follows explicit, deterministic rules (no vague "important" judgment):

**Recorded**

- Prompts asking to write/modify/debug code, or asking about architecture and design
- Technical decisions and choices — including **technology comparisons/evaluations**
  with candidates and reasons (e.g. OCR engine vs. VL model vs. local 35B LLM)
- Completed tasks: features implemented, bugs fixed, files created/moved/deleted

**Not recorded**

- Greetings, small talk, casual questions
- Clarifying questions back to you
- Failed attempts and intermediate debugging
- Plain file reading/code search (unless it leads to a decision)

## Project Memory Structure

Each project gets an independent `.project_memory/` folder:

```
.project_memory/
├── architecture/    # Auto-generated architecture map
├── decisions/       # Decisions with reasons + alternatives
├── tasks/           # Completed tasks with affected files
├── prompts/         # Significant prompts and responses
├── summaries/       # Session activity recaps
├── sessions/        # Session records (model, tokens, cost)
├── timeline/        # Chronological project history
└── db/              # SQLite database for fast queries
```

Everything is plain text + SQLite on your disk — commit it, back it up, read it,
edit it. It's yours.

## FAQ

**Does OPM consume extra LLM tokens for memory storage?**
No. Storage and retrieval happen locally in the MCP server. The only token usage is
the context the agent loads at activation (a compact summary, not the whole archive).

**Does OPM work with other MCP clients (Cursor, Claude Desktop, OpenCode, etc.)?**
OPM speaks standard MCP over stdio and is tested primarily with Qoder. Other
MCP-compatible clients should work with equivalent configuration; we welcome issue
reports and PRs for other clients.

**Where are memories stored?**
In each project's `.project_memory/` folder. Nothing leaves your machine.

**How do I reset a project's memory?**
Delete the project's `.project_memory/` folder (and optionally the generated
`AGENTS.md`), then activate again with the trigger word.

**Can I edit the memory files by hand?**
Yes — the Markdown files are human-readable and editable. The SQLite database is
used for fast queries and is rebuilt-safe alongside the Markdown source of truth.

## Repository Layout

```
opm-dist/            # Ready-to-run distribution (binary + installers)
├── opm-server.exe   # Compiled MCP server (Bun single-file binary)
├── install.bat      # One-click installer (checks Qoder is closed)
├── uninstall.bat    # Uninstaller with keep/delete memory options
├── setup.ps1        # Config writer (MCP JSON, UTF-8 no BOM)
├── uninstall.ps1    # Uninstall implementation
├── AGENTS.md        # Agent instruction template (auto-generated per project)
├── Install.md       # Detailed installation guide
└── 启动提示语.txt     # Activation trigger word note
```

## About

**OPM Project Memory** is developed and maintained by **成都触及科技有限公司**
(Chengdu Chuji Technology Co., Ltd.).

We provide **Vibe Coding** programming help and training.

- **QQ**: 3626492487

Feel free to reach out for consultation, customization, or training inquiries.
Issues and pull requests are welcome!

## License

Licensed under the [Apache License 2.0](./LICENSE).
