---
name: ceph-code-analysis
description: Systematically analyze Ceph code for understanding, refactoring, or identifying issues
---

# Ceph Code Analysis

This skill guides systematic analysis of Ceph source code for understanding architecture, identifying issues, planning refactoring, or reviewing changes.

## When to Use

- Understanding new code areas
- Planning refactoring
- Code review
- Performance optimization
- Security audit
- Debugging complex issues
- Onboarding to Ceph development

## Analysis Approaches

### 1. Top-Down Analysis (Architecture First)

**Start with high-level structure:**
```bash
# Understand component organization
ls -la src/
ls -la src/osd/
ls -la src/mon/

# Read component README
cat src/osd/README
cat src/mon/README

# Review main entry points
# For OSD:
less src/ceph_osd.cc
# For MON:
less src/ceph_mon.cc
```

**Identify key classes:**
```bash
# List main classes
grep -r "^class.*{" src/osd/ | head -20

# Find class definitions
grep -r "class OSD" src/osd/
grep -r "class PG" src/osd/
```

**Understand relationships:**
- Inheritance hierarchies
- Composition patterns
- Dependencies between components
- Message passing patterns

### 2. Bottom-Up Analysis (Function First)

**Start with specific function:**
```bash
# Find function definition
grep -rn "void OSD::handle_osd_map" src/

# Find all callers
grep -rn "handle_osd_map" src/

# Trace call chain
# Use cscope or ctags for navigation
```

**Analyze function:**
- Input parameters
- Return values
- Side effects
- Error handling
- Locking/threading
- Performance characteristics

### 3. Data Flow Analysis

**Track data structures:**
```bash
# Find structure definition
grep -rn "struct pg_info_t" src/

# Find all uses
grep -rn "pg_info_t" src/

# Understand lifecycle
# - Where created
# - How modified
# - When destroyed
```

**Follow data transformations:**
- Input → Processing → Output
- Serialization/deserialization
- Network transmission
- Persistence

### 4. Control Flow Analysis

**Understand state machines:**
```bash
# Find state definitions
grep -rn "enum.*State" src/osd/PG.h

# Find state transitions
grep -rn "state.*=" src/osd/PG.cc
```

**Trace execution paths:**
- Normal path
- Error paths
- Edge cases
- Async operations

## Code Reading Techniques

### Using grep Effectively

```bash
# Find class definition
grep -rn "^class OSD" src/

# Find method implementations
grep -rn "OSD::handle_osd_map" src/

# Find all TODO comments
grep -rn "TODO\|FIXME\|XXX" src/osd/

# Find error handling
grep -rn "return -E" src/osd/

# Find locking
grep -rn "lock\|mutex\|Mutex" src/osd/PG.cc
```

### Using git for Context

```bash
# See when code was added
git log -p -- src/osd/PG.cc

# Find who wrote specific code
git blame src/osd/PG.cc

# See commit that introduced function
git log -S "handle_osd_map" -- src/osd/

# Find related changes
git log --all --grep="PG recovery"
```

### Using cscope/ctags

```bash
# Generate cscope database
cscope -R -b

# Or use ctags
ctags -R src/

# In vim:
# :cs find g function_name  (find definition)
# :cs find c function_name  (find callers)
# :cs find s symbol_name    (find symbol)
```

## Analysis Patterns

### Pattern 1: Understanding a Component

**Steps:**
1. Read component README/documentation
2. Identify main classes
3. Understand class relationships
4. Read key method implementations
5. Trace important workflows
6. Review tests for examples

**Example: Understanding PG (Placement Group)**

```bash
# 1. Documentation
cat src/osd/PG.h  # Read class comments

# 2. Main class
grep "^class PG" src/osd/PG.h

# 3. Key methods
grep "void PG::" src/osd/PG.cc | head -20

# 4. State machine
grep "enum.*State" src/osd/PG.h

# 5. Important workflows
grep -A 20 "void PG::activate" src/osd/PG.cc

# 6. Tests
ls src/test/osd/TestPG*
```

### Pattern 2: Tracing a Bug

**Steps:**
1. Start from error message or symptom
2. Find where error is generated
3. Trace back through call stack
4. Identify root cause
5. Verify with logs/debugging

**Example: Tracing OSD Crash**

```bash
# 1. Find error in logs
grep "assertion failed" /var/log/ceph/ceph-osd.0.log

# 2. Find assertion in code
grep -rn "assert(condition)" src/osd/

# 3. Understand context
# Read surrounding code
# Check when condition should be true

# 4. Find what violates condition
# Trace back to see how we got invalid state

# 5. Verify hypothesis
# Add logging
# Reproduce issue
```

### Pattern 3: Performance Analysis

**Steps:**
1. Identify hot paths (profiling)
2. Analyze algorithmic complexity
3. Look for inefficiencies
4. Check for unnecessary work
5. Review locking/contention

**Example: Analyzing Slow Operations**

```bash
# 1. Find slow operation code
grep -rn "slow request" src/osd/

# 2. Trace operation path
# Follow from request receipt to completion

# 3. Look for bottlenecks
# - Disk I/O
# - Network I/O
# - Lock contention
# - CPU-intensive operations

# 4. Check for optimizations
# - Caching
# - Batching
# - Async operations
# - Lock-free structures
```

### Pattern 4: Security Review

**Steps:**
1. Identify trust boundaries
2. Check input validation
3. Review authentication/authorization
4. Look for injection vulnerabilities
5. Check for information leaks

**Example: Reviewing RGW API Handler**

```bash
# 1. Find API handler
grep -rn "class RGWHandler" src/rgw/

# 2. Check input validation
grep -A 10 "get_params" src/rgw/rgw_rest_s3.cc

# 3. Check authorization
grep -rn "verify_permission" src/rgw/

# 4. Look for SQL/command injection
grep -rn "system\|exec\|popen" src/rgw/

# 5. Check for sensitive data logging
grep -rn "dout.*password\|dout.*secret" src/rgw/
```

## Code Quality Checks

### Complexity Analysis

```bash
# Find long functions (>100 lines)
awk '/^[a-zA-Z].*::.*{/{p=1; file=FILENAME; line=NR} 
     p && /^}$/{if(NR-line>100) print file":"line" "NR-line" lines"; p=0}' 
     src/osd/*.cc

# Find deep nesting (>4 levels)
grep -n "        if\|        for\|        while" src/osd/*.cc

# Find large files (>2000 lines)
wc -l src/osd/*.cc | sort -rn | head -10
```

### Code Smells

**Look for:**
- Duplicated code
- Long parameter lists
- Large classes
- Long methods
- Deep nesting
- Magic numbers
- Global state
- Tight coupling

```bash
# Find magic numbers
grep -rn "[^a-zA-Z_][0-9][0-9][0-9]" src/osd/ | grep -v "://"

# Find global variables
grep -rn "^[a-zA-Z_].*;" src/osd/*.cc | grep -v "static"

# Find long parameter lists
grep -rn "([^)]*,[^)]*,[^)]*,[^)]*,[^)]*," src/osd/
```

### Memory Safety

```bash
# Find raw pointers
grep -rn "new \|delete " src/osd/

# Check for smart pointer usage
grep -rn "unique_ptr\|shared_ptr" src/osd/

# Find manual memory management
grep -rn "malloc\|free\|realloc" src/

# Check for buffer operations
grep -rn "memcpy\|strcpy\|strcat" src/
```

### Thread Safety

```bash
# Find shared state
grep -rn "static.*=" src/osd/

# Check locking
grep -rn "Mutex\|RWLock\|lock()" src/osd/

# Look for race conditions
grep -rn "TODO.*race\|FIXME.*race" src/

# Find atomic operations
grep -rn "atomic\|ceph_atomic" src/osd/
```

## Documentation Analysis

### Code Comments

```bash
# Find undocumented functions
grep -rn "^  void\|^  int" src/osd/PG.h | 
  grep -v "//"

# Find TODO/FIXME
grep -rn "TODO\|FIXME\|XXX\|HACK" src/osd/

# Check comment quality
# - Are they up to date?
# - Do they explain why, not what?
# - Are they clear and concise?
```

### API Documentation

```bash
# Check for Doxygen comments
grep -rn "///" src/osd/PG.h
grep -rn "/\*\*" src/osd/PG.h

# Verify parameter documentation
grep -A 5 "@param" src/osd/PG.h

# Check return value documentation
grep -A 2 "@return" src/osd/PG.h
```

## Analysis Tools

### Static Analysis

```bash
# cppcheck
cppcheck --enable=all src/osd/

# clang-tidy
clang-tidy src/osd/OSD.cc -- -Isrc/include

# scan-build
scan-build make
```

### Dynamic Analysis

```bash
# Valgrind
valgrind --leak-check=full ./bin/ceph-osd

# AddressSanitizer
ASAN_OPTIONS=detect_leaks=1 ./bin/ceph-osd

# ThreadSanitizer
TSAN_OPTIONS=... ./bin/ceph-osd
```

### Profiling

```bash
# perf
perf record -g ./bin/ceph-osd
perf report

# gprof
gprof ./bin/ceph-osd gmon.out

# Flame graphs
perf script | stackcollapse-perf.pl | flamegraph.pl > flame.svg
```

## Analysis Report Template

```markdown
## Code Analysis Report

**Component**: OSD/PG
**Files Analyzed**: src/osd/PG.{h,cc}
**Date**: 2024-01-15
**Analyst**: Your Name

### Summary
[Brief overview of findings]

### Architecture
[High-level structure and design patterns]

### Key Findings

#### Strengths
- Well-structured state machine
- Good error handling
- Comprehensive logging

#### Issues
1. **Performance**: O(n²) algorithm in recovery path
2. **Complexity**: activate() method is 500 lines
3. **Thread Safety**: Potential race in pg_stat update

#### Recommendations
1. Refactor activate() into smaller methods
2. Optimize recovery algorithm
3. Add lock around pg_stat access

### Code Quality Metrics
- Lines of code: 5,234
- Cyclomatic complexity: Average 15
- Test coverage: 67%

### Security Considerations
- Input validation: Good
- Authorization checks: Present
- No obvious vulnerabilities found

### Next Steps
1. Create tickets for identified issues
2. Discuss refactoring approach with team
3. Add missing tests
```

## Tips

- Start with high-level understanding
- Use multiple analysis approaches
- Take notes as you read
- Draw diagrams for complex flows
- Run the code to see it in action
- Read tests for usage examples
- Ask questions in code reviews
- Document your findings
- Share knowledge with team
- Revisit analysis periodically