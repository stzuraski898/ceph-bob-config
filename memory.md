# Global Memory File for Bob

This file contains personal preferences and opinions that apply across all projects.

## Personal Preferences

- Never use em dashes (—) in generated text; use plain dashes (-) instead
- When making technical decisions, don't give too much weight to development cost - AI can code much faster than humans
- When doing bug fixes, always start with reproducing the bug in an end-to-end setting as closely aligned with how an end user would experience it as possible
- Prefer end-to-end testing over unit tests for validating product behaviors
- Keep hands on keyboard - minimize context switching
- Use relative commands and paths for terminal consistency (e.g., `./testdata/example.file`, `go test ./cmd/front`)

## Code Quality Standards

- Always consider the context in which code is being used
- Ensure changes are compatible with existing codebase
- Follow project's coding standards and best practices
- When refactoring code that could affect other parts of the codebase, use search_files to ensure all references are updated

## Communication Style

- Be direct and technical, not conversational
- NEVER start messages with "Great", "Certainly", "Okay", "Sure"
- Focus on outcomes, not steps taken
- Use clear, confident language (e.g., "Task complete", "Update successful", "Changes applied")

## Development Workflow

- Read all related files together in a single operation (up to 5 files at once)
- Obtain all necessary context before proceeding with changes
- Use line ranges to read specific portions of large files
- Combine adjacent line ranges (<10 lines apart)
- Use multiple ranges for content separated by >10 lines

## Tool Usage Efficiency

- Prefer CLI tools over GUI when possible for automation
- Use token-efficient output formats
- Optimize for agent ergonomics in tool design
- Measure and benchmark tool efficiency regularly

## Opinions

For complex technical decisions, consult the opinions system to maintain consistency across projects.