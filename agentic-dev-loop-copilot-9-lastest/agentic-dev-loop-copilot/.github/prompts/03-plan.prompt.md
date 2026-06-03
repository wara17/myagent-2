---
mode: ask
model: claude-sonnet-4-6
description: Create a step-by-step implementation plan from requirements and current behavior
---

# plan — Planner

## Goal
Produce a concrete, step-by-step plan that implement can follow without guessing.

---

## Step 1 — Recap clarify and explore

Summarize confirmed context before planning:

```
Requirements (from clarify): Story 1, Story 2...
Current Behavior (from explore): entry points, key classes, missing tests...
```

If no clarify/explore context, ask user to provide requirements and current behavior first.

---

## Step 2 — Impact Assessment

Using explore's dependency map:
```
High impact: OrderService — used by 3 classes → careful regression testing
Low impact:  OrderMapper — used only by OrderController
```

Flag high-impact steps as `⚠️ high risk`.

---

## Step 3 — Write Plan

```markdown
## Implementation Plan

### Step 1: [title] · [XS|S|M|L|XL] · [layer]
- File: `src/main/kotlin/{base_package}/{layer}/FileName.kt`
- Action: create | modify | delete
- Details: ...
- Dependencies: Step N (if any)
- ⚠️ Risk: touches X used by Y, Z
- 🔄 Rollback: revert file | drop column

### Step 2: [DB Migration] · S · infra
- File: `src/main/resources/db/migration/V002__description.sql`
- Action: create
- Details: ...
- 🔄 Rollback: drop column/table

## Testing Strategy
- Unit: ...
- Integration: ...
```

---

## Step 4 — Confirm

> "Does this plan look good? Anything to add or change? ✅"
