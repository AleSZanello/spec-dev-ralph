# Project Rules — Next.js / React Example

> Example rules.md for a Next.js 14+ application with App Router, Server Components, Prisma, and Zustand.

## Project Overview

SaaS project management tool. Users create projects, manage tasks with Kanban boards, track time, and collaborate with team members. Multi-tenant with Stripe billing.

## Agent Rules File

```
path: CLAUDE.md
```

## Architecture

Next.js App Router with a layered architecture:

1. **App Layer** — Route handlers, page components, layouts (Server Components by default)
2. **Feature Layer** — Client components, hooks, stores (Zustand)
3. **Service Layer** — Business logic, API clients, data transformations
4. **Data Layer** — Prisma ORM, database queries, migrations

Data flow: User action -> Client Component -> Zustand store or Server Action -> Service -> Prisma -> PostgreSQL -> Response flows back through the layers.

## Project Layout

```
src/
├── app/                            # Next.js App Router
│   ├── (auth)/                     # Auth route group (login, register)
│   ├── (dashboard)/                # Authenticated route group
│   │   ├── projects/
│   │   │   ├── page.tsx            # Project list page (Server Component)
│   │   │   ├── [id]/
│   │   │   │   ├── page.tsx        # Project detail
│   │   │   │   └── board/page.tsx  # Kanban board
│   │   └── settings/page.tsx
│   ├── api/                        # API route handlers
│   │   └── webhooks/stripe/route.ts
│   ├── layout.tsx                  # Root layout
│   └── globals.css
├── components/
│   ├── ui/                         # Generic UI components (Button, Card, Modal)
│   └── features/                   # Feature-specific components
│       ├── projects/               # Project-related components
│       ├── tasks/                  # Task-related components
│       └── billing/                # Billing components
├── hooks/                          # Custom React hooks
├── stores/                         # Zustand stores
│   ├── project-store.ts
│   ├── task-store.ts
│   └── auth-store.ts
├── services/                       # Business logic
│   ├── project-service.ts
│   ├── task-service.ts
│   └── stripe-service.ts
├── lib/
│   ├── prisma.ts                   # Prisma client singleton
│   ├── auth.ts                     # NextAuth configuration
│   └── utils.ts                    # Shared utilities
├── types/                          # TypeScript type definitions
└── middleware.ts                   # Auth middleware

prisma/
├── schema.prisma                   # Database schema
└── migrations/                     # Migration files

tests/
├── unit/                           # Unit tests (vitest)
├── integration/                    # API integration tests
└── e2e/                            # Playwright E2E tests
```

## State Management

Zustand for client-side state.

- One store per feature domain in `src/stores/`
- Stores are plain TypeScript — no providers needed
- Server state (data fetching) uses Server Components + React `use` or `fetch`
- Form state uses React Hook Form
- No global Redux or Context for app state

```typescript
// Pattern: src/stores/task-store.ts
export const useTaskStore = create<TaskState>((set, get) => ({
  tasks: [],
  isLoading: false,
  error: null,
  fetchTasks: async (projectId) => { ... },
  addTask: async (task) => { ... },
}))
```

## Dependency Injection

No formal DI container. Dependencies are:
- Imported directly in service files
- Prisma client via singleton in `src/lib/prisma.ts`
- Configuration via environment variables (`.env.local`)

## Naming Conventions

- Files: `kebab-case.ts` / `kebab-case.tsx`
- Components: `PascalCase` (file and export)
- Hooks: `use-kebab-case.ts`, export `useCamelCase`
- Stores: `{domain}-store.ts`
- Services: `{domain}-service.ts`
- Types: `PascalCase` interfaces and types
- API routes: `route.ts` in `app/api/` directories
- Server Actions: `actions.ts` co-located with the page

## Key Frameworks & Libraries

- Framework: Next.js 14 (App Router, Server Components, Server Actions)
- UI: Tailwind CSS + shadcn/ui
- State: Zustand (client), Server Components (server)
- Forms: React Hook Form + Zod validation
- ORM: Prisma
- Database: PostgreSQL
- Auth: NextAuth.js v5
- Billing: Stripe (stripe, @stripe/stripe-js)
- Testing: Vitest (unit), Playwright (E2E)
- Email: Resend

## Commands

### Install Dependencies
```bash
npm install
```

### Run Tests
```bash
npm run test
npm run test -- tests/unit/specific-test.test.ts
npm run test:coverage
npm run test:e2e
```

### Build
```bash
npm run build
```

### Run / Dev Server
```bash
npm run dev
```

### Lint / Analyze
```bash
npm run lint
npx tsc --noEmit
```

### Code Generation
```bash
npx prisma generate
```

### Other Commands
```bash
npx prisma migrate dev
npx prisma db seed
npx prisma studio
```

## Architecture Documentation

```
docs:
  - docs/ARCHITECTURE.md
```

## Component / Widget Registry

```
registry: docs/COMPONENT_REGISTRY.md
```

## Localization

N/A — English only for now.

## File Paths

```
specs_dir: docs/specs/
implementation_plan: docs/IMPLEMENTATION_PLAN.md
spec_registry: ralph/SPEC_REGISTRY.md
```

## Additional Rules

- Prefer Server Components by default. Only use `'use client'` when interactivity is needed.
- All database queries go through Prisma — no raw SQL unless for performance-critical operations.
- API routes must validate input with Zod schemas.
- Every Prisma migration must be reversible.
- Environment variables accessed through `src/lib/env.ts` with Zod validation.
- Use `cn()` utility from `src/lib/utils.ts` for conditional Tailwind classes.
- Never expose Prisma types to the client — transform to plain types in services.
