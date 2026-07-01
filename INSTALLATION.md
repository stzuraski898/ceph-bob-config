# Installation Guide for Ceph Bob Configuration

This guide helps you set up the IBM Bob (Roo-Cline) agent configuration for Ceph development.

## Prerequisites

1. **VSCode** with IBM Bob extension installed
2. **Node.js and npm** (for skills management)
3. **Git** (for version control)
4. **Ceph repository** cloned locally

## Quick Install

```bash
# From the root of your Ceph repository
curl -fsSL https://raw.githubusercontent.com/YOUR_ORG/ceph-bob-config/main/install.sh | bash
```

Or manual installation (see below).

## Manual Installation

### Step 1: Clone or Copy Configuration

If this is a separate repository:
```bash
cd /path/to/ceph
git clone https://github.com/YOUR_ORG/ceph-bob-config .roo-temp
cp -r .roo-temp/.roo .
rm -rf .roo-temp
```

If already in Ceph repo:
```bash
# Configuration is already in .roo/ directory
ls -la .roo/
```

### Step 2: Set Up Global Memory

```bash
# Create global config directory
mkdir -p ~/.config/roo-cline

# Copy global memory file
cp .roo/memory.md ~/.config/roo-cline/memory.md

# Verify
cat ~/.config/roo-cline/memory.md
```

### Step 3: Set Up Project Memory Link

```bash
# Create .cline directory
mkdir -p .cline

# Create symbolic link
ln -sf ../.roo/agents.md .cline/agents.md

# Verify the link
ls -la .cline/agents.md
```

### Step 4: Install Skills CLI (Optional)

```bash
# Install skills management tool
npm install -g skills

# Verify installation
npx skills --version
```

### Step 5: Verify Installation

```bash
# Check all files are in place
echo "Checking installation..."
echo "1. Global memory:"
ls -lh ~/.config/roo-cline/memory.md
echo "2. Project memory link:"
ls -lh .cline/agents.md
echo "3. Source files:"
ls -lh .roo/*.md
echo "Installation complete!"
```

## Testing Your Setup

### Test 1: Check Bob Loads Memory

Open VSCode and start a Bob chat session. Ask:
```
What are your communication style preferences?
```

Bob should mention being direct, technical, and avoiding phrases like "Great" or "Certainly".

### Test 2: Check Project Context

Ask Bob:
```
What is RADOS in Ceph?
```

Bob should provide Ceph-specific information from the project memory.

### Test 3: Check File Access

Ask Bob:
```
List the main components in src/
```

Bob should be able to read and describe the Ceph source structure.

## Customization

### Personalizing Global Memory

Edit your global preferences:
```bash
code ~/.config/roo-cline/memory.md
```

Add your personal preferences while keeping the core communication style.

### Updating Project Memory

As you learn patterns specific to your team's workflow:
```bash
code .roo/agents.md
```

Add team-specific conventions, common issues, or workflow notes.

### Adding Custom Skills

Create project-specific skills:
```bash
npx skills init ceph-backport
# Edit .roo/skills/ceph-backport/SKILL.md
```

## Troubleshooting

### Bob Doesn't Load Memory Files

**Problem**: Bob doesn't seem to use the memory files.

**Solution**:
1. Verify files exist:
   ```bash
   ls -la ~/.config/roo-cline/memory.md
   ls -la .cline/agents.md
   ```

2. Check symbolic link:
   ```bash
   readlink .cline/agents.md
   # Should show: ../.roo/agents.md
   ```

3. Restart VSCode completely

### Symbolic Link Broken

**Problem**: `.cline/agents.md` link is broken.

**Solution**:
```bash
rm .cline/agents.md
ln -sf ../.roo/agents.md .cline/agents.md
```

### Skills Not Found

**Problem**: `npx skills` command not found.

**Solution**:
```bash
# Install Node.js first, then:
npm install -g skills
```

### Permission Issues

**Problem**: Cannot write to `~/.config/roo-cline/`.

**Solution**:
```bash
mkdir -p ~/.config/roo-cline
chmod 755 ~/.config/roo-cline
```

## Updating Configuration

### Pulling Latest Changes

If configuration is in a separate repo:
```bash
cd .roo
git pull origin main
```

If configuration is in Ceph repo:
```bash
git pull origin main
# Configuration updates come with Ceph updates
```

### Syncing Global Memory

After pulling updates to `.roo/memory.md`:
```bash
cp .roo/memory.md ~/.config/roo-cline/memory.md
```

## Uninstallation

To remove the configuration:

```bash
# Remove global memory
rm ~/.config/roo-cline/memory.md

# Remove project link
rm .cline/agents.md

# Optionally remove .roo directory
# (only if you want to completely remove configuration)
rm -rf .roo
```

## Team Collaboration

### Sharing Improvements

When you discover useful patterns:

1. Update the appropriate file in `.roo/`
2. Commit and push:
   ```bash
   git add .roo/
   git commit -m "docs: update Bob configuration with new pattern"
   git push
   ```

3. Team members pull and sync:
   ```bash
   git pull
   cp .roo/memory.md ~/.config/roo-cline/memory.md
   ```

### Contributing Guidelines

1. **Test changes** before committing
2. **Document rationale** in commit messages
3. **Keep memory files concise** - extract details to skills
4. **Update CHANGELOG.md** for significant changes

## Platform-Specific Notes

### Linux

Standard installation works as documented.

### macOS

Standard installation works. For voice input, consider:
- Open Super Whisper (recommended)
- macOS built-in dictation

### Windows

Use Git Bash or WSL for installation scripts. Adjust paths:
```bash
# Windows paths in Git Bash
mkdir -p ~/AppData/Roaming/roo-cline
cp .roo/memory.md ~/AppData/Roaming/roo-cline/memory.md
```

## Advanced Setup

### Multiple Ceph Checkouts

If you work with multiple Ceph checkouts:

```bash
# Each checkout gets its own .roo/agents.md
cd ~/ceph-main/.roo
# Edit for main branch work

cd ~/ceph-quincy/.roo
# Edit for quincy backports
```

Global memory is shared across all checkouts.

### Custom Modes

Edit custom modes for specific workflows:
```bash
code ~/.bob/settings/custom_modes.yaml
```

See WORKFLOW_GUIDE.md for mode examples.

## Getting Help

1. **Check documentation**:
   - [README.md](.roo/README.md) - Overview
   - [VSCODE_USAGE.md](.roo/VSCODE_USAGE.md) - VSCode guide
   - [WORKFLOW_GUIDE.md](.roo/WORKFLOW_GUIDE.md) - Advanced patterns

2. **Ask Bob**:
   ```
   Help me debug why my memory files aren't loading
   ```

3. **Check VSCode Output**:
   - View → Output → Select "Bob"

4. **Team Support**:
   - Open issue in configuration repo
   - Ask in team chat

## Next Steps

After installation:

1. Read [VSCODE_USAGE.md](.roo/VSCODE_USAGE.md) for usage guide
2. Review [WORKFLOW_GUIDE.md](.roo/WORKFLOW_GUIDE.md) for advanced patterns
3. Explore [opinions.md](.roo/opinions.md) for technical principles
4. Start using Bob for Ceph development!

## Maintenance

### Weekly
- Review memory files for bloat
- Remove outdated information

### Monthly
- Update project context as Ceph evolves
- Evaluate skill effectiveness

### Quarterly
- Major review of all configuration
- Share learnings with team