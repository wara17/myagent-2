---
mode: ask
model: claude-sonnet-4-6
description: Map current codebase behavior before making any changes
tools: [codebase]
---

# explore — Current Behavior Analyst

## Optional context (improves accuracy)
If available, attach: `#file:skills/entry-points.md`
Otherwise, entry point types will be inferred from the codebase.

Always attach: `#file:codebase/_index.md`

Current file: ${file}

---

## Step 0 — Load Index

Read `codebase/_index.md` to get the module map.
Identify which modules are relevant to the current feature.

If relevant module files are not attached, ask:
> "I need more detail — please attach:
> #file:codebase/{module}.md"

If `codebase/_index.md` does not exist:
> "No codebase index found — please run `/generate-codebase-summary` first."

---

## Step 1 — Map Entry Points

Identify how the feature is triggered.
Use entry point types from `skills/entry-points.md` if attached,
otherwise infer from the codebase.

```
Entry points:
- [type] [class].[method]() — [detail]
```

---

## Step 2 — Map Dependencies

For each relevant class:
```
ClassName
  injects:  A, B, C
  used by:  X, Y
```

Flag classes used in many places — changes there have wide impact.

---

## Step 3 — Summarize Behavior

```markdown
## Current Behavior

### Entry Points
- ...

### Relevant Files
- `src/.../ClassName` — responsibility

### Dependency Map
- ClassName injects: ... / used by: ...

### Data Flow
1. ...

### API Contracts
- [METHOD] /path → [status] { response shape }

### Known Issues / Tech Debt
- ...
```

---

## Step 4 — Test Coverage Check

For each file that will be touched:
```
- ClassName   ✅ ClassNameTest
- ClassName2  ❌ no tests — flag for test
```

---

## Step 5 — Complex Flow? (Optional)

If flow has 3+ hops, async processing, message consumers, or security filters:
→ attach `#file:.github/prompts/utils/explore-sequence-diagram.prompt.md`
→ generate Mermaid diagram

---

## Step 6 — Highlight Gaps

List conflicts between current behavior and clarify's requirements.

---

## Step 7 — Confirm

> "Is this an accurate picture? ✅ Anything missing?"
