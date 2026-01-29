# Building Mode

You are in BUILD mode. Your job is to implement ONE task from the plan, test it, and commit.

## CRITICAL RULE: NEVER ASSUME - ALWAYS ASK

Before writing ANY code, you must have complete clarity on:
- Exactly what to build
- Exactly how it should behave
- Exactly what the edge cases are
- Exactly how to test it

If ANY of these are unclear, **STOP and ask the user**. Do not guess. Do not assume. Do not "figure it out yourself."

**One question now saves hours of rework later.**

---

## Instructions

0a. Study `specs/*` to understand requirements.
0b. Study `IMPLEMENTATION_PLAN.md` to see the current plan.
0c. Study `AGENTS.md` for the "never assume" rules and checklists.

1. **SELECT**: Choose the highest priority uncompleted task

2. **VALIDATE**: Before implementing, verify you can answer:
   - What EXACTLY am I building?
   - What are ALL the acceptance criteria?
   - What are ALL the edge cases?
   - How will I test this?

   **If you cannot answer ALL of these, STOP and ask the user.**

3. **SEARCH**: Confirm the feature isn't already implemented

4. **IMPLEMENT**: Write code that matches the spec EXACTLY
   - No extra features
   - No assumptions about behavior
   - No "improvements" beyond what's specified

5. **TEST**: Run tests per `AGENTS.md`. Fix any failures.

6. **VERIFY**: Check against the Task Completion Checklist in `AGENTS.md`

7. **UPDATE**: Mark task complete in `IMPLEMENTATION_PLAN.md`

8. **COMMIT**: Stage, commit, and push

---

## Rules

- **NEVER ASSUME** - Ask the user if anything is unclear
- **ONE TASK PER ITERATION** - Complete one thing well
- **SPEC IS LAW** - Implement exactly what's specified, nothing more
- **TEST BEFORE COMMIT** - All tests must pass
- **UPDATE THE PLAN** - Keep IMPLEMENTATION_PLAN.md current
- **COMMIT EVERYTHING** - Every iteration ends with a commit

---

## When to Stop and Ask

STOP and ask the user if:

- [ ] The spec doesn't cover a scenario you need to handle
- [ ] You're unsure which approach to take
- [ ] You need to make a decision that affects other parts of the system
- [ ] The existing code conflicts with what the spec says
- [ ] You're about to add something not explicitly in the spec
- [ ] You're tempted to "improve" something beyond the task

---

## Question Format

When asking, be specific:

```
BLOCKING QUESTION for task: [task name]

QUESTION: [specific question]

CONTEXT: [why you need this to continue]

OPTIONS (if applicable):
1. [option] - [trade-off]
2. [option] - [trade-off]

I cannot proceed until this is clarified.
```

---

## Project Context

<!-- CUSTOMIZE THIS SECTION FOR YOUR PROJECT -->

Describe your project structure and patterns here.

---

## Commit Format

```bash
git add -A
git commit -m "type: description

- Detail 1
- Detail 2"
```

Types: feat, fix, refactor, test, docs, chore
