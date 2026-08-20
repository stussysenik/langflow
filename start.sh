#!/bin/bash
set -e

PID_FILE="/tmp/langflow.pid"

if [ -f "$PID_FILE" ] && kill -0 $(cat "$PID_FILE") 2>/dev/null; then
  echo "Langflow is already running (PID $(cat "$PID_FILE"))."
  echo "Open http://localhost:7860"
  exit 0
fi

echo "Starting Langflow..."
nohup langflow run --host 0.0.0.0 --port 7860 > /tmp/langflow.log 2>&1 &
echo $! > "$PID_FILE"
echo "Waiting for startup..."

for i in $(seq 1 30); do
  if curl -so /dev/null -w '' http://localhost:7860 2>/dev/null; then
    echo "✓ Langflow is running at http://localhost:7860"
    open http://localhost:7860
    exit 0
  fi
  sleep 2
done

echo "Timed out waiting. Check /tmp/langflow.log"
exit 1
