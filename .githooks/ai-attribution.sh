#!/bin/sh
# Shared rules for AI attribution checks.
FARIS_NAME="Faris Irfan"
FARIS_EMAIL="237399630+kroevasuperadmin@users.noreply.github.com"
AI_TERMS='claude|anthropic|codex|openai|chatgpt|devin|cognition|cursor|copilot|kiro|grok|manus|gemini|\[bot\]'
AI_LINE_RE="^[[:space:]]*co-authored-by:.*(${AI_TERMS})|^[^[:alnum:]]*generated (with|by)[^[:alnum:]]*.*(${AI_TERMS})"
