# Langflow local setup

Shell scripts that keep a local Langflow instance one command away from Raycast.

**Reviewed 2026-11-27** · 2026-08-20 → 2026-08-20 · 1 commit

- **What it is** — `start.sh`, `stop.sh`, and `raycast-launcher.sh` wrapped around a uv-managed Langflow install.
- **Focus** — Skip repeated server choreography when bouncing between browser and launcher.
- **Learning outcome** — Boot, stop, and upgrade Langflow without recalling ports, tool paths, or log locations.
- **Innovation** — Raycast gets two modes: a static Quicklink to port 7860, or a Script Command that starts the server before opening the browser.
- **Build** — one-day build, 1 commit

## Screenshots / evidence

Executed `langflow --version` on 2026-11-27:

```
/Users/s3nik/.local/share/uv/tools/langflow/lib/python3.12/site-packages/typer/params.py:948: DeprecationWarning: The 'is_flag' and 'flag_value' parameters are not supported by Typer and will be removed entirely in a future release.
  return OptionInfo(
langflow 1.10.1
```

## Run

```bash
./start.sh
./stop.sh
uv tool upgrade langflow
langflow --version
cat /tmp/langflow.log
```

## Details

- First boot fetches models such as spaCy in about 40s; cached boots take about 10s. State lives in `~/.langflow/`.
