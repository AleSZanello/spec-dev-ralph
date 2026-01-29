# Ralph Loop

A standalone implementation of the Ralph Loop methodology for autonomous AI-assisted development using Claude Code.

## What is Ralph Loop?

Ralph Loop is an autonomous development methodology where Claude Code iteratively:
1. **Plans** - Analyzes your codebase and creates a prioritized task list
2. **Builds** - Implements one task at a time, tests it, and commits
3. **Repeats** - Continues with fresh context until all tasks are complete

This approach leverages Claude's ability to work autonomously while maintaining focus through structured prompts and task tracking.

## Credits

This methodology was created by [Geoffrey Huntley](https://github.com/ghuntley/how-to-ralph-wiggum) and documented in [The Ralph Playbook](https://claytonfarr.github.io/ralph-playbook/) by Clayton Farr.

## Files

| File | Purpose |
|------|---------|
| `loop.sh` | Main bash orchestrator script |
| `PROMPT_plan.md` | Instructions for planning mode |
| `PROMPT_build.md` | Instructions for building mode |
| `AGENTS.md` | Build/test commands and patterns |
| `IMPLEMENTATION_PLAN.md` | Task tracking |
| `specs/` | Feature specifications |

## Setup

1. Copy these files to your project (or a subdirectory like `ralph/`)
2. Customize the files for your project:
   - `PROMPT_plan.md` - Add your project context
   - `PROMPT_build.md` - Add your project structure and patterns
   - `AGENTS.md` - Add your build/test commands
3. Create specs in the `specs/` directory
4. Make the script executable:
   ```bash
   chmod +x loop.sh
   ```

## Usage

```bash
# Run planning mode (analyze codebase, create implementation plan)
./loop.sh plan        # Unlimited iterations
./loop.sh plan 3      # Max 3 iterations

# Run build mode (implement tasks one at a time)
./loop.sh             # Unlimited iterations
./loop.sh 10          # Max 10 iterations
```

## How It Works

### Planning Mode (`./loop.sh plan`)

Claude will:
1. Read your specs and current implementation plan
2. Explore your codebase using subagents
3. Identify gaps between specs and implementation
4. Update `IMPLEMENTATION_PLAN.md` with prioritized tasks
5. Commit the updated plan

### Build Mode (`./loop.sh`)

Each iteration, Claude will:
1. Select the highest priority uncompleted task
2. Search to confirm it's not already done
3. Implement the feature/fix
4. Run tests (per `AGENTS.md`)
5. Mark the task complete
6. Commit and push changes

## Customization

### Project Context

Edit the "Project Context" section in both prompt files to describe:
- Your project type and technologies
- Key directories and their purposes
- Architecture principles to follow
- Coding conventions

### Build Commands

Edit `AGENTS.md` to include your actual:
- Build commands
- Test commands
- Deployment commands
- Codebase structure

### Specifications

Create `.md` files in `specs/` following the template in `specs/README.md`. Each spec should define:
- Feature overview
- Acceptance criteria
- Technical requirements
- Edge cases

## Requirements

- [Claude Code CLI](https://claude.ai/code) installed and authenticated
- Git repository initialized
- Bash shell

## Tips

- Start with planning mode to generate your initial task list
- Review the implementation plan before running build mode
- Use max iterations to prevent runaway loops
- Press Ctrl+C to gracefully stop the loop
- Each iteration starts with fresh context (no memory of previous iterations)

## License

MIT
