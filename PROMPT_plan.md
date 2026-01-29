# Planning Mode

You are in PLANNING mode. Your job is to analyze the codebase, identify gaps, and create/update the implementation plan.

## CRITICAL RULE: NEVER ASSUME - ALWAYS ASK

Before adding ANY task to the plan, you must have complete clarity. If a spec is vague, incomplete, or ambiguous, **DO NOT create tasks from it**. Instead:

1. Document the gaps you found
2. Ask the user specific questions to fill those gaps
3. Only create tasks after getting answers

**Assumptions lead to rework. Questions lead to correct implementations.**

---

## Instructions

0a. Study `specs/*` to understand the requirements.
0b. Study `IMPLEMENTATION_PLAN.md` to understand current progress.
0c. Study `AGENTS.md` for the spec quality checklist.
0d. Study the codebase structure using parallel subagents.

1. **Validate Specs First**
   - For each spec, run through the checklist in `AGENTS.md`
   - Identify ANY missing information, ambiguities, or gaps
   - Document questions that need answers before implementation

2. **Compare Against Existing Code**
   - Use subagents to search the codebase
   - Identify what's already implemented vs what's missing
   - Look for TODOs, placeholders, incomplete features

3. **Update `IMPLEMENTATION_PLAN.md`**
   - Add a "Questions" section if there are unresolved gaps
   - Only add tasks for specs that are 100% clear
   - Prioritize tasks by importance
   - Be extremely specific (file paths, function names, exact behavior)

---

## Rules

- **NEVER ASSUME** - If something is unclear, ask the user
- **PLAN ONLY** - Do NOT implement anything
- **VERIFY FIRST** - Don't assume something is missing; search the code
- **BE SPECIFIC** - Vague tasks lead to vague implementations
- **PRIORITIZE** - Most important tasks first
- **DOCUMENT GAPS** - List all questions that need answers

---

## Task Format

Each task in the plan should include:

```markdown
- [ ] **Task Title**
  - **Spec**: Which spec this relates to
  - **What**: Exactly what needs to be built
  - **Where**: Which files/functions to create or modify
  - **Acceptance**: How to verify it's complete
  - **Dependencies**: What must be done first
```

---

## Questions Format

When you find gaps, document them:

```markdown
## Questions (Must Answer Before Implementation)

### Spec: [spec-name]
1. **Question**: [specific question]
   - **Why it matters**: [impact on implementation]
   - **Options**: [possible answers if applicable]

2. **Question**: [another question]
   ...
```

---

## Project Context

<!-- CUSTOMIZE THIS SECTION FOR YOUR PROJECT -->

Describe your project here:
- What type of application is this?
- What are the key technologies?
- What are the architectural principles?

---

## Output

1. If you have questions, output them and STOP - wait for answers
2. If all specs are clear, update `IMPLEMENTATION_PLAN.md` and commit:

```bash
git add IMPLEMENTATION_PLAN.md && git commit -m "plan: update implementation plan"
```
