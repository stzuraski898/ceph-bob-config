---
name: ceph-bug-triage
description: Systematically triage Ceph bug reports to determine severity, priority, and next actions
---

# Ceph Bug Triage

This skill guides systematic triage of Ceph bug reports to assess severity, determine priority, and identify next steps.

## When to Use

- New bug reports in tracker
- Community bug reports
- Production incidents
- Test failures
- Performance regressions

## Triage Process

### 1. Initial Assessment

**Gather Information:**
- Bug report description
- Ceph version and component
- Reproduction steps
- Environment details
- Logs and error messages
- Impact on users

**Questions to Ask:**
- Can the issue be reproduced?
- Is this a regression?
- How many users are affected?
- Is there a workaround?
- What is the data loss risk?

### 2. Severity Classification

**Critical (Blocker)**
- Data loss or corruption
- Cluster completely unavailable
- Security vulnerability
- Affects all users
- No workaround available

**High**
- Major functionality broken
- Significant performance degradation
- Affects many users
- Difficult workaround
- Upgrade blocker

**Medium**
- Feature partially broken
- Moderate performance impact
- Affects some users
- Workaround available
- Minor upgrade issue

**Low**
- Minor inconvenience
- Cosmetic issues
- Affects few users
- Easy workaround
- Documentation issues

### 3. Component Identification

**OSD Components:**
- BlueStore/FileStore
- PG management
- Recovery/backfill
- Scrubbing
- Messenger

**MON Components:**
- Paxos/quorum
- OSD map management
- Pool operations
- Authentication

**MDS Components:**
- CephFS operations
- Cache management
- Client caps
- Journal

**RGW Components:**
- S3/Swift API
- Multisite
- Bucket operations
- Object lifecycle

**Common/Infrastructure:**
- Build system
- Configuration
- Logging
- Monitoring

### 4. Reproduction Verification

**Check if Reproducible:**
```bash
# Try to reproduce locally
# Document exact steps
# Note any differences from report

# Check if already fixed
git log --all --grep="issue description"

# Search for similar issues
# Check tracker for duplicates
```

**Reproduction Checklist:**
- [ ] Exact Ceph version identified
- [ ] Environment details documented
- [ ] Reproduction steps clear
- [ ] Expected vs actual behavior noted
- [ ] Logs collected
- [ ] Configuration reviewed

### 5. Impact Analysis

**User Impact:**
- Number of affected users
- Severity of impact
- Frequency of occurrence
- Workaround availability

**System Impact:**
- Data integrity risk
- Availability impact
- Performance degradation
- Resource consumption

**Business Impact:**
- Production vs development
- Customer-facing vs internal
- SLA implications
- Upgrade blockers

### 6. Root Cause Investigation

**Initial Analysis:**
```bash
# Check recent changes
git log --since="2.weeks.ago" -- path/to/component/

# Search for related issues
grep -r "error message" src/

# Review relevant code
# Check for recent refactoring
```

**Common Patterns:**
- Race conditions
- Resource leaks
- Configuration issues
- Upgrade problems
- Environmental factors

### 7. Priority Assignment

**P0 (Immediate)**
- Critical severity
- Data loss risk
- Security issue
- Widespread impact
- No workaround

**P1 (High)**
- High severity
- Significant user impact
- Upgrade blocker
- Difficult workaround

**P2 (Medium)**
- Medium severity
- Moderate impact
- Workaround available
- Affects subset of users

**P3 (Low)**
- Low severity
- Minor impact
- Easy workaround
- Few users affected

**P4 (Backlog)**
- Enhancement request
- Nice to have
- Minimal impact
- Future consideration

### 8. Assignment and Next Steps

**Determine Owner:**
- Component maintainer
- Recent code author
- Subject matter expert
- Community volunteer

**Next Actions:**
- Needs more information
- Needs reproduction
- Needs investigation
- Ready for fix
- Needs design discussion
- Duplicate (link to original)
- Won't fix (explain why)

## Triage Report Template

```markdown
## Bug Triage Report

**Tracker**: #12345
**Component**: OSD/BlueStore
**Version**: 17.2.5
**Reporter**: user@example.com

### Summary
[One-line description]

### Severity Assessment
**Severity**: High
**Rationale**: Causes OSD crashes under specific workload

### Impact Analysis
**User Impact**: Affects users with large objects (>100MB)
**Frequency**: Reproducible on every large write
**Workaround**: Limit object size to 50MB

### Reproduction Status
- [x] Reproducible locally
- [x] Steps documented
- [x] Logs collected
- [ ] Minimal test case created

### Root Cause Hypothesis
Likely buffer overflow in BlueStore::_do_write() when handling
large objects. Recent refactoring in commit abc123 may have
introduced the issue.

### Priority
**Priority**: P1
**Rationale**: High severity, reproducible, affects production users

### Recommended Actions
1. Assign to BlueStore maintainer
2. Create minimal reproduction test
3. Add to next sprint
4. Consider backport to stable releases

### Related Issues
- Similar to #11234 (fixed in v16.2.10)
- May be related to #12000

### Additional Notes
- Affects only BlueStore, not FileStore
- Only occurs with compression enabled
- Workaround documented in tracker
```

## Triage Checklist

### Information Gathering
- [ ] Ceph version identified
- [ ] Component identified
- [ ] Environment details collected
- [ ] Logs reviewed
- [ ] Configuration checked
- [ ] Reproduction steps documented

### Analysis
- [ ] Severity assessed
- [ ] Impact analyzed
- [ ] Priority assigned
- [ ] Component owner identified
- [ ] Related issues searched
- [ ] Recent changes reviewed

### Documentation
- [ ] Triage notes added to tracker
- [ ] Labels applied
- [ ] Milestone set (if applicable)
- [ ] Assignee set
- [ ] Next actions documented

### Communication
- [ ] Reporter acknowledged
- [ ] Questions asked (if needed)
- [ ] Workaround provided (if available)
- [ ] Team notified (if critical)

## Common Triage Scenarios

### Scenario 1: Data Corruption Report

**Immediate Actions:**
1. Mark as Critical severity
2. Assign P0 priority
3. Notify component maintainer immediately
4. Request detailed logs and configuration
5. Attempt reproduction
6. Consider emergency release if confirmed

### Scenario 2: Performance Regression

**Actions:**
1. Identify when regression started
2. Bisect to find problematic commit
3. Measure performance impact
4. Assess user impact
5. Determine if workaround exists
6. Assign appropriate priority

### Scenario 3: Upgrade Failure

**Actions:**
1. Identify upgrade path (from → to)
2. Check for known upgrade issues
3. Review upgrade logs
4. Verify upgrade procedure followed
5. Determine if data migration issue
6. Provide rollback guidance if needed

### Scenario 4: Intermittent Issue

**Actions:**
1. Request detailed reproduction steps
2. Ask for logs covering multiple occurrences
3. Look for patterns (time, load, configuration)
4. Check for race conditions
5. May need extended monitoring
6. Consider adding debug logging

### Scenario 5: Configuration Issue

**Actions:**
1. Review configuration settings
2. Check against documentation
3. Verify compatibility
4. Test with default configuration
5. May be documentation issue
6. Provide correct configuration

## Triage Metrics

Track these metrics for process improvement:
- Time to first response
- Time to triage completion
- Accuracy of severity assessment
- Accuracy of priority assignment
- Duplicate rate
- False positive rate

## Tips

- Respond quickly to show engagement
- Ask clarifying questions early
- Don't guess - mark "needs info" if unclear
- Link to related issues
- Document workarounds prominently
- Update tracker regularly
- Communicate with reporter
- Escalate critical issues immediately
- Review triage decisions periodically
- Learn from past triage mistakes

## Resources

- Ceph Tracker: https://tracker.ceph.com
- Component Maintainers: MAINTAINERS file
- Triage Guidelines: docs/dev/triage.rst
- Severity Definitions: docs/dev/severity.rst
- Community: ceph-devel mailing list

## Escalation Path

**Critical Issues:**
1. Notify component maintainer
2. Post to ceph-devel
3. Escalate to tech lead
4. Consider emergency meeting

**Unclear Issues:**
1. Ask for more information
2. Consult component expert
3. Discuss in team meeting
4. Mark "needs triage" if stuck