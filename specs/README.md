# How to Write Specs

Create one `.md` file per feature/topic in this directory. Specs define what needs to be built and serve as the source of truth for the Ralph Loop.

## Template

```markdown
# Feature Name

## Overview
Brief description of what this feature does.

## User Outcome
What should users be able to accomplish with this feature?

## Acceptance Criteria
- [ ] Criterion 1
- [ ] Criterion 2
- [ ] Criterion 3

## Technical Requirements

### Components
- What needs to be created or modified
- Dependencies required

### Data/State
- Data structures needed
- State management considerations

### Business Logic
- Validation rules
- Calculations
- State transitions

## Edge Cases
- Handle scenario X
- Handle scenario Y
- Error handling for Z

## Dependencies
- Requires feature A to be completed first
- Uses component B

## Examples

### Input
```json
{
  "param": "value"
}
```

### Output
```json
{
  "success": true,
  "data": {}
}
```
```

## Guidelines

1. **Be Specific**: Include exact field names, types, and constraints
2. **Be Complete**: Cover all acceptance criteria and edge cases
3. **Be Testable**: Each criterion should be verifiable
4. **Reference Existing Patterns**: Point to similar features for consistency
5. **Update as Needed**: Specs are living documents
