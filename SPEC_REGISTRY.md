# Spec Registry

Master list of all planned specs for the project.

## How to Use

The `ralph/loop.sh spec` mode reads this registry, finds the next spec that doesn't have a file in the specs directory, reads the listed source files, and writes a complete spec following the template format.

### Adding a New Spec

1. Pick the next available 3-digit number (e.g., `001`, `002`, `013`)
2. Copy the **Entry Template** below
3. Fill in every field — the spec-writer agent relies on all of them
4. Set **Status** to `NOT WRITTEN`
5. Place it in numerical order within the registry, separated by `---`

### Entry Template

```markdown
---

### NNN — Short Descriptive Title
- **Phase**: X — Phase Name (Priority: P0/P1/P2/P3)
- **Status**: NOT WRITTEN
- **Problem**: 2-4 sentences describing what is broken, missing, or needs to change. Be specific — name files, behaviors, and user-visible symptoms. Explain WHY this matters.
- **Key files**: Comma-separated list of files the spec-writer agent must read to write the spec. Use relative paths from the project root. Include both files to modify and files needed for context.
- **Outcome**: Concrete definition of done. Describe the observable result after implementation. Be specific enough that someone can verify completion.
- **Dependencies**: Other spec numbers this depends on (e.g., `003`, `007`), or `None` if independent. A spec should only start after its dependencies are completed.
```

### Field Reference

| Field | Purpose | Consumed By |
|-------|---------|-------------|
| **Number** (`### NNN`) | Unique ID, determines processing order. `loop.sh` counts entries matching `^### [0-9]` | `loop.sh`, `PROMPT_spec.md`, `PROMPT_build.md` |
| **Title** | Human-readable name, used as the spec filename slug (e.g., `001-user-auth.md`) | `PROMPT_spec.md` |
| **Phase** | Groups related specs. Priority (P0=critical, P3=nice-to-have) guides ordering | `PROMPT_plan.md` |
| **Status** | Always `NOT WRITTEN` in the registry. Written/built status is tracked in the implementation plan | `PROMPT_spec.md` |
| **Problem** | What to fix/build. The spec-writer agent expands this into the full spec's Problem + Current State sections | `PROMPT_spec.md` |
| **Key files** | Files the spec-writer must read before writing. Drives the "Read Code" phase | `PROMPT_spec.md` |
| **Outcome** | Definition of done. Becomes the spec's acceptance criteria and testing checklist basis | `PROMPT_spec.md`, `PROMPT_plan.md` |
| **Dependencies** | Blocking relationships. The build agent skips specs whose dependencies aren't completed | `PROMPT_build.md`, `PROMPT_plan.md` |

### Phase & Priority Convention

Phases group specs by theme or system area. Priorities indicate build order within a phase:

- **P0** — Must have. Core functionality, blockers for other work.
- **P1** — Should have. Important but not blocking.
- **P2** — Nice to have. Enhances the system.
- **P3** — Future. Stretch goals.

Example phases (customize for your project):
- `A — Data Layer & Infrastructure (P0)`
- `B — API & Backend Integration (P0)`
- `C — Core User Experience (P0)`
- `D — Secondary Features (P1)`
- `E — Polish & Optimization (P2)`
- `F — Future Enhancements (P3)`

### Tips for Writing Good Registry Entries

- **Problem**: Be specific. Bad: "Auth doesn't work." Good: "Users get a blank screen when logging in because the token validation fails silently when the secret is missing from the environment config."
- **Key files**: List every file the spec-writer needs. Missing files lead to specs with invented code references.
- **Outcome**: Describe observable results. Bad: "Auth works better." Good: "Login returns a valid token. Unauthorized requests are rejected with a clear error. The login screen shows a toast on failure."
- **Dependencies**: Only list hard dependencies (can't start without them). Soft preferences for ordering go in Phase/Priority.

## Registry

<!-- Add your spec entries below, following the Entry Template format above. -->
<!-- Each entry separated by --- -->
<!-- Example: -->
<!--
---

### 001 — User Authentication
- **Phase**: A — Data Layer & Infrastructure (Priority: P0)
- **Status**: NOT WRITTEN
- **Problem**: Users cannot sign in. The app needs Google Sign-In and email/password auth. Without auth, user data cannot be persisted per-user. The auth packages are in the dependencies but have no implementation.
- **Key files**: `src/config/app.ts`, `src/services/auth.ts`, `package.json`
- **Outcome**: Users can sign in with Google or email/password. Auth state persists across restarts. Unauthenticated users are redirected to the login page.
- **Dependencies**: None
-->
