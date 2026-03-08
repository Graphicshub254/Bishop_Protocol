# [TASK ID] — [Task Name]
## [Project] Phase [N]
## Status: READY TO RUN

---

## SESSION PROTOCOL

```
/gsd:resume-work
Use bs-memory__memory_boot
Use aider-mcp__aider_status
```

---

## ENVIRONMENT RULES

- All Linux commands: `wsl -d Ubuntu -- bash -c "..."`
- psql: `sudo -u postgres psql -d [DB] -c '\pset pager off' -c 'SQL'`
- git: `git --no-pager ...`
- Files: write_file tool ONLY — never heredoc
- progress.txt: Add-Member -Force ONLY
- Sub-agents: full MCP prefix always

---

## SKILL ACTIVATIONS

```
[List relevant skills and when to trigger them]
```

---

## WHAT THIS SESSION BUILDS

[One paragraph description]

---

## DATABASE MIGRATION

[SQL commands wrapped in powershell psql pattern]

---

## BACKEND — [N] FILES

[File by file, with full code]

---

## MOBILE — [N] SCREENS

[Sub-agent contracts if parallel]

---

## BUILD VERIFICATION

[Specific commands to confirm it works]

---

## CHECKPOINT

[progress.txt PowerShell snippet]

---

## GIT COMMIT

[Commit message]

---

## SESSION CLOSE

[bs-memory calls]
