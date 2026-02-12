#!/bin/bash
#
# Backup Verification Script
#

BACKUP_DIR="$HOME/backups"

echo "======================================"
echo "BACKUP VERIFICATION REPORT"
echo "======================================"
echo ""

# List all backups
echo "Available Backups:"
echo "===================="
ls -lh $BACKUP_DIR/backup_*.tar.gz 2>/dev/null

echo ""
echo "Total Backups: $(ls -1 $BACKUP_DIR/backup_*.tar.gz 2>/dev/null | wc -l)"
echo "Total Size: $(du -sh $BACKUP_DIR 2>/dev/null | cut -f1)"
echo ""

# Check latest backup
LATEST_BACKUP=$(ls -t $BACKUP_DIR/backup_*.tar.gz 2>/dev/null | head -1)

if [ -f "$LATEST_BACKUP" ]; then
    echo "Latest Backup Details:"
    echo "======================="
    echo "File: $(basename $LATEST_BACKUP)"
    echo "Size: $(du -h $LATEST_BACKUP | cut -f1)"
    echo ""
    
    # Test backup integrity
    echo "Testing backup integrity..."
    if tar -tzf $LATEST_BACKUP > /dev/null 2>&1; then
        echo "✓ Backup integrity: PASSED"
        echo ""
        echo "Backup Contents Preview:"
        echo "========================"
        tar -tzf $LATEST_BACKUP | head -15
    else
        echo "✗ Backup integrity: FAILED"
    fi
else
    echo "No backups found!"
fi

echo ""
echo "======================================"
