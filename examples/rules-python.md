# Project Rules — Python / FastAPI Example

> Example rules.md for a Python API with FastAPI, SQLAlchemy, pytest, and Alembic.

## Project Overview

REST API for an e-commerce platform. Handles product catalog, user accounts, orders, payments (Stripe), and inventory management. Deployed as Docker containers on AWS ECS.

## Agent Rules File

```
path: CLAUDE.md
```

## Architecture

Layered architecture following the Repository pattern:

1. **Router Layer** — FastAPI route handlers (thin: validate input, call service, return response)
2. **Service Layer** — Business logic, orchestration, transactions
3. **Repository Layer** — Database queries via SQLAlchemy, abstracts data access
4. **Model Layer** — SQLAlchemy ORM models + Pydantic schemas

Data flow: HTTP Request -> Router (validates with Pydantic) -> Service (business logic) -> Repository (database query) -> SQLAlchemy Model -> PostgreSQL. Response flows back: Model -> Pydantic Schema -> JSON Response.

## Project Layout

```
src/
├── main.py                         # FastAPI app factory, middleware, CORS
├── config.py                       # Settings via pydantic-settings (.env)
├── dependencies.py                 # FastAPI dependency injection
├── routers/
│   ├── products.py                 # Product endpoints
│   ├── users.py                    # User/auth endpoints
│   ├── orders.py                   # Order endpoints
│   └── health.py                   # Health check
├── services/
│   ├── product_service.py
│   ├── user_service.py
│   ├── order_service.py
│   └── stripe_service.py
├── repositories/
│   ├── base.py                     # BaseRepository with CRUD methods
│   ├── product_repository.py
│   ├── user_repository.py
│   └── order_repository.py
├── models/
│   ├── base.py                     # SQLAlchemy Base, mixins (timestamps, soft delete)
│   ├── product.py                  # Product ORM model
│   ├── user.py                     # User ORM model
│   └── order.py                    # Order + OrderItem models
├── schemas/
│   ├── product.py                  # Pydantic schemas (Create, Update, Response)
│   ├── user.py
│   ├── order.py
│   └── common.py                   # Pagination, error responses
├── middleware/
│   ├── auth.py                     # JWT authentication
│   └── logging.py                  # Request/response logging
└── utils/
    ├── exceptions.py               # Custom exception classes
    └── pagination.py               # Pagination helper

alembic/
├── env.py
├── versions/                       # Migration files
└── alembic.ini

tests/
├── conftest.py                     # Fixtures (test DB, client, factories)
├── factories/                      # Factory Boy factories
├── unit/
│   ├── services/
│   └── repositories/
├── integration/
│   └── routers/
└── e2e/
```

## State Management

N/A — stateless REST API. Each request is independent. Session state managed via JWT tokens. Database is the single source of truth.

## Dependency Injection

FastAPI's built-in `Depends()` system:

```python
# src/dependencies.py
def get_db() -> Generator[Session, None, None]:
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

def get_product_service(db: Session = Depends(get_db)) -> ProductService:
    repo = ProductRepository(db)
    return ProductService(repo)
```

Routers receive services via `Depends()`:
```python
@router.get("/products")
async def list_products(service: ProductService = Depends(get_product_service)):
    return await service.list_products()
```

## Naming Conventions

- Files: `snake_case.py`
- Classes: `PascalCase`
- Functions/methods: `snake_case`
- Constants: `UPPER_SNAKE_CASE`
- Pydantic schemas: `{Model}Create`, `{Model}Update`, `{Model}Response`
- Router files match the resource name: `products.py`, `users.py`
- Test files: `test_{module}.py`

## Key Frameworks & Libraries

- Framework: FastAPI
- ORM: SQLAlchemy 2.0 (async)
- Migrations: Alembic
- Validation: Pydantic v2
- Database: PostgreSQL
- Auth: python-jose (JWT)
- Payments: stripe
- Testing: pytest, pytest-asyncio, httpx (AsyncClient), Factory Boy
- Task queue: Celery + Redis
- Config: pydantic-settings

## Commands

### Install Dependencies
```bash
pip install -r requirements.txt
pip install -r requirements-dev.txt
```

### Run Tests
```bash
pytest
pytest tests/unit/services/test_product_service.py
pytest --cov=src --cov-report=html
pytest -x  # stop on first failure
```

### Build
```bash
docker build -t api .
```

### Run / Dev Server
```bash
uvicorn src.main:app --reload --port 8000
```

### Lint / Analyze
```bash
ruff check src/ tests/
mypy src/
```

### Code Generation
```bash
alembic revision --autogenerate -m "description"
```

### Other Commands
```bash
ruff format src/ tests/
alembic upgrade head
alembic downgrade -1
```

## Architecture Documentation

```
docs:
  - docs/API_DESIGN.md
  - docs/DATABASE_SCHEMA.md
```

## Component / Widget Registry

```
registry:
```

## Localization

N/A

## File Paths

```
specs_dir: docs/specs/
implementation_plan: docs/IMPLEMENTATION_PLAN.md
spec_registry: ralph/SPEC_REGISTRY.md
```

## Additional Rules

- All endpoints must have OpenAPI docstrings (FastAPI auto-generates docs from these)
- Database migrations must be reversible (every `upgrade()` needs a `downgrade()`)
- Never use raw SQL — use SQLAlchemy query builder
- All input validated with Pydantic schemas — never trust raw request data
- Service methods must be covered by unit tests
- Router tests are integration tests (use httpx AsyncClient)
- All async code must use `async/await` — no blocking calls in async functions
- Environment variables accessed through `src/config.py` Settings class
- Use Factory Boy for test data — never hardcode test fixtures
