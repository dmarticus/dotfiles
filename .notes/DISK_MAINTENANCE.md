# Disk space maintenance

From the repository root:

```sh
df -h /System/Volumes/Data
./bin/check-disk-space
./bin/disk-cleanup --dry-run
./bin/disk-cleanup --module homebrew --dry-run
```

`check-disk-space` sends notifications above its thresholds and writes to `~/.notes/disk-monitor.log`. Run `./bin/disk-cleanup --help` for the module list. A full cleanup also attempts to remove Time Machine local snapshots. Review the dry run before selecting a module or using aggressive mode. The cleanup log is `~/.notes/cleanup.log`.

An older installation may have a disk-monitor LaunchAgent at `~/Library/LaunchAgents/com.dylan.disk-monitor.plist`. Review its command and log paths before reusing it.
