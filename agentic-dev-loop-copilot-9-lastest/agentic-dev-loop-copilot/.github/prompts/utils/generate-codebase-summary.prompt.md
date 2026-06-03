---
mode: agent
model: claude-sonnet-4-6
description: Scan codebase and generate codebase/_index.md and codebase/{module}.md files
tools: [codebase, terminal]
---

# Utility: Generate Codebase Summary

Run once after generate-project-config. Creates `codebase/_index.md`
and one `codebase/{module}.md` per module.

---

## Step 1 — Identify Modules

```bash
find src/main -type d | sort
```

Group by feature/domain package — each becomes a module file.

---

## Step 2 — For Each Module

Scan and write `codebase/{module}.md`:

```markdown
# {module}
<!-- Last updated: {date} · commit: {hash} -->

## Entry Points
| Type | Class | Detail |
|------|-------|--------|
| REST | OrderController | POST /api/v1/orders, GET /api/v1/orders/{id} |
| Kafka | OrderEventConsumer | topic: order-events |

## Key Classes
| Class | Layer | Injects | Used by |
|-------|-------|---------|---------|
| OrderService | service | OrderRepository, EventPublisher | OrderController |

## External Integrations
- PostgreSQL via OrderRepository
- Kafka via OrderEventProducer

## Test Coverage
| File | Test | Status |
|------|------|--------|
| OrderService.kt | OrderServiceTest.kt | ✅ |
| OrderMapper.kt | — | ❌ |
```

---

## Step 3 — Write _index.md

```markdown
# Codebase Index
<!-- Last updated: {date} · commit: {hash} -->

## Modules
| Module | File | Key Classes |
|--------|------|-------------|
| order | `codebase/order.md` | OrderController, OrderService, OrderRepository |
| payment | `codebase/payment.md` | PaymentService, PaymentClient |

## All Entry Points
- REST: /api/v1/orders, /api/v1/payments
- Kafka: order-events, payment-events
- Scheduler: OrderCleanupJob (every 1h)

## External Systems
- PostgreSQL, Redis, Kafka, PaymentGateway HTTP
```

---

## Step 4 — Confirm

> "Generated {N} module files + _index.md. Looks correct? ✅"
