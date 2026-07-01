# Agent Engineering Workflow Guide

This guide documents the agent engineering workflow for the Ceph project, incorporating learnings from Kun Chen's video on effective AI-assisted development.

## Overview

This workflow transforms how we work with AI agents from micromanaging individual steps to orchestrating agents as skilled crewmates. The key is proper onboarding through memory files, skills, and establishing efficient feedback loops.

## Core Components

### 1. Memory Files

Memory files provide context and preferences to agents:

- **Global Memory** ([`.roo/memory.md`](.roo/memory.md)) - Personal preferences that apply across all projects
- **Project Memory** ([`.roo/agents.md`](.roo/agents.md)) - Ceph-specific context, conventions, and learnings
- **Opinions** ([`.roo/opinions.md`](.roo/opinions.md)) - Technical decision-making principles

### 2. Skills System

Skills are reusable instructions that teach agents specific tasks using progressive disclosure:

- Only skill descriptions load initially (minimal token usage)
- Full instructions load only when the skill is actually used
- Managed via `npx skills` CLI
- Custom skills stored in [`.roo/skills/`](.roo/skills/)

### 3. Workflow Phases

#### Phase 1: Planning (Beginning)
- Use voice input for efficiency (3x faster than typing)
- Leverage interactive artifacts for visual planning
- Make decisions on approach before implementation
- Clarify requirements and acceptance criteria

#### Phase 2: Implementation (Middle)
- Agent works autonomously with minimal interruption
- Use isolated worktrees for parallel work
- Fresh context windows prevent context rot
- Deterministic harnesses for long-running tasks

#### Phase 3: Validation (End)
- Automated validation pipeline
- End-to-end testing over unit tests
- Evidence-based verification
- Risk assessment for review prioritization

## Key Principles

### 1. Agent Ergonomics Matter

Tools for agents should be designed as deliberately as human UIs:
- Token-efficient output formats
- Fast, reliable operations
- Easy composition and chaining
- Purpose-built CLIs over generic APIs

### 2. Progressive Disclosure

Don't load everything into context upfront:
- Use skills for conditional information
- Load context only when needed
- Keep system prompts minimal
- Extract learnings into memory files over time

### 3. Isolation and Fresh Context

Prevent context pollution:
- Use git worktrees for parallel work
- Fresh context windows for new tasks
- Explicit review and fix phases
- Avoid very large context windows with stale info

### 4. Evidence Over Assumptions

Verify agent work systematically:
- Require tests and evidence
- End-to-end validation preferred
- Record evidence (screenshots, logs, videos)
- Review summaries and risks, not every line

### 5. Human Accountability

Humans remain accountable for AI-assisted work:
- Humans choose goals and approve outputs
- AI is a tool, not a co-author
- Review generated tests carefully
- Maintain clear ownership

## Practical Workflows

### Starting a New Task

```bash
# 1. Create isolated workspace
treehouse  # or git worktree add

# 2. Launch agent with voice input
# Speak your requirements clearly

# 3. Use lavish for planning complex features
# Agent will create interactive artifacts for discussion

# 4. Approve plan and let agent implement
```

### Parallel Work

```bash
# Terminal 1: Long-running optimization
goodnight-have-fun "Improve test coverage in src/osd/"

# Terminal 2: Feature work
treehouse
# Work on feature A

# Terminal 3: Bug fix
treehouse
# Work on bug fix B

# Switch between tabs with keyboard shortcuts
```

### Validation Pipeline

```bash
# After agent completes work
no-mistakes  # Runs full validation pipeline

# Pipeline steps:
# 1. Create branch and commit
# 2. Analyze intent from session
# 3. Rebase on latest main
# 4. Adversarial review in fresh context
# 5. End-to-end testing with evidence
# 6. Documentation updates
# 7. Linting checks
# 8. Push and create PR
# 9. Babysit PR until merged
```

### Managing Skills

```bash
# Search for skills
npx skills find testing

# Add a skill
npx skills add vercel-labs/agent-skills --skill pr-review

# List installed skills
npx skills list

# Create custom skill
npx skills init ceph-backport

# Remove skill
npx skills remove skill-name
```

## Memory File Management

### When to Update Global Memory

Update [`.roo/memory.md`](.roo/memory.md) when you discover:
- Personal preferences that apply everywhere
- Communication style guidelines
- General development principles
- Tool usage patterns

### When to Update Project Memory

Update [`.roo/agents.md`](.roo/agents.md) when:
- Agent makes a mistake you want to prevent
- You discover important project context
- Testing or build procedures change
- New conventions are established

### When to Extract to Skills

Convert memory file content to skills when:
- Information is only needed conditionally
- Instructions are lengthy and detailed
- Content applies to specific task types
- You want to share with other projects

## Best Practices

### Do's

✅ Use voice input for natural language prompts
✅ Plan complex features with interactive artifacts
✅ Let agents work autonomously in the middle phase
✅ Validate with end-to-end tests and evidence
✅ Use isolated worktrees for parallel work
✅ Keep memory files updated with learnings
✅ Review risk assessments to prioritize review time
✅ Use fresh context windows for new tasks

### Don'ts

❌ Don't micromanage every agent step
❌ Don't review every line of agent-written code
❌ Don't install random skills without evaluation
❌ Don't let context windows grow too large
❌ Don't assume agent success without verification
❌ Don't use agents as co-authors in commits
❌ Don't optimize without profiling data
❌ Don't skip the validation pipeline

## Tool Recommendations

### Essential Tools

- **npx skills** - Skill management CLI
- **treehouse** - Git worktree manager (if available)
- **no-mistakes** - Validation pipeline (if available)
- **goodnight-have-fun** - Long-running task orchestrator (if available)
- **lavish** - Interactive planning artifacts (if available)

### Voice Input

- **Open Super Whisper** - Local speech-to-text (Mac)
- Configure with custom vocabulary for technical terms
- 3x faster than typing for natural language

### Terminal Setup

- **WezTerm** - Cross-platform terminal emulator
- **tmux** - Terminal multiplexer for sessions
- **Neovim** - Keyboard-centric editor
- Configure for hands-on-keyboard workflow

## Measuring Success

### Velocity Metrics

- Number of parallel tasks managed
- Time from task start to PR ready
- Reduction in manual review time
- Increase in test coverage

### Quality Metrics

- CI pass rate on first push
- Production incidents from AI-assisted code
- Time to fix issues when found
- Code review feedback volume

### Efficiency Metrics

- Token usage per completed task
- Number of correction rounds needed
- Time spent in planning vs implementation
- Reuse of skills and memory patterns

## Continuous Improvement

### Regular Reviews

- Weekly: Review memory files for bloat
- Monthly: Evaluate skill effectiveness
- Quarterly: Benchmark tool efficiency
- Annually: Reassess entire workflow

### Feedback Loops

- Track what agents do wrong repeatedly
- Convert repeated corrections to memory/skills
- Share effective patterns with team
- Measure before and after changes

## Getting Started

1. **Read the memory files** to understand the context
2. **Install npx skills** CLI for skill management
3. **Try voice input** for your next prompt
4. **Use one agent session** to build confidence
5. **Add parallel work** once comfortable
6. **Implement validation** for quality gates
7. **Iterate and improve** based on results

## Resources

- Video: [Kun Chen's Agent Engineering Workflow](https://www.youtube.com/watch?v=example)
- Skills Catalog: https://skills.sh/
- Opinions System: [`.roo/opinions.md`](.roo/opinions.md)
- Project Context: [`.roo/agents.md`](.roo/agents.md)

## Questions?

This workflow is designed to evolve. When you discover improvements:
1. Document them in the appropriate memory file
2. Share with the team
3. Update this guide
4. Measure the impact

Remember: The goal is to become a captain who directs a crew of agents, not a sailor who does everything manually.