#!/bin/bash
# 0DEV 墨客 - 记忆备份脚本
BACKUP_DIR="/Users/yangxiang/.openclaw/workspace-dev/memory/backup"
mkdir -p "$BACKUP_DIR"
timestamp=$(date +%Y%m%d_%H%M%S)
cp "/Users/yangxiang/.openclaw/workspace-dev/MEMORY.md" "$BACKUP_DIR/MEMORY.md.$timestamp" 2>/dev/null
cp "/Users/yangxiang/.openclaw/workspace-dev/MEMORY.md" "$BACKUP_DIR/MEMORY.md.latest" 2>/dev/null
find "$BACKUP_DIR" -name "*.md.*" -mtime +30 -delete 2>/dev/null
echo "[$timestamp] 墨客 memory backed up"
