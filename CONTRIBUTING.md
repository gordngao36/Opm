# Contributing to OPM

Thanks for your interest in improving OPM! Issues and pull requests are welcome.

## Reporting Issues

When filing a bug report, please include:

- Your OS version and Qoder version
- What you said/did right before the problem (e.g. the trigger word, the tool call)
- The contents of your project's `.project_memory/` folder structure (file list only,
  **do not paste private memory content**)
- Any error output from the OPM server

## Development Setup

The OPM server is part of the `ai-agent-platform` monorepo, built with
[Bun](https://bun.sh):

```
ai-agent-platform/
├── plugins/opm/          # MCP plugin: server.ts + tools/
│   ├── server.ts         # Entry point — lazy init, tool registration
│   └── tools/            # pm_load, pm_write, pm_search, pm_session, ...
├── packages/opm/         # Core memory engine (MemoryManager, SQLite + Markdown storage)
├── packages/core/        # BaseMCPServer, plugin/tool interfaces
└── packages/shared/      # Logger and shared utilities
```

Build the single-file binary:

```bash
cd plugins/opm
bun build server.ts --compile --outfile opm-server.exe
```

After changing the embedded `AGENTS_MD_CONTENT` template in `plugins/opm/tools/pm_load.ts`,
rebuild the binary — the template ships inside the executable.

## Pull Requests

1. Keep changes focused — one feature or fix per PR.
2. Update documentation (README.md, AGENTS.md template) when behavior changes.
3. Test on a fresh project directory: activate with the trigger word, verify
   `.project_memory/` and `AGENTS.md` are created, then verify auto-activation
   on the next conversation.

## Code of Conduct

Be excellent to each other. Keep discussions technical and respectful.
