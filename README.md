# Langflow — Local Dev Setup

## Start Langflow

```bash
./start.sh
# Opens at http://localhost:7860
```

## Stop Langflow

```bash
./stop.sh
```

## Maintenance

### Update Langflow

```bash
uv tool upgrade langflow
```

### Check Version

```bash
langflow --version
```

### Logs

```bash
cat /tmp/langflow.log
```

## First-Run Notes

- First boot downloads models (spaCy, etc.) — takes ~40s.
- Subsequent boots are faster (~10s) due to caching.
- Langflow stores data in `~/.langflow/` (DB, config).

## Raycast Integration

### Option A: Quicklink (simplest)

1. Open Raycast → `Create Quicklink`
2. Name: `Langflow`
3. URL: `http://localhost:7860`
4. Only works if server is already running.

### Option B: Script Command (auto-start)

1. Open Raycast → `Extensions` → `+` → `Create Script Command`
2. Set template to `bash`, name `Langflow`
3. Paste contents from `raycast-launcher.sh` into the script
4. Save — now you can launch Langflow from Raycast (starts server + opens browser).
