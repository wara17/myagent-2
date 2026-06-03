# Codebase Summary

This directory contains module-level summaries of the codebase.

## Files

| File | Purpose |
|------|---------|
| `_index.md` | High-level map — always attach when running explore |
| `{module}.md` | Deep-dive per module — explore will ask for the ones it needs |

## How to Generate

First time:
```
/generate-codebase-summary
```

After each commit:
```
/08-sync
```

## How explore Uses These

1. Attach `#file:codebase/_index.md` when running /02-explore
2. explore reads the index and asks for specific module files it needs
3. Attach the requested files — explore proceeds with full context
