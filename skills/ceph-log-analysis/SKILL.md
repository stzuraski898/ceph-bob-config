---
name: ceph-log-analysis
description: Analyze Ceph log files to identify issues, patterns, and performance problems
---

# Ceph Log Analysis

This skill guides systematic analysis of Ceph log files to identify issues, debug problems, and understand system behavior.

## When to Use

- Debugging OSD, MON, MDS, or MGR issues
- Investigating performance problems
- Understanding cluster behavior
- Troubleshooting client issues
- Analyzing slow operations

## Log File Locations

### Default Locations
```bash
# OSD logs
/var/log/ceph/ceph-osd.*.log

# MON logs
/var/log/ceph/ceph-mon.*.log

# MDS logs
/var/log/ceph/ceph-mds.*.log

# MGR logs
/var/log/ceph/ceph-mgr.*.log

# Client logs (if enabled)
/var/log/ceph/ceph-client.*.log
```

### Increasing Log Verbosity

```bash
# Temporarily increase OSD debug level
ceph tell osd.* config set debug_osd 20/20
ceph tell osd.* config set debug_ms 1/1

# For specific subsystems
ceph tell osd.0 config set debug_bluestore 20/20
ceph tell osd.0 config set debug_rocksdb 10/10

# Reset to default
ceph tell osd.* config set debug_osd 1/5
```

## Analysis Workflow

### 1. Initial Assessment

```bash
# Check log file size and rotation
ls -lh /var/log/ceph/

# Check recent entries
tail -100 /var/log/ceph/ceph-osd.0.log

# Check for errors
grep -i error /var/log/ceph/ceph-osd.0.log | tail -50

# Check for warnings
grep -i warn /var/log/ceph/ceph-osd.0.log | tail -50
```

### 2. Time-Based Analysis

```bash
# Extract logs for specific time range
# Format: YYYY-MM-DD HH:MM:SS
awk '/2024-01-15 14:00:00/,/2024-01-15 15:00:00/' /var/log/ceph/ceph-osd.0.log

# Find when issue started
grep -n "first error message" /var/log/ceph/ceph-osd.0.log
```

### 3. Pattern Identification

```bash
# Count error types
grep -i error /var/log/ceph/ceph-osd.0.log | \
  sed 's/.*error: //' | sort | uniq -c | sort -rn

# Find repeated messages
awk '{$1=$2=$3=""; print}' /var/log/ceph/ceph-osd.0.log | \
  sort | uniq -c | sort -rn | head -20

# Track specific operation
grep "pg 1.2a" /var/log/ceph/ceph-osd.0.log
```

## Common Log Patterns

### OSD Logs

**Slow Operations:**
```bash
# Find slow ops
grep "slow request" /var/log/ceph/ceph-osd.*.log

# Analyze slow op details
grep -A 10 "slow request" /var/log/ceph/ceph-osd.0.log
```

**PG Issues:**
```bash
# PG state changes
grep "pg.*state" /var/log/ceph/ceph-osd.0.log

# Peering issues
grep "peering" /var/log/ceph/ceph-osd.0.log

# Recovery operations
grep "recovery" /var/log/ceph/ceph-osd.0.log
```

**BlueStore Issues:**
```bash
# BlueStore errors
grep "bluestore" /var/log/ceph/ceph-osd.0.log | grep -i error

# Allocation issues
grep "bluefs.*enospc\|out of space" /var/log/ceph/ceph-osd.0.log

# RocksDB compaction
grep "rocksdb.*compact" /var/log/ceph/ceph-osd.0.log
```

**Network Issues:**
```bash
# Connection problems
grep "ms_handle_reset\|connection reset" /var/log/ceph/ceph-osd.0.log

# Messenger errors
grep "ms_dispatch" /var/log/ceph/ceph-osd.0.log | grep -i error
```

### MON Logs

**Quorum Issues:**
```bash
# Election events
grep "election\|quorum" /var/log/ceph/ceph-mon.*.log

# Paxos operations
grep "paxos" /var/log/ceph/ceph-mon.*.log | grep -i error
```

**OSD Map Changes:**
```bash
# OSD up/down events
grep "osd\.[0-9]* \(up\|down\)" /var/log/ceph/ceph-mon.*.log

# Crush map changes
grep "crush" /var/log/ceph/ceph-mon.*.log
```

### MDS Logs

**Client Issues:**
```bash
# Client connections
grep "client\.[0-9]*" /var/log/ceph/ceph-mds.*.log

# Cap issues
grep "caps" /var/log/ceph/ceph-mds.*.log | grep -i error
```

**Cache Problems:**
```bash
# Cache pressure
grep "cache.*full\|cache.*pressure" /var/log/ceph/ceph-mds.*.log

# Inode issues
grep "inode" /var/log/ceph/ceph-mds.*.log | grep -i error
```

## Analysis Scripts

### Extract Error Context

```bash
#!/bin/bash
# extract_error_context.sh
# Usage: ./extract_error_context.sh logfile "error pattern"

LOGFILE=$1
PATTERN=$2
CONTEXT=10

grep -n "$PATTERN" "$LOGFILE" | while IFS=: read -r line_num match; do
    echo "=== Error at line $line_num ==="
    sed -n "$((line_num - CONTEXT)),$((line_num + CONTEXT))p" "$LOGFILE"
    echo ""
done
```

### Timeline Analysis

```bash
#!/bin/bash
# timeline.sh - Create timeline of events

LOGFILE=$1

echo "Timeline of significant events:"
grep -E "error|warn|slow|down|up|election" "$LOGFILE" | \
  awk '{print $1, $2, $0}' | \
  sort -k1,2 | \
  head -100
```

### Performance Analysis

```bash
#!/bin/bash
# analyze_slow_ops.sh

LOGFILE=$1

echo "Slow operation statistics:"
grep "slow request" "$LOGFILE" | \
  awk '{
    for(i=1;i<=NF;i++) {
      if($i ~ /[0-9]+\.[0-9]+s/) {
        time=$i;
        gsub(/s/,"",time);
        sum+=time;
        count++;
        if(time>max) max=time;
        if(min=="" || time<min) min=time;
      }
    }
  }
  END {
    print "Count:", count;
    print "Average:", sum/count "s";
    print "Min:", min "s";
    print "Max:", max "s";
  }'
```

## Structured Analysis Report

When analyzing logs, provide a report in this format:

```markdown
## Log Analysis Report

**Time Range**: 2024-01-15 14:00 - 15:00
**Component**: OSD.0
**Log File**: /var/log/ceph/ceph-osd.0.log

### Summary
[Brief overview of findings]

### Key Events Timeline
- 14:05:23 - First slow operation detected
- 14:10:45 - OSD marked down by monitors
- 14:15:12 - OSD restarted
- 14:20:30 - Recovery began

### Error Analysis
**Error Type**: Slow operations
**Count**: 45 occurrences
**Pattern**: All related to PG 1.2a

**Sample Error**:
```
2024-01-15 14:05:23 osd.0 slow request 30.5s
```

### Root Cause
[Identified cause based on log patterns]

### Impact
[What was affected]

### Recommendations
1. [Action item 1]
2. [Action item 2]

### Related Logs
- MON logs show OSD marked down at same time
- Client logs show I/O timeouts
```

## Advanced Techniques

### Correlate Across Components

```bash
# Extract timestamps from multiple logs
for log in /var/log/ceph/ceph-*.log; do
    echo "=== $log ==="
    grep "2024-01-15 14:05" "$log" | head -5
done
```

### Performance Metrics Extraction

```bash
# Extract latency metrics
grep "op_latency" /var/log/ceph/ceph-osd.0.log | \
  awk '{print $NF}' | \
  sort -n | \
  awk '{
    sum+=$1; 
    values[NR]=$1
  } 
  END {
    print "Count:", NR;
    print "Average:", sum/NR;
    print "Median:", values[int(NR/2)];
    print "P95:", values[int(NR*0.95)];
    print "P99:", values[int(NR*0.99)];
  }'
```

### Log Aggregation

```bash
# Combine logs from all OSDs for time period
for i in {0..9}; do
    awk '/2024-01-15 14:00/,/2024-01-15 15:00/' \
        /var/log/ceph/ceph-osd.$i.log
done | sort -k1,2 > combined_osd_logs.txt
```

## Common Issues and Log Signatures

### Issue: OSD Flapping
**Log Pattern**: Repeated "osd.X up" and "osd.X down" messages
**Look For**: Network errors, heartbeat timeouts

### Issue: Slow Requests
**Log Pattern**: "slow request" messages
**Look For**: BlueStore latency, disk issues, network delays

### Issue: PG Stuck
**Log Pattern**: PG state not changing
**Look For**: Peering issues, missing OSDs, incomplete PGs

### Issue: Memory Pressure
**Log Pattern**: "cache full", "trimming cache"
**Look For**: Memory limits, cache size configuration

### Issue: Disk Full
**Log Pattern**: "ENOSPC", "out of space"
**Look For**: BlueFS allocation, RocksDB size

## Tips

- Always check logs on all relevant nodes
- Correlate timestamps across components
- Look for patterns, not just individual errors
- Check both before and after the issue time
- Save relevant log sections for reference
- Use log rotation to manage disk space
- Consider using centralized logging (ELK, Loki)
- Set appropriate debug levels (too verbose = hard to analyze)