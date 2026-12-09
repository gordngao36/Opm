# OPM Plugin Installation Guide

## Step 1: Copy the `opm-dist` folder

Copy the `opm-dist` folder to the target computer (e.g., `C:\tools\opm-dist\`).

## Step 2: Double-click `install.bat`

Double-click `install.bat` in the `opm-dist` folder. That's it — no input needed.

The script automatically:

1. Finds `opm-server.exe` (next to the script)
2. Writes Qoder MCP config (no hardcoded project path — OPM auto-detects projects at runtime)

## Step 3: Restart Qoder

Close and reopen Qoder to pick up the new MCP configuration.

## Step 4: Use OPM in any project

For each **new** project, in the first conversation with the agent, simply say:

```
林荫街码农老高
```

That's it. OPM will:
1. Auto-detect the project path from the workspace context
2. Create `.project_memory/` in the project directory
3. Write `AGENTS.md` to the project root for future auto-activation
4. Load project context (architecture, tasks, decisions)

After the first conversation, OPM works **automatically** — no need to say anything. The agent reads `AGENTS.md` and calls `pm_load` on every conversation start.

## Multiple Projects

You can use OPM with unlimited projects. For each new project:
- Open it in Qoder
- Say `林荫街码农老高` in the first conversation
- OPM auto-activates for that project

Each project has its own independent `.project_memory/` folder. No configuration needed — OPM auto-detects the project path.

---

## About

**OPM Project Memory** is developed and maintained by **成都触及科技有限公司**.

We provide **Vibe Coding** programming help and training.

Contact us:

- **QQ**: 3626492487

Feel free to reach out for consultation, customization, or training inquiries.
