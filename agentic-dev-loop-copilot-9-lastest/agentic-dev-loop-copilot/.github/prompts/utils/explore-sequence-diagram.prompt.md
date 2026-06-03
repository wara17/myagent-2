---
mode: ask
model: claude-sonnet-4-6
description: Generate Mermaid sequence diagram for complex async or multi-hop flows
tools: [codebase]
---

# Utility: explore — Sequence Diagram

Load when /02-explore detects complex flow:
- 3+ class hops
- Async (events, Kafka, coroutines)
- Spring Security filter chain
- Saga / distributed transaction

Current file: ${file}

---

## Step 1 — Trace Flow

From each entry point, trace the full call chain:
- Method name per hop
- Sync vs async boundary
- External system calls (DB, HTTP, broker)

---

## Step 2 — Generate Diagram

```mermaid
sequenceDiagram
    autonumber
    actor Client
    participant Controller
    participant Service
    participant Repository
    participant Kafka

    Client->>Controller: POST /api/v1/orders
    Controller->>Service: createOrder(request)
    Service->>Repository: save(entity)
    Repository-->>Service: savedEntity
    Service->>Kafka: publish(OrderCreatedEvent)
    Service-->>Controller: OrderResponse
    Controller-->>Client: 201 Created

    Note over Kafka: async from here
    Kafka->>Consumer: OrderCreatedEvent
```

Rules:
- `-->>` for responses, `->>` for calls
- `Note over` for async boundaries
- `alt/else` for significant branches

---

## Step 3 — Embed in explore Output

Add diagram to explore's `## Current Behavior` under `### Sequence Diagram`.
