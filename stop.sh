#!/bin/bash

PID_FILE="/tmp/langflow.pid"

if [ -f "$PID_FILE" ]; then
  PID=$(cat "$PID_FILE")
  kill "$PID" 2>/dev/null && echo "Stopped Langflow (PID $PID)" || echo "Process $PID not found."
  rm -f "$PID_FILE"
else
  pkill -f "langflow run" 2>/dev/null && echo "Stopped Langflow" || echo "No Langflow process found."
fi
