# Parallelisation Contract Template

## MAIN AGENT FIRST:
[List sequential backend tasks that must complete before parallelising]

## PARALLEL SUB-AGENTS (trigger after main completes):
  Sub-Agent A: [file path] ONLY — [what it builds]
  Sub-Agent B: [file path] ONLY — [what it builds]
  Sub-Agent C: [file path] ONLY — [what it builds]

## SHARED FILES — MAIN AGENT ONLY (never sub-agents):
  - packages/shared-types/src/index.ts
  - apps/mobile/app/_layout.tsx
  - apps/mobile/app/(tabs)/more.tsx
  - progress.txt

## MAIN AGENT AFTER all sub-agents complete:
  - Update shared files listed above
  - Run: tsc --noEmit (catch all regressions)
  - Update progress.txt checkpoint
  - Git commit

## SUB-AGENT TRIGGER INSTRUCTION:
```
Using N parallel sub-agents, build the [X] screens simultaneously.
Sub-Agent A: [path] only
Sub-Agent B: [path] only
No sub-agent touches _layout.tsx, shared-types, or progress.txt.
All sub-agents use Bishop Protocol design system and ui-ux-pro-max patterns.
All sub-agents use full MCP prefix for tool calls.
```
