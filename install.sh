#!/bin/bash
# Installation script for Ceph Bob Configuration
# Usage: ./install.sh

set -e  # Exit on error

echo "=========================================="
echo "Ceph Bob Configuration Installer"
echo "=========================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if we're in a Ceph repository
if [ ! -f "CMakeLists.txt" ] || ! grep -q "project(Ceph" CMakeLists.txt 2>/dev/null; then
    echo -e "${RED}Error: This doesn't appear to be a Ceph repository.${NC}"
    echo "Please run this script from the root of your Ceph checkout."
    exit 1
fi

echo -e "${GREEN}✓${NC} Detected Ceph repository"

# Check if .roo directory exists
if [ ! -d ".roo" ]; then
    echo -e "${RED}Error: .roo directory not found.${NC}"
    echo "Please ensure the configuration files are present."
    exit 1
fi

echo -e "${GREEN}✓${NC} Found .roo configuration directory"

# Step 1: Set up global memory
echo ""
echo "Step 1: Setting up global memory..."
mkdir -p ~/.config/roo-cline

if [ -f "~/.config/roo-cline/memory.md" ]; then
    echo -e "${YELLOW}Warning: Global memory file already exists.${NC}"
    read -p "Overwrite? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Skipping global memory setup."
    else
        cp .roo/memory.md ~/.config/roo-cline/memory.md
        echo -e "${GREEN}✓${NC} Global memory file updated"
    fi
else
    cp .roo/memory.md ~/.config/roo-cline/memory.md
    echo -e "${GREEN}✓${NC} Global memory file created"
fi

# Step 2: Set up project memory link
echo ""
echo "Step 2: Setting up project memory link..."
mkdir -p .cline

if [ -L ".cline/agents.md" ]; then
    echo -e "${YELLOW}Warning: Project memory link already exists.${NC}"
    read -p "Recreate? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        rm .cline/agents.md
        ln -sf ../.roo/agents.md .cline/agents.md
        echo -e "${GREEN}✓${NC} Project memory link recreated"
    else
        echo "Keeping existing link."
    fi
elif [ -f ".cline/agents.md" ]; then
    echo -e "${YELLOW}Warning: .cline/agents.md exists as a regular file.${NC}"
    read -p "Replace with symbolic link? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        rm .cline/agents.md
        ln -sf ../.roo/agents.md .cline/agents.md
        echo -e "${GREEN}✓${NC} Project memory link created"
    else
        echo "Keeping existing file."
    fi
else
    ln -sf ../.roo/agents.md .cline/agents.md
    echo -e "${GREEN}✓${NC} Project memory link created"
fi

# Step 3: Check for Node.js and npm
echo ""
echo "Step 3: Checking for Node.js and npm..."
if command -v node &> /dev/null && command -v npm &> /dev/null; then
    echo -e "${GREEN}✓${NC} Node.js $(node --version) and npm $(npm --version) found"
    
    # Check if skills CLI is available
    if command -v npx &> /dev/null; then
        echo -e "${GREEN}✓${NC} npx is available for skills management"
        echo ""
        echo "You can now use: npx skills find <query>"
    fi
else
    echo -e "${YELLOW}Warning: Node.js and/or npm not found.${NC}"
    echo "Skills management requires Node.js and npm."
    echo "Install from: https://nodejs.org/"
fi

# Step 4: Verify installation
echo ""
echo "Step 4: Verifying installation..."
echo ""

all_good=true

# Check global memory
if [ -f ~/.config/roo-cline/memory.md ]; then
    echo -e "${GREEN}✓${NC} Global memory: ~/.config/roo-cline/memory.md"
else
    echo -e "${RED}✗${NC} Global memory: NOT FOUND"
    all_good=false
fi

# Check project memory link
if [ -L .cline/agents.md ] && [ -e .cline/agents.md ]; then
    echo -e "${GREEN}✓${NC} Project memory: .cline/agents.md -> $(readlink .cline/agents.md)"
else
    echo -e "${RED}✗${NC} Project memory: LINK BROKEN OR MISSING"
    all_good=false
fi

# Check source files
echo -e "${GREEN}✓${NC} Configuration files in .roo/:"
ls -1 .roo/*.md | sed 's/^/  - /'

# Final status
echo ""
echo "=========================================="
if [ "$all_good" = true ]; then
    echo -e "${GREEN}Installation completed successfully!${NC}"
    echo ""
    echo "Next steps:"
    echo "1. Open VSCode in this directory"
    echo "2. Start a Bob chat session"
    echo "3. Test with: 'What are your communication style preferences?'"
    echo ""
    echo "Documentation:"
    echo "  - Quick start: .roo/README.md"
    echo "  - VSCode usage: .roo/VSCODE_USAGE.md"
    echo "  - Advanced workflow: .roo/WORKFLOW_GUIDE.md"
else
    echo -e "${RED}Installation completed with errors.${NC}"
    echo "Please check the messages above and fix any issues."
    echo "See .roo/INSTALLATION.md for troubleshooting."
fi
echo "=========================================="

# Made with Bob
