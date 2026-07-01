---
name: ceph-core-dump-analysis
description: Analyze Ceph core dumps to identify crash causes, extract stack traces, and suggest fixes
---

# Ceph Core Dump Analysis

This skill guides the analysis of Ceph core dumps to identify crash causes and suggest fixes.

## When to Use

- When a Ceph daemon (OSD, MON, MDS, MGR) crashes
- When investigating production incidents
- When reproducing and debugging crashes
- When analyzing crash patterns

## Prerequisites

- Core dump file available
- Debug symbols installed (`ceph-debuginfo` package)
- GDB installed
- Access to the Ceph source code

## Analysis Steps

### 1. Initial Core Dump Inspection

```bash
# Get basic info about the core dump
file core.12345

# Check what binary created it
readelf -n core.12345 | grep "Core was generated"

# Identify the Ceph daemon
strings core.12345 | grep -E "ceph-(osd|mon|mds|mgr)"
```

### 2. Load Core Dump in GDB

```bash
# For OSD
gdb /usr/bin/ceph-osd core.12345

# For MON
gdb /usr/bin/ceph-mon core.12345

# For MDS
gdb /usr/bin/ceph-mds core.12345

# For MGR
gdb /usr/bin/ceph-mgr core.12345
```

### 3. Extract Stack Trace

In GDB:
```gdb
# Get backtrace of all threads
thread apply all bt

# Get detailed backtrace with local variables
thread apply all bt full

# Switch to crashing thread (usually thread 1)
thread 1

# Get detailed backtrace
bt full

# Print specific variables
print variable_name

# Examine memory
x/10x address
```

### 4. Analyze Common Crash Patterns

**Segmentation Fault:**
- Check for null pointer dereferences
- Look for buffer overflows
- Verify object lifecycle (use-after-free)

**Assertion Failures:**
- Read the assertion message
- Check the condition that failed
- Trace back to why the condition was violated

**Deadlocks:**
- Use `thread apply all bt` to see all threads
- Look for threads waiting on locks
- Identify lock acquisition order

**Memory Corruption:**
- Check for double-free
- Look for buffer overruns
- Verify smart pointer usage

### 5. Extract Key Information

From the backtrace, identify:
1. **Crash location**: File and line number
2. **Function call chain**: How we got there
3. **Variable values**: State at crash time
4. **Thread context**: Which thread crashed
5. **Lock state**: Any locks held

### 6. Search for Similar Issues

```bash
# Search Ceph tracker for similar crashes
# Look at the function names from backtrace
# Example: if crash in BlueStore::_do_write

# Search source code for related issues
cd /path/to/ceph
git log --all --grep="function_name"
git log --all -- path/to/file.cc

# Check recent changes to the crashing code
git log -p -- src/os/bluestore/BlueStore.cc
```

### 7. Reproduce the Crash

Based on the analysis:
1. Identify the conditions that led to the crash
2. Create a minimal test case
3. Add logging around the crash point
4. Run under valgrind or AddressSanitizer

```bash
# Run with AddressSanitizer
ASAN_OPTIONS=abort_on_error=1 ceph-osd ...

# Run with valgrind
valgrind --leak-check=full --track-origins=yes ceph-osd ...
```

### 8. Generate Report

Create a report with:
- **Summary**: One-line description of the crash
- **Backtrace**: Full stack trace
- **Analysis**: What went wrong
- **Root cause**: Why it happened
- **Reproduction**: Steps to reproduce
- **Fix suggestion**: Proposed solution
- **Related issues**: Links to similar bugs

## Common Ceph Crash Patterns

### OSD Crashes

**BlueStore crashes:**
- Check for disk corruption
- Verify RocksDB state
- Look for allocation issues

**PG-related crashes:**
- Check PG state transitions
- Verify peering logic
- Look for recovery issues

**Messenger crashes:**
- Check network state
- Verify message handling
- Look for connection issues

### MON Crashes

**Paxos-related:**
- Check quorum state
- Verify proposal handling
- Look for election issues

**Store-related:**
- Check RocksDB state
- Verify transaction handling

### MDS Crashes

**Cache management:**
- Check inode cache state
- Verify cap handling
- Look for memory pressure

**Journal-related:**
- Check journal state
- Verify replay logic

## Output Format

Provide analysis in this format:

```markdown
## Core Dump Analysis

**Daemon**: ceph-osd
**Version**: 17.2.5
**Crash Time**: 2024-01-15 14:23:45

### Stack Trace
```
[Include relevant backtrace]
```

### Analysis
[Explain what happened]

### Root Cause
[Identify the underlying issue]

### Reproduction Steps
1. [Step 1]
2. [Step 2]

### Suggested Fix
[Propose solution with code references]

### Related Issues
- Tracker #12345
- Similar crash in v16.2.10
```

## Tips

- Always check for recent code changes in the crash area
- Look for similar crashes in the tracker
- Consider the Ceph version and known issues
- Check if debug symbols are properly installed
- Save the core dump for future reference
- Document the analysis for the team

## Example GDB Session

```gdb
(gdb) bt
#0  0x00007f8b9c4a1234 in BlueStore::_do_write() at src/os/bluestore/BlueStore.cc:1234
#1  0x00007f8b9c4a5678 in BlueStore::_txc_add_transaction() at src/os/bluestore/BlueStore.cc:5678
#2  0x00007f8b9c4a9abc in BlueStore::queue_transactions() at src/os/bluestore/BlueStore.cc:9012

(gdb) frame 0
(gdb) print this
(gdb) print *this
(gdb) info locals
(gdb) info args