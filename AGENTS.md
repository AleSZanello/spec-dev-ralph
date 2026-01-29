# Operational Guide

This file contains commands, patterns, and **critical rules** for the Ralph Loop.

---

## CRITICAL RULE: NEVER ASSUME - ALWAYS ASK

**This is the most important rule in spec-driven development.**

When you encounter ANY of the following situations, you MUST stop and ask the user:

### 1. Missing Information
- A spec doesn't define expected behavior for a scenario
- Technical requirements are vague or incomplete
- Acceptance criteria are ambiguous
- Edge cases are not covered

### 2. Multiple Valid Approaches
- There are multiple ways to implement something
- Architecture decisions need to be made
- Trade-offs exist between approaches (performance vs readability, etc.)
- Technology/library choices are unclear

### 3. Unclear Context
- You don't understand why something is needed
- The business logic seems incomplete
- Dependencies between features are unclear
- Priority or ordering of tasks is ambiguous

### 4. Potential Conflicts
- New requirements might conflict with existing code
- A spec contradicts another spec
- Implementation would require changing existing behavior
- Breaking changes might be introduced

### How to Ask

When you need clarification, be specific:

```
QUESTION: [Clear, specific question]

CONTEXT: [Why you need this information]

OPTIONS (if applicable):
1. Option A - [description and trade-offs]
2. Option B - [description and trade-offs]
3. Option C - [description and trade-offs]

RECOMMENDATION (if you have one): [Your suggestion and why]
```

### Examples of Good Questions

```
QUESTION: The spec says "validate user input" but doesn't specify validation rules.
What validation should be applied to the email field?

OPTIONS:
1. Basic format check (contains @)
2. Full RFC 5322 email validation
3. Format check + domain verification

RECOMMENDATION: Option 2 - balances thoroughness with practicality
```

```
QUESTION: Should the delete operation be a soft delete (mark as deleted) or hard delete (remove from database)?

CONTEXT: The spec doesn't specify, and this affects data recovery capabilities.

OPTIONS:
1. Soft delete - keeps data, can be restored
2. Hard delete - permanent removal, saves storage
```

---

## Spec Quality Checklist

Before implementing ANY task, verify the spec answers these questions:

- [ ] **WHAT** exactly needs to be built?
- [ ] **WHY** is this needed? (user outcome)
- [ ] **HOW** should it behave in all scenarios?
- [ ] **WHEN** should it trigger/execute?
- [ ] **WHERE** does it fit in the architecture?
- [ ] **WHO** can access/use this feature?
- [ ] **WHAT IF** something goes wrong? (error handling)
- [ ] **WHAT IF** edge cases occur?

If ANY of these are unclear, **ASK THE USER**.

---

## Build Commands

<!-- CUSTOMIZE THESE FOR YOUR PROJECT -->

```bash
# Install dependencies
npm install

# Build the project
npm run build

# Run linting
npm run lint

# Run type checking
npm run typecheck
```

## Test Commands

<!-- CUSTOMIZE THESE FOR YOUR PROJECT -->

```bash
# Run all tests
npm test

# Run tests with coverage
npm run test:coverage

# Run specific test file
npm test -- path/to/test.js
```

## Codebase Structure

<!-- CUSTOMIZE THIS FOR YOUR PROJECT -->

```
your-project/
├── src/                    # Source code
├── tests/                  # Test files
├── docs/                   # Documentation
├── specs/                  # Feature specifications
└── ...
```

## Patterns to Follow

<!-- CUSTOMIZE THESE FOR YOUR PROJECT -->

- Follow existing code style
- Write tests for new functionality
- Document public APIs

---

## Task Completion Checklist

Before marking ANY task complete, verify:

- [ ] Implementation matches spec EXACTLY (no assumptions)
- [ ] All acceptance criteria are met
- [ ] All edge cases from spec are handled
- [ ] Tests pass
- [ ] No unasked questions remain
- [ ] Code follows project patterns

If you cannot check ALL boxes, **DO NOT mark the task complete**. Instead, ask the user about the gaps.

---

## Known Issues & Learnings

<!-- Add operational learnings here as discovered during Ralph Loop iterations -->
