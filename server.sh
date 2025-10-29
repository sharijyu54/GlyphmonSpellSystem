#!/bin/bash

# ===============================================
# serve.sh — Python HTTP server launcher
# Usage: ./serve.sh [port] [directory]
# ===============================================

PORT=${1:-8000}
DIR=${2:-.}

echo "--------------------------------------------"
echo "📂 Serving directory: $(realpath "$DIR")"
echo "🌐 URL: http://localhost:$PORT"
echo "--------------------------------------------"

# Detect Python command
if command -v python &> /dev/null; then
    PYTHON_CMD="python"
else
    echo "❌ Python not found. Please install Python."
    exit 1
fi

# cd "$DIR" || exit

# 自動でブラウザを開く（mac/linux/windows対応）
URL="http://localhost:$PORT/public/index.html"
if command -v xdg-open &> /dev/null; then
    xdg-open "$URL" >/dev/null 2>&1 &
elif command -v open &> /dev/null; then
    open "$URL" >/dev/null 2>&1 &
elif command -v start &> /dev/null; then
    start "$URL" >/dev/null 2>&1 &
fi

# フォアグラウンドでブロック（ここで止まるのが正常）
$PYTHON_CMD -m http.server "$PORT"