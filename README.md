# opencode-local-tui-repro

Minimal repro for a plain `opencode` TUI startup failure when loading a local checkout plugin package with a `.tsx` TUI entry.

## Requirements

- `opencode` `>= 1.3.4` on `PATH`
- `bun` on `PATH`

## Reproduce

```bash
./scripts/reset.sh
./scripts/install.sh
./scripts/run-plain.sh
```

Expected failure signal: the run is capped with `timeout 15`, may stall on `Loading plugins`, and logs may show a garbled `ENOENT` for `plugin/src/tui/index.tsx`.

## Control

```bash
./scripts/run-isolated.sh
```

Expected control signal: the same installed plugin loads under the isolated XDG wrapper.

## Notes

- `run-plain.sh` uses your normal shell environment.
- `run-isolated.sh` isolates XDG dirs under this repo and pins `OPENCODE_CONFIG_DIR` to `consumer/.opencode`.
- Both startup scripts use `timeout 15` and write logs under `logs/` so they cannot hang forever.
- The repo only writes inside itself, except `run-plain.sh` intentionally runs plain `opencode` with your normal environment.
