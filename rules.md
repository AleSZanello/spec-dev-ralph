# Project Rules

> This file tells Ralph Loop agents how your project is structured.
> Fill in every section. Agents read this before every session to understand
> your project's architecture, conventions, and commands.
>
> Keep this file under 200 lines for optimal agent context usage.

## Project Overview

<!-- One paragraph describing what this project is, what it does, and who it's for. -->

## Agent Rules File

<!-- Path to your project's agent instructions file, if one exists.
     Examples: CLAUDE.md, .cursorrules, .github/copilot-instructions.md, AGENTS.md
     Agents will read this file at the start of every session for additional context.
     Leave the path empty if you don't have one. -->

```
path:
```

## Architecture

<!-- Describe your project's architecture pattern and data flow.
     Examples: Clean Architecture, MVC, MVVM, Hexagonal, Monolith, Microservices, Layered.
     Include layer descriptions and how data flows between them.
     Example: "User action -> Controller -> Service -> Repository -> Database" -->

## Project Layout

<!-- Show your directory tree with annotations explaining each folder's purpose.
     Only include the important directories — not every single file. -->

```
src/
├── ...
```

## State Management

<!-- What pattern does your project use for state management?
     Examples: Redux, BLoC, Zustand, MobX, Vuex, Context API, Pinia, NgRx, none.
     Describe the data flow: events/actions -> store/reducer/bloc -> state -> UI.
     Include file naming conventions for state-related files.
     Write "N/A" if your project has no state management layer. -->

## Dependency Injection

<!-- How are dependencies wired together?
     Examples: manual registration, GetIt, InversifyJS, Spring IoC, Dagger, none.
     Where is the DI configuration file?
     Write "N/A" if your project doesn't use DI. -->

## Naming Conventions

<!-- File naming: snake_case, camelCase, PascalCase, kebab-case?
     Class/function naming conventions.
     Module/feature naming patterns.
     Any project-specific terminology the agents must use.
     Example: "Use 'Flavor' instead of 'Religion', 'Wisdom' instead of 'Prayer'." -->

## Key Frameworks & Libraries

<!-- List the major dependencies and their purpose. Example:
     - State: flutter_bloc
     - HTTP: axios
     - ORM: prisma
     - Auth: firebase_auth
     - Testing: jest, supertest -->

## Commands

### Install Dependencies
```bash

```

### Run Tests
```bash
# Run all tests

# Run a single test file

# Run with coverage

```

### Build
```bash

```

### Run / Dev Server
```bash

```

### Lint / Analyze
```bash

```

### Code Generation
```bash
# Run code generators (leave blank if none)

```

### Other Commands
```bash
# Format, migrate, seed, deploy, etc.

```

## Architecture Documentation

<!-- Paths to architecture docs that agents should read before writing specs or code.
     These might describe patterns, conventions, API contracts, or design decisions.
     Leave blank if rules.md covers everything. -->

```
docs:
  -
```

## Component / Widget Registry

<!-- Path to a component registry file that tracks reusable UI components.
     Agents check this before creating new components to avoid duplicates.
     Leave blank if your project doesn't maintain one. -->

```
registry:
```

## Localization

<!-- How does i18n work in this project?
     - Where are translation files stored? What format (JSON, YAML, .properties, .arb)?
     - Are there merge or generation steps?
     - What is the key format? (e.g., "feature_name.key_name")
     Write "N/A" if the project doesn't use i18n. -->

## File Paths

<!-- Where Ralph should look for and create spec-related files.
     These paths are relative to the project root. -->

```
specs_dir: docs/specs/
implementation_plan: docs/IMPLEMENTATION_PLAN.md
spec_registry: ralph/SPEC_REGISTRY.md
```

## Additional Rules

<!-- Any other project-specific rules that agents must follow. Examples:
     - Always use relative imports
     - Never import from internal packages directly
     - All API endpoints must have OpenAPI annotations
     - Database migrations must be reversible
     - All public functions must have doc comments -->
