# Skills Directory

This directory contains project-specific skills for Bob (Roo-Cline) agent.

## What are Skills?

Skills are reusable instructions that teach agents how to perform specific tasks. They follow a progressive disclosure pattern - only the skill description is loaded initially, and the full instructions are loaded only when the skill is actually used.

## Installing Skills

Use the `npx skills` CLI to manage skills:

```bash
# Search for available skills
npx skills find <query>

# Add a skill from a GitHub repository
npx skills add <owner/repo>

# Add specific skills from a repository
npx skills add <owner/repo> --skill <skill-name>

# List installed skills
npx skills list

# Remove a skill
npx skills remove <skill-name>
```

## Creating Custom Skills

To create a custom skill for this project:

```bash
npx skills init <skill-name>
```

This will create a `SKILL.md` file with the following structure:

```markdown
---
name: skill-name
description: Brief description of what this skill does
---

# Skill Name

Detailed instructions for the agent on how to perform this task...
```

## Skill Best Practices

1. **Keep descriptions concise** - The description is always loaded, so keep it short
2. **Make instructions actionable** - Provide clear, step-by-step guidance
3. **Include examples** - Show the agent what good output looks like
4. **Test thoroughly** - Verify the skill works before relying on it
5. **Avoid security risks** - Don't install random skills from the internet without review

## Project-Specific Skills

Custom skills for the Ceph project should be created here to encapsulate:
- Complex build procedures
- Testing workflows
- Backporting processes
- Documentation generation
- Code review checklists

## Example: Creating an End-to-End Testing Skill

```bash
npx skills init e2e-testing
```

Then edit `.roo/skills/e2e-testing/SKILL.md` with Ceph-specific testing instructions.

## Security Note

Skills can instruct agents to run arbitrary commands. Only install skills from trusted sources and review their contents before use.