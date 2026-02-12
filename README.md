# File Compression & Backup System

##  Task Overview

This project demonstrates file compression and automated backup strategies using Linux command-line tools. It covers tar, gzip compression, automated backup scripts, and cron scheduling for regular backups.

##  Learning Objectives

1. Create and manage file archives using tar
2. Compress files using gzip
3. Extract and verify compressed archives
4. Automate backup processes with shell scripts
5. Schedule automated backups using cron
6. Verify backup integrity
7. Implement backup retention policies

##  Project Structure
```
file-compression-backup-task/
├── scripts/
│   ├── backup_script.sh       # Main automated backup script
│   └── verify_backup.sh       # Backup verification script
├── screenshots/
│   ├── 01_directory_structure.png
│   ├── 02_tar_compression.png
│   ├── 03_backup_execution.png
│   ├── 04_backup_log.png
│   ├── 05_cron_schedule.png
│   └── 06_verification.png
├── sample_data/               # Sample files for backup
│   ├── documents/
│   ├── photos/
│   ├── backup_scripts/
│   └── configs/
├── backups_archive/           # Sample backup outputs
│   ├── sample_backup.tar.gz
│   └── sample_backup.log
└── README.md
```

##  Getting Started

### Prerequisites

- Linux/Unix environment (Ubuntu, CentOS, etc.)
- Bash shell
- tar and gzip utilities (pre-installed on most systems)
- Cron daemon for scheduling

### Installation

1. **Clone the repository:**
```bash
git clone https://github.com/YOUR_USERNAME/file-compression-backup-task.git
cd file-compression-backup-task
```

2. **Make scripts executable:**
```bash
chmod +x scripts/*.sh
```

3. **Create backup directory:**
```bash
mkdir -p ~/backups
```

##  Usage Guide

### Manual Backup

Run the backup script manually:
```bash
./scripts/backup_script.sh
```

### Verify Backups

Check backup integrity:
```bash
./scripts/verify_backup.sh
```

### Extract Backup
```bash
# Extract to current directory
tar -xzf ~/backups/backup_YYYYMMDD_HHMMSS.tar.gz

# Extract to specific directory
tar -xzf ~/backups/backup_YYYYMMDD_HHMMSS.tar.gz -C /path/to/restore/
```

### List Backup Contents
```bash
tar -tzf ~/backups/backup_YYYYMMDD_HHMMSS.tar.gz
```

##  Screenshots

### 1. Directory Structure
![Directory Structure](screenshots/01_directory_structure.png)

### 2. Tar Compression
![Tar Compression](screenshots/02_tar_compression.png)

### 3. Backup Execution
![Backup Execution](screenshots/03_backup_execution.png)

### 4. Backup Log
![Backup Log](screenshots/04_backup_log.png)

### 5. Cron Schedule
![Cron Schedule](screenshots/05_cron_schedule.png)

### 6. Backup Verification
![Verification](screenshots/06_verification.png)

##  Key Features

### Backup Script Features

- **Timestamped Backups**: Each backup has unique timestamp
- **Compression**: Uses gzip for space efficiency
- **Logging**: Detailed logs for audit trail
- **Retention Policy**: Keeps only last 5 backups
- **Error Handling**: Checks for success/failure
- **Size Reporting**: Shows backup size in logs

### Verification Script Features

- **Integrity Check**: Tests if archives are valid
- **Content Listing**: Shows what's in the backup
- **Size Analysis**: Reports total backup storage
- **Latest Backup Info**: Highlights most recent backup

##  Configuration

### Modify Backup Source

Edit `scripts/backup_script.sh`:
```bash
SOURCE_DIR="$HOME/backup_demo"  # Change this path
```

### Modify Backup Destination
```bash
BACKUP_DIR="$HOME/backups"      # Change this path
```

### Change Retention Period
```bash
# Keep last 5 backups (change the number)
ls -t backup_*.tar.gz | tail -n +6 | xargs -r rm
```

##  Cron Scheduling

### Set Up Automated Backups
```bash
# Edit crontab
crontab -e
```

Add one of these schedules:
```bash
# Daily at 2:00 AM
0 2 * * * /path/to/scripts/backup_script.sh

# Every 6 hours
0 */6 * * * /path/to/scripts/backup_script.sh

# Weekly on Sunday at midnight
0 0 * * 0 /path/to/scripts/backup_script.sh

# Every weekday at 11 PM
0 23 * * 1-5 /path/to/scripts/backup_script.sh
```

### Cron Format Reference
```
* * * * * command
│ │ │ │ │
│ │ │ │ └─── Day of week (0-7, Sun=0 or 7)
│ │ │ └───── Month (1-12)
│ │ └─────── Day of month (1-31)
│ └───────── Hour (0-23)
└─────────── Minute (0-59)
```

### Verify Cron Job
```bash
# List all cron jobs
crontab -l

# Check cron service
systemctl status cron
```

##  Command Reference

### Tar Commands
```bash
# Create tar archive (no compression)
tar -cvf archive.tar files/

# Create compressed tar.gz
tar -czf archive.tar.gz files/

# Extract tar.gz
tar -xzf archive.tar.gz

# List contents
tar -tzf archive.tar.gz

# Extract to specific directory
tar -xzf archive.tar.gz -C /destination/
```

### Gzip Commands
```bash
# Compress file (removes original)
gzip file.txt

# Compress keeping original
gzip -k file.txt

# Decompress
gzip -d file.txt.gz
# or
gunzip file.txt.gz

# View compression ratio
gzip -l file.txt.gz
```

### Tar Options Explained

- `c` - Create archive
- `x` - Extract archive
- `t` - List contents
- `v` - Verbose output
- `f` - Specify filename
- `z` - Compress with gzip
- `j` - Compress with bzip2
- `C` - Change to directory

##  Sample Output
```
======================================
Starting backup process
======================================
[2026-02-09 14:30:15] Creating backup: backup_20260209_143015.tar.gz
[2026-02-09 14:30:16] ✓ Backup created successfully
[2026-02-09 14:30:16] ✓ Backup size: 4.2K
[2026-02-09 14:30:16] ✓ Location: /root/backups/backup_20260209_143015.tar.gz
[2026-02-09 14:30:16] Cleaning old backups...
[2026-02-09 14:30:16] ✓ Kept 3 most recent backups
======================================
Backup completed successfully!
======================================
```

##  Backup Verification Output
```
======================================
BACKUP VERIFICATION REPORT
======================================

Available Backups:
====================
-rw-r--r-- 1 root root 4.2K Feb  9 14:30 backup_20260209_143015.tar.gz
-rw-r--r-- 1 root root 4.1K Feb  9 14:25 backup_20260209_142520.tar.gz

Total Backups: 2
Total Size: 8.3K

Latest Backup Details:
=======================
File: backup_20260209_143015.tar.gz
Size: 4.2K

Testing backup integrity...
✓ Backup integrity: PASSED
```

##  Concepts Demonstrated

- ✅ File archiving with tar
- ✅ File compression with gzip
- ✅ Extraction and decompression
- ✅ Automated backup scripts
- ✅ Cron job scheduling
- ✅ Backup verification and integrity checks
- ✅ Retention policies
- ✅ Logging and monitoring
- ✅ Error handling
- ✅ Shell script best practices

##  Best Practices

1. **Regular Testing**: Always test your backups by extracting them
2. **Offsite Storage**: Store backups in multiple locations
3. **Encryption**: Consider encrypting sensitive backups
4. **Monitoring**: Regularly check backup logs
5. **Documentation**: Keep backup procedures documented
6. **Retention**: Balance storage costs with recovery needs
7. **Verification**: Always verify backup integrity

##  Troubleshooting

### Backup Script Fails
```bash
# Check permissions
ls -l scripts/backup_script.sh

# Check disk space
df -h

# Check log for errors
cat ~/backups/backup.log
```

### Cron Job Not Running
```bash
# Check cron service
systemctl status cron

# Check cron logs
grep CRON /var/log/syslog

# Verify crontab syntax
crontab -l
```

### Cannot Extract Archive
```bash
# Test archive integrity
tar -tzf backup.tar.gz

# Check file permissions
ls -l backup.tar.gz
```

##  Learning Resources

- [GNU Tar Manual](https://www.gnu.org/software/tar/manual/)
- [Gzip Documentation](https://www.gzip.org/)
- [Cron Tutorial](https://crontab.guru/)
- [Linux Backup Strategies](https://www.linux.com/training-tutorials/how-do-linux-backups/)

##  Contributing

Feel free to fork this repository and submit pull requests for improvements!

##  License

This project is open source and available under the MIT License.

## Author

**Your Name**
- GitHub: [@YOUR_USERNAME](https://github.com/YOUR_USERNAME)
- Date: February 9, 2026

##  Acknowledgments

- Task reference: File Compression & Backup - DevOps Training
- Tools: tar, gzip, cron, bash

---

**Note:** This is a learning project demonstrating file compression and backup automation for DevOps practices.
