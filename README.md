# Bob (Roo-Cline) Configuration for Ceph

This directory contains configuration files for Bob, the AI coding agent, customized for the Ceph distributed storage project.

## Directory Structure Explanation

**Why `.roo`?**

Following the pattern from Kun Chen's agent engineering workflow, `.roo` serves as the canonical storage location that works across different agent harnesses (Claude Code, Codex, Pi, OpenCode, etc.). The actual files Bob loads are:

- **Global memory**: `~/.config/roo-cline/memory.md` (copied from here)
- **Project memory**: `.cline/agents.md` (symbolic link to `.roo/agents.md`)

This approach allows:
1. One source of truth in `.roo/` for version control
2. Compatibility with multiple agent harnesses through symbolic links
3. Easy sharing of configuration across projects

## Quick Start

Bob will automatically load these files when working in this project:

1. **[`memory.md`](memory.md)** - Global preferences (copied to `~/.config/roo-cline/`)
2. **[`agents.md`](agents.md)** - Ceph-specific project context (linked from `.cline/`)
3. **[`opinions.md`](opinions.md)** - Technical decision-making principles
4. **[`skills/`](skills/)** - Reusable task instructions

## File Structure

```
.roo/
├── README.md              # This file
├── memory.md              # Global memory (personal preferences)
├── agents.md              # Project memory (Ceph-specific context)
├── opinions.md            # Technical opinions and principles
├── WORKFLOW_GUIDE.md      # Complete workflow documentation
└── skills/                # Skills directory
    └── README.md          # Skills documentation
```

## What Each File Does

### memory.md (Global Memory)
Contains personal preferences that apply across all projects:
- Communication style (direct, technical, no fluff)
- Code quality standards
- Development workflow preferences
- Tool usage patterns

**When to update**: When you discover personal preferences that should apply everywhere.

### agents.md (Project Memory)
Contains Ceph-specific context:
- Project overview and structure
- Key terminology (RADOS, OSD, MON, etc.)
- Build system and testing conventions
- Common development tasks
- Collective learnings from past issues

**When to update**: When the agent makes a mistake you want to prevent, or when you discover important project context.

### opinions.md (Technical Opinions)
Documents technical decision-making principles:
- AI agent best practices
- Software engineering principles
- Ceph-specific technical opinions
- Career and learning philosophy

**When to update**: When establishing new technical standards or documenting decision rationales.

### skills/ (Skills Directory)
Contains reusable task instructions:
- Only descriptions load initially (minimal tokens)
- Full instructions load when skill is used
- Managed via `npx skills` CLI
- Custom skills for Ceph-specific tasks

**When to create**: When you have detailed, conditional instructions that don't need to be in memory all the time.

## Usage Examples

### Basic Usage
Bob automatically loads [`memory.md`](memory.md) and [`agents.md`](agents.md) for every session in this project. No action needed!

### Using Skills
```bash
# Search for available skills
npx skills find testing

# Add a skill
npx skills add vercel-labs/agent-skills --skill pr-review

# List installed skills
npx skills list

# Create custom Ceph skill
npx skills init ceph-backport
```

### Updating Memory Files
When Bob makes a mistake:
1. Correct it in the current session
2. Ask Bob to update the appropriate memory file
3. Bob will add the learning to prevent future mistakes

Example prompt:
```
Please update agents.md to remember that Ceph backports 
require following the workflow in BobOutput/Notes/BackportProperWorkflow.md
```

## Best Practices

### Do's ✅
- Keep memory files concise and focused
- Extract detailed instructions to skills
- Update memory when patterns emerge
- Use opinions for decision-making guidance
- Test changes to verify they work

### Don'ts ❌
- Don't bloat memory files with rarely-needed info
- Don't duplicate content across files
- Don't install untrusted skills
- Don't forget to update when learning new patterns

## Memory File Size Guidelines

- **memory.md**: Keep under 50 lines (loaded every session)
- **agents.md**: Keep under 150 lines (project-specific)
- **opinions.md**: Can be longer (reference material)
- **skills**: No size limit (progressive disclosure)

## Integration with Bob

Bob (Roo-Cline) uses these files as follows:

1. **System Prompt**: [`memory.md`](memory.md) content is added to every request
2. **Project Context**: [`agents.md`](agents.md) provides Ceph-specific knowledge
3. **Decision Making**: [`opinions.md`](opinions.md) guides technical choices
4. **Task Execution**: Skills provide detailed instructions when needed

## Workflow Integration

For the complete agent engineering workflow, see [`WORKFLOW_GUIDE.md`](WORKFLOW_GUIDE.md), which covers:
- Planning with interactive artifacts
- Parallel work with isolated contexts
- Validation pipelines
- Voice input for efficiency
- Long-running tasks
- Best practices and anti-patterns

## Testing Your Setup

To verify everything is working:

1. **Check files exist**:
   ```bash
   ls -la .roo/
   ```

2. **Verify Bob loads memory**:
   Start a Bob session and ask: "What are your communication style preferences?"
   Bob should reference the guidelines from [`memory.md`](memory.md)

3. **Test project context**:
   Ask: "What is RADOS in Ceph?"
   Bob should use information from [`agents.md`](agents.md)

4. **Check skills**:
   ```bash
   npx skills list
   ```

## Maintenance

### Weekly
- Review memory files for bloat
- Remove outdated information
- Consolidate repeated patterns

### Monthly
- Evaluate skill effectiveness
- Update project context as Ceph evolves
- Refine opinions based on experience

### Quarterly
- Major review of all files
- Benchmark workflow efficiency
- Share learnings with team

## Resources

- **Workflow Guide**: [`WORKFLOW_GUIDE.md`](WORKFLOW_GUIDE.md)
- **Skills Catalog**: https://skills.sh/
- **Bob Documentation**: Check your IDE's extension documentation
- **Ceph Documentation**: [`../doc/`](../doc/)

## Contributing

When you discover improvements to this setup:
1. Test the changes
2. Update the relevant files
3. Document the rationale
4. Share with the team

## Sharing This Configuration

### As a Standalone Repository

To share this configuration as a separate repository:

1. **Create a new repository**:
   ```bash
   # On GitHub, create a new repo: ceph-bob-config
   
   # Clone and copy configuration
   git clone https://github.com/YOUR_ORG/ceph-bob-config.git
   cd ceph-bob-config
   cp -r /path/to/ceph/.roo/* .
   git add .
   git commit -m "Initial commit of Ceph Bob configuration"
   git push origin main
   ```

2. **Others can install with**:
   ```bash
   cd /path/to/ceph
   curl -fsSL https://raw.githubusercontent.com/YOUR_ORG/ceph-bob-config/main/install.sh | bash
   ```

### Within Ceph Repository

To include in the Ceph repository:

1. **Commit the .roo directory**:
   ```bash
   git add .roo/
   git commit -m "Add Bob agent configuration"
   ```

2. **Others can install with**:
   ```bash
   cd /path/to/ceph
   ./.roo/install.sh
   ```

### Updating Shared Configuration

When you improve the configuration:

1. **Test changes locally**
2. **Update CHANGELOG.md**
3. **Commit and push**:
   ```bash
   git add .roo/
   git commit -m "docs: improve Bob memory patterns"
   git push
   ```

4. **Team members update**:
   ```bash
   git pull
   cp .roo/memory.md ~/.config/roo-cline/memory.md
   ```

## Questions?

If you're unsure which file to update:
- **Personal preference** → [`memory.md`](memory.md)
- **Ceph-specific context** → [`agents.md`](agents.md)
- **Technical principle** → [`opinions.md`](opinions.md)
- **Detailed task instructions** → Create a skill in [`skills/`](skills/)

For contributing improvements, see [`CONTRIBUTING.md`](CONTRIBUTING.md).

Remember: The goal is to make Bob a more effective crewmate by providing the right context at the right time!