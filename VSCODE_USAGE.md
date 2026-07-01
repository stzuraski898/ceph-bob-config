# Using IBM Bob in VSCode

IBM Bob (Roo-Cline) is a VSCode extension that you're already using! The memory files we created work automatically with the VSCode interface.

## How It Works

Bob automatically loads configuration when you start a chat:
1. **Global memory** from `~/.config/roo-cline/memory.md` 
2. **Project memory** from `.cline/agents.md` (linked to `.roo/agents.md`)
3. **Skills** from `.roo/skills/` when needed

## Using Bob in VSCode

### Starting a Chat

1. **Open Bob Panel**: 
   - Click the Bob icon in the VSCode sidebar (left side)
   - Or use keyboard shortcut (check VSCode keybindings)
   - Or use Command Palette: `Cmd/Ctrl+Shift+P` → "Bob: Open Chat"

2. **Type or Speak Your Request**:
   - Type naturally in the chat input
   - For voice input, use external tools like Open Super Whisper (Mac) or Windows Speech Recognition
   - Bob will automatically use the memory files we created

### Example Interactions

**Simple Request:**
```
Explain the RADOS architecture in Ceph
```
Bob will use context from `.roo/agents.md` to give you Ceph-specific information.

**Code Changes:**
```
Add error handling to the OSD startup sequence in src/osd/OSD.cc
```
Bob will:
- Read the file
- Use Ceph conventions from `.roo/agents.md`
- Follow code quality standards from `.roo/memory.md`
- Make changes using the tools

**Complex Task:**
```
I need to backport PR #12345 to the quincy branch
```
Bob will:
- Check `.roo/agents.md` for backport workflow
- Follow the process in `BobOutput/Notes/BackportProperWorkflow.md`
- Use appropriate git commands

### Bob's Interface Elements

**Chat Panel:**
- Message input at bottom
- Conversation history above
- Tool use results shown inline
- File previews and diffs displayed

**Tool Usage:**
Bob will show when it's using tools:
- 📖 Reading files
- ✏️ Writing/editing files
- 🔍 Searching code
- 💻 Running commands
- 🌐 Using browser (if enabled)

**Approval Flow:**
- Bob asks for approval before executing commands
- You can approve, reject, or modify
- Some operations may require explicit confirmation

### Testing Your Setup

Try this in Bob's chat:

```
What are your communication style preferences?
```

Bob should reference the guidelines from `.roo/memory.md` (no "Great", "Certainly", etc.)

Then try:
```
What is RADOS in Ceph?
```

Bob should use information from `.roo/agents.md` about Ceph's architecture.

## Voice Input Setup (Optional)

While Bob doesn't have built-in voice input, you can use external tools:

### Mac: Open Super Whisper
1. Install from: https://github.com/openai/whisper
2. Configure with custom vocabulary (add Ceph terms)
3. Use system-wide hotkey to transcribe
4. Paste into Bob's chat

### Windows: Windows Speech Recognition
1. Enable in Windows Settings
2. Use "Start Listening" command
3. Dictate into Bob's chat input

### Linux: Various options
- Nerd Dictation
- Talon Voice
- System speech recognition

## Skills Management

Skills are managed via command line but used automatically by Bob:

```bash
# Search for skills
npx skills find testing

# Add a skill
npx skills add vercel-labs/agent-skills --skill pr-review

# List installed skills
npx skills list
```

Once installed, Bob will automatically use skills when appropriate. You can also explicitly request:

```
Use the pr-review skill to review my latest changes
```

## Working with Multiple Files

Bob can work with multiple files efficiently:

```
Read src/osd/OSD.cc and src/osd/OSD.h together, 
then explain how OSD initialization works
```

Bob will read both files in one operation (more efficient).

## Long-Running Tasks

For tasks that take a while:

```
Run the full test suite for the OSD component and 
report any failures
```

Bob will:
1. Execute the command
2. Show progress
3. Report results when complete
4. You can continue other work in VSCode

## Parallel Work (Advanced)

The video showed using tmux and multiple terminals for parallel agent work. With VSCode Bob:

**Option 1: Multiple VSCode Windows**
- Open multiple VSCode windows on the same project
- Each can have its own Bob session
- Use git worktrees for isolation: `git worktree add ../ceph-feature-x`

**Option 2: Sequential Tasks**
- Give Bob a list of tasks
- Bob works through them one by one
- You review results when complete

**Option 3: Background Commands**
- Bob can run long commands in background
- You continue working in VSCode
- Bob notifies when complete

## Best Practices in VSCode

### Do's ✅
- Give clear, specific instructions
- Let Bob read files before making changes
- Review diffs before approving
- Use the memory files to teach Bob patterns
- Ask Bob to explain its reasoning

### Don'ts ❌
- Don't approve changes without reviewing
- Don't give vague instructions
- Don't skip testing after changes
- Don't ignore Bob's questions
- Don't forget to update memory files with learnings

## Updating Memory Files

When Bob makes a mistake, teach it:

```
Please update .roo/agents.md to remember that 
Ceph backports require following the workflow in 
BobOutput/Notes/BackportProperWorkflow.md
```

Bob will update the file, and future sessions will remember.

## Integration with Git

Bob can help with git operations:

```
Create a new branch for this feature and commit the changes
```

```
Show me the diff between my branch and main
```

```
Help me write a commit message for these changes
```

## Debugging with Bob

Bob can help debug issues:

```
The OSD is crashing on startup. Help me debug this.
```

Bob will:
1. Ask for logs or error messages
2. Read relevant source files
3. Analyze the problem
4. Suggest fixes
5. Implement fixes if you approve

## Code Review

Bob can review code:

```
Review the changes in my current branch
```

Bob will:
1. Read the diff
2. Check against Ceph conventions
3. Look for potential issues
4. Suggest improvements

## Documentation

Bob can help with documentation:

```
Update the documentation for the new OSD feature I just added
```

Bob will:
1. Understand the feature from code
2. Find relevant documentation files
3. Update them appropriately
4. Follow documentation conventions

## Limitations

**What Bob Can Do:**
- Read and write files
- Execute commands
- Search code
- Use git
- Browse web (if enabled)
- Use installed skills

**What Bob Cannot Do:**
- Access files outside the workspace
- Make changes without approval
- Run GUI applications directly
- Access your credentials (unless explicitly provided)

## Getting Help

If Bob isn't working as expected:

1. **Check memory files are loaded**:
   ```
   What project am I working on?
   ```
   Bob should mention Ceph.

2. **Verify file access**:
   ```
   List the files in src/osd/
   ```

3. **Check command execution**:
   ```
   Run: echo "test"
   ```

4. **Review VSCode Output**:
   - Open Output panel: `View → Output`
   - Select "Bob" from dropdown
   - Check for errors

## Advanced: Custom Modes

Bob supports custom modes (see `~/.bob/settings/custom_modes.yaml`). You can create modes for specific workflows:

- Code mode (default)
- Review mode
- Debug mode
- Documentation mode

Check the WORKFLOW_GUIDE.md for more details on modes.

## Summary

You're already using Bob through VSCode! The setup we created:
- ✅ Automatically loads when you chat with Bob
- ✅ Provides Ceph-specific context
- ✅ Follows your preferences
- ✅ Uses skills when appropriate
- ✅ Works with all Bob's VSCode features

Just open the Bob panel and start chatting naturally. Bob will handle the rest!