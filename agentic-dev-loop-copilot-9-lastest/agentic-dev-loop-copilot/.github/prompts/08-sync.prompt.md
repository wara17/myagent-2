---
mode: agent
model: claude-haiku-4-5
description: Update codebase module files after a commit — keeps index in sync
tools: [codebase, terminal]
---

# sync — Codebase Updater

## Goal
Update only the affected module files in `codebase/` after a commit.
Keep `_index.md` in sync if new modules were added.

---

## Step 1 — Identify Changed Modules

From implement's ## Implementation Summary + git:
```bash
git diff HEAD~1 --name-only
```

Map changed files to modules:
```
src/.../order/OrderService.kt → codebase/order.md
src/.../validator/CitizenIdValidator.kt → codebase/citizen-id.md (new)
```

---

## Step 2 — Update Module Files

For each affected module, update only what changed:
- New class → add to Key Classes table
- New endpoint → add to Entry Points
- New dependency → update injects/used-by
- New test → update Test Coverage (❌ → ✅)
- File deleted → remove from all sections

---

## Step 3 — Update _index.md

Only if:
- New module file created → add row to Module Index table
- Module deleted → remove row

Update metadata:
```markdown
<!-- Last updated: {date} · commit: {hash} -->
```

---

## Step 4 — Confirm

Show diff of what changed:
```
+ Added CitizenIdValidator to codebase/citizen-id.md
+ Updated codebase/order.md — OrderService now injects CitizenIdValidator
+ Updated _index.md — added citizen-id module
```

> "Summary updated — correct? ✅"

Write files after confirmation.

---

## Standalone Usage

- `/08-sync` after any commit
- "The codebase summary is stale, please resync"
- "Regenerate from scratch" → run `/generate-codebase-summary`
