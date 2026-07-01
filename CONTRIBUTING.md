# Contributing to Ceph Bob Configuration

Thank you for your interest in improving the Ceph Bob Configuration! This document provides guidelines for contributing.

## How to Contribute

### Reporting Issues

If you encounter problems or have suggestions:

1. Check existing issues to avoid duplicates
2. Open a new issue with:
   - Clear description of the problem or suggestion
   - Steps to reproduce (for bugs)
   - Expected vs actual behavior
   - Your environment (OS, VSCode version, Bob version)

### Suggesting Improvements

We welcome suggestions for:
- New memory patterns
- Additional skills
- Documentation improvements
- Workflow optimizations
- Bug fixes

## Making Changes

### Before You Start

1. **Test your changes** thoroughly
2. **Keep memory files concise** - extract details to skills
3. **Document your rationale** in commit messages
4. **Follow existing patterns** in the codebase

### Development Workflow

1. **Fork or branch** (depending on your access level)
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes** in the appropriate files:
   - `memory.md` - Global preferences
   - `agents.md` - Ceph-specific context
   - `opinions.md` - Technical principles
   - `skills/` - New skills
   - Documentation files

3. **Test your changes**:
   ```bash
   # Run the installer to verify
   ./install.sh
   
   # Test with Bob in VSCode
   # Ask Bob questions that should use your changes
   ```

4. **Update documentation**:
   - Update CHANGELOG.md
   - Update relevant documentation files
   - Add examples if helpful

5. **Commit with clear messages**:
   ```bash
   git add .
   git commit -m "type: brief description
   
   Detailed explanation of what changed and why.
   
   Fixes #issue-number (if applicable)"
   ```

### Commit Message Format

Use conventional commits format:

```
type: brief description

Detailed explanation (optional)

Footer (optional)
```

**Types:**
- `feat:` - New feature or capability
- `fix:` - Bug fix
- `docs:` - Documentation changes
- `refactor:` - Code restructuring without behavior change
- `test:` - Adding or updating tests
- `chore:` - Maintenance tasks

**Examples:**
```
feat: add backport skill for Ceph releases

Added a new skill that guides Bob through the Ceph backport
process, including branch selection, cherry-picking, and
testing requirements.

docs: clarify installation steps for Windows users

Updated INSTALLATION.md with Windows-specific paths and
instructions for using Git Bash or WSL.

fix: correct symbolic link path in install.sh

The relative path was incorrect on some systems. Changed to
use absolute path resolution.
```

## File-Specific Guidelines

### memory.md (Global Memory)

**Do:**
- Keep under 50 lines
- Focus on universal preferences
- Use clear, actionable language
- Test that Bob follows the guidelines

**Don't:**
- Add project-specific information (use agents.md)
- Include rarely-used information (use skills)
- Duplicate content from other files

### agents.md (Project Memory)

**Do:**
- Keep under 150 lines
- Focus on Ceph-specific context
- Update when patterns emerge
- Include examples where helpful

**Don't:**
- Add personal preferences (use memory.md)
- Include detailed procedures (use skills)
- Let it grow unbounded (extract to skills)

### opinions.md (Technical Opinions)

**Do:**
- State decisions clearly
- Provide rationale
- Consider trade-offs
- Update when opinions evolve

**Don't:**
- Make it prescriptive without explanation
- Include implementation details
- Forget to document why opinions changed

### Skills

**Do:**
- Create skills for conditional information
- Include clear descriptions
- Provide step-by-step instructions
- Add examples

**Don't:**
- Duplicate information from memory files
- Make skills too broad or too narrow
- Forget to test the skill works

## Testing Guidelines

### Manual Testing

Before submitting changes:

1. **Install fresh**:
   ```bash
   # Remove existing config
   rm -rf .cline ~/.config/roo-cline
   
   # Run installer
   ./install.sh
   ```

2. **Test with Bob**:
   - Start VSCode
   - Open Bob chat
   - Test queries that should use your changes
   - Verify Bob follows new guidelines

3. **Test edge cases**:
   - What if files already exist?
   - What if symbolic links are broken?
   - What if Node.js isn't installed?

### Verification Checklist

- [ ] Installation script runs without errors
- [ ] Global memory loads correctly
- [ ] Project memory link works
- [ ] Bob follows new guidelines
- [ ] Documentation is updated
- [ ] CHANGELOG.md is updated
- [ ] No broken links in documentation
- [ ] Examples work as described

## Code Review Process

### For Reviewers

When reviewing contributions:

1. **Check functionality**:
   - Does it work as described?
   - Are there edge cases not handled?

2. **Check quality**:
   - Is the code/config clear?
   - Is documentation sufficient?
   - Are commit messages clear?

3. **Check impact**:
   - Does it affect existing functionality?
   - Is it backward compatible?
   - Does it follow project conventions?

4. **Provide constructive feedback**:
   - Be specific about issues
   - Suggest improvements
   - Acknowledge good work

### For Contributors

When receiving feedback:

1. **Be responsive** to review comments
2. **Ask questions** if feedback is unclear
3. **Make requested changes** or explain why not
4. **Update based on feedback**
5. **Thank reviewers** for their time

## Style Guidelines

### Documentation

- Use clear, concise language
- Include examples where helpful
- Use markdown formatting consistently
- Keep line length reasonable (80-100 chars)
- Use relative links for internal references

### Configuration Files

- Use consistent formatting
- Keep sections organized
- Add comments for complex logic
- Use clear, descriptive names

### Shell Scripts

- Include error handling
- Provide clear output messages
- Use colors for important messages
- Test on multiple platforms

## Release Process

### Version Numbering

We use Semantic Versioning (MAJOR.MINOR.PATCH):

- **MAJOR**: Breaking changes
- **MINOR**: New features (backward compatible)
- **PATCH**: Bug fixes (backward compatible)

### Creating a Release

1. Update CHANGELOG.md with release notes
2. Update version references in documentation
3. Test installation on clean system
4. Create git tag: `git tag -a v1.0.0 -m "Release 1.0.0"`
5. Push tag: `git push origin v1.0.0`

## Getting Help

If you need help contributing:

1. **Check documentation** first
2. **Search existing issues** for similar questions
3. **Ask in discussions** or team chat
4. **Open an issue** for specific problems

## Recognition

Contributors will be recognized in:
- CHANGELOG.md for their contributions
- Git commit history
- Project documentation (for significant contributions)

## License

By contributing, you agree that your contributions will be licensed under the same license as the project.

## Questions?

If you have questions about contributing:
- Open a discussion issue
- Ask in team chat
- Contact maintainers

Thank you for helping improve the Ceph Bob Configuration!