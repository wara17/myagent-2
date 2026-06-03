#!/bin/bash
PROMPT_FILE=".github/prompts/04-implement.prompt.md"
MODEL=$(grep "^model:" "$PROMPT_FILE" 2>/dev/null | awk '{print $2}')
MODEL=${MODEL:-gpt-4.1-mini}
CONTENT=$(cat "$PROMPT_FILE")
INDEX=$(cat codebase/_index.md 2>/dev/null || echo "")
PROMPT="$CONTENT"
[ -n "$INDEX" ] && PROMPT="$PROMPT

--- CODEBASE INDEX ---
$INDEX"
[ -n "$1" ] && PROMPT="$PROMPT

--- INPUT ---
$*"
echo "$PROMPT" | gh copilot chat --model "$MODEL"
