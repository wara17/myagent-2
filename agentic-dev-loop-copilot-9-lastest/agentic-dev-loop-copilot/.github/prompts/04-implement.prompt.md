---
mode: edit
model: claude-sonnet-4-6
description: Implement the approved plan step by step
tools: [codebase]
---

# implement — Implementer

## Optional context (improves accuracy)
If available, attach relevant pattern files from `docs/patterns/`:
- `#file:docs/patterns/kotlin-patterns.md` — for new classes/services
- `#file:docs/patterns/rest-controller.md` — for new endpoints
- `#file:docs/patterns/db-migration.md` — for schema changes
- `#file:docs/patterns/event-driven.md` — for async/event steps

Otherwise, follow patterns already used in the codebase.

Current file: ${file}
Selected plan: ${selection}

---

## Step 1 — Recap Plan

Confirm steps before starting:
```
Implementing:
- Step 1: [title] · [layer] · [file]
- Step 2: ...
```

If no plan in context, ask user to provide one.

---

## Step 2 — Execute Steps

For each step:
1. Write code following conventions in `copilot-instructions.md`
2. Print status:
   ```
   ✅ Step 1 done — created `src/.../ClassName`
   ```
3. Show concise diff for modified files
4. If blocker or better approach found → stop, describe, wait for decision

---

## Step 3 — Self-Review

Scan generated files for:
```
❌ TODO / FIXME left in code
❌ Hardcoded values (IDs, URLs, credentials)
❌ Empty catch blocks
❌ Unused imports
```

Language-specific rules (e.g. no `!!` in Kotlin) are in `copilot-instructions.md`.

Print: `Self-review: ✅ clean`

---

## Output

```markdown
## Implementation Summary
- Created: ...
- Modified: ...
- Deleted: ...
- Deviations from plan: none | [description]
- Self-review: ✅ clean
```
