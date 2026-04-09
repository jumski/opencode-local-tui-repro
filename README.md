# opencode-local-tui-repro

Minimal repro for a plain `opencode` startup failure when loading a local checkout dual-target plugin package with `server` and `.tsx` `tui` entries from the same package root.

## Requirements

- `opencode` `>= 1.3.4` on `PATH`
- `bun` on `PATH`

## Reproduce

```bash
./scripts/reset.sh
./scripts/install.sh
./scripts/run-plain.sh
```

Expected failure signal: the run is capped with `timeout 15`, may stall on `Loading plugins`, and logs may show a garbled `ENOENT` while loading `plugin/src/tui/index.tsx` after the same plugin package is also configured for server loading.

## Control

```bash
./scripts/run-isolated.sh
```

Expected control signal: the same installed plugin loads under the isolated XDG wrapper.

## Current Findings

- `install.sh` now configures the same local plugin package in both `consumer/.opencode/opencode.json` and `consumer/.opencode/tui.json`.
- The plugin package now exports both `./server` and `./tui`, each with a tiny sibling import graph under the same package root.
- In the current captured logs, plain startup still only shows `service=tui.plugin` lines and does not show `service=plugin` loading the server half during initial UI startup.
- That means dual-target package shape alone is not enough to reproduce the original failure during startup, but the repo is now aligned with the next hypothesis and captures that evidence clearly.

## Notes

- `run-plain.sh` uses your normal shell environment.
- `install.sh` writes both `consumer/.opencode/opencode.json` and `consumer/.opencode/tui.json` so plain `opencode` and the TUI runtime both see the same local plugin package.
- `run-isolated.sh` isolates XDG dirs under this repo and pins `OPENCODE_CONFIG_DIR` to `consumer/.opencode`.
- Both startup scripts use `timeout 15` and write logs under `logs/` so they cannot hang forever.
- The repo only writes inside itself, except `run-plain.sh` intentionally runs plain `opencode` with your normal environment.
