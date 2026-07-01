# GitHub Repository Setup Guide

This guide walks you through creating a GitHub repository for the Ceph Bob Configuration.

## Step 1: Create GitHub Repository

1. **Go to GitHub**: https://github.com/new

2. **Fill in repository details**:
   - **Owner**: stzuraski898
   - **Repository name**: `ceph-bob-config`
   - **Description**: "IBM Bob (Roo-Cline) agent configuration for Ceph development"
   - **Visibility**: Public (or Private if you prefer)
   - **Initialize**: ❌ Do NOT initialize with README, .gitignore, or license (we have these already)

3. **Click "Create repository"**

## Step 2: Prepare Local Repository

From your home directory or a temporary location (NOT inside the Ceph repo):

```bash
# Create a temporary directory
cd ~
mkdir -p temp-repos
cd temp-repos

# Create the repository directory
mkdir ceph-bob-config
cd ceph-bob-config

# Initialize git
git init

# Copy configuration files from Ceph repo
cp -r /home/szuraski/ceph/.roo/* .

# Verify files copied
ls -la
```

You should see:
```
agents.md
CHANGELOG.md
CONTRIBUTING.md
.gitignore
INSTALLATION.md
install.sh
LICENSE
memory.md
opinions.md
README.md
skills/
VSCODE_USAGE.md
WORKFLOW_GUIDE.md
```

## Step 3: Initial Commit

```bash
# Add all files
git add .

# Create initial commit
git commit -m "Initial release of Ceph Bob Configuration v1.0.0

- Global memory with communication preferences
- Project memory with Ceph-specific context
- Technical opinions framework
- Comprehensive documentation
- Automated installation script
- Skills infrastructure"

# Add remote (replace with your actual repo URL)
git remote add origin https://github.com/stzuraski898/ceph-bob-config.git

# Push to GitHub
git branch -M main
git push -u origin main
```

## Step 4: Verify on GitHub

1. Go to: https://github.com/stzuraski898/ceph-bob-config
2. You should see all files
3. README.md should display automatically

## Step 5: Create a Release (Optional)

1. Go to: https://github.com/stzuraski898/ceph-bob-config/releases
2. Click "Create a new release"
3. Tag version: `v1.0.0`
4. Release title: `v1.0.0 - Initial Release`
5. Description: Copy from CHANGELOG.md
6. Click "Publish release"

## Step 6: Update Installation Instructions

Now that the repo exists, update the installation command in your documentation:

```bash
cd /home/szuraski/ceph/.roo

# Update README.md and INSTALLATION.md to use your actual repo URL
# Replace YOUR_ORG with stzuraski898
```

## Using Your Repository

### For Others to Install

Share this one-liner:

```bash
cd /path/to/ceph
curl -fsSL https://raw.githubusercontent.com/stzuraski898/ceph-bob-config/main/install.sh | bash
```

Or manual installation:

```bash
cd /path/to/ceph
git clone https://github.com/stzuraski898/ceph-bob-config.git .roo-temp
cp -r .roo-temp/.roo .
rm -rf .roo-temp
./.roo/install.sh
```

### For You to Update

When you make improvements:

```bash
# In your Ceph repo
cd /home/szuraski/ceph/.roo

# Make changes to files
# Test changes

# Copy to standalone repo
cd ~/temp-repos/ceph-bob-config
cp -r /home/szuraski/ceph/.roo/* .

# Commit and push
git add .
git commit -m "docs: improve installation guide"
git push origin main
```

## Alternative: Include in Ceph Repository

If you prefer to keep the configuration IN the Ceph repository instead of separate:

```bash
cd /home/szuraski/ceph

# Add .roo directory to git
git add .roo/

# Commit
git commit -m "Add Bob agent configuration

Includes memory files, documentation, and installation script
for IBM Bob (Roo-Cline) agent configuration."

# Push to your Ceph fork
git push origin your-branch-name
```

Then others can:
```bash
cd /path/to/ceph
git pull
./.roo/install.sh
```

## Recommended Approach

**For team-wide sharing**: Create standalone repository (stzuraski898/ceph-bob-config)
- Easier to version independently
- Can be used across multiple Ceph checkouts
- Cleaner separation of concerns

**For personal use**: Keep in Ceph repository
- Simpler workflow
- Configuration travels with code
- One less repository to manage

## Cleanup

After successfully creating the GitHub repo, you can clean up:

```bash
# Remove temporary directory
cd ~
rm -rf temp-repos/ceph-bob-config
```

The configuration remains in:
- GitHub: https://github.com/stzuraski898/ceph-bob-config
- Your Ceph repo: /home/szuraski/ceph/.roo/

## Troubleshooting

### Authentication Issues

If you get authentication errors:

```bash
# Use SSH instead of HTTPS
git remote set-url origin git@github.com:stzuraski898/ceph-bob-config.git

# Or configure GitHub CLI
gh auth login
```

### Permission Denied

Make sure you're logged into GitHub and have permission to create repositories.

### Files Not Showing

Make sure you're in the right directory and files were copied:
```bash
pwd  # Should show ~/temp-repos/ceph-bob-config
ls -la  # Should show all .roo files
```

## Next Steps

1. ✅ Create GitHub repository
2. ✅ Push configuration files
3. ✅ Test installation from GitHub
4. ✅ Share with team
5. ✅ Iterate and improve based on feedback

## Questions?

- Check GitHub documentation: https://docs.github.com
- Ask in team chat
- Open an issue in the repository