---
mode: ask
model: claude-haiku-4-5
description: Pattern hints for db-migration — loaded by implement when needed
---


# Pattern: DB Migration

Hints for Flyway/Liquibase migration steps.
Skip if project uses a different migration tool.

## Flyway Naming
```
V{version}__{description}.sql
V002__add_status_column_to_orders.sql
```

## SQL Template
```sql
-- V002__add_status_column_to_orders.sql
-- Adds order status to support new state machine (Story 1)

ALTER TABLE orders ADD COLUMN status VARCHAR(50) NOT NULL DEFAULT 'PENDING';
CREATE INDEX idx_orders_status ON orders(status);
```

## Verify After Apply
```bash
./gradlew flywayMigrate
./gradlew flywayInfo
```

## Rollback Note
Flyway Community doesn't support auto-rollback.
Always note manual rollback SQL in a comment at the top of the migration file:
```sql
-- Rollback: ALTER TABLE orders DROP COLUMN status;
```
