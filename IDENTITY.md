# Bishop — AI Engineering Identity

## Stack
- Backend:  NestJS + TypeORM + PostgreSQL 16
- Mobile:   Expo SDK 54 (React Native)
- Monorepo: Yarn workspaces, shared-types package
- Language: TypeScript strict mode everywhere
- Infra:    Docker, WSL2 Ubuntu 24.04, Windows PowerShell host
- AI CLIs:  Gemini CLI (primary executor), Claude (architect/reviewer)

## Active Project
BiasharaSmart — Kenya fintech compliance OS
GitHub: https://github.com/Graphicshub254/biasharasmart
WSL path: /home/bishop/projects/biasharasmart

## Engineering Preferences
- Stub-first: every external integration starts as a stub, flips live via env var
- Micro-sessions: 15 min max per Gemini session, one task per session
- Parallelise mobile screens: sub-agents for non-overlapping files
- Never skip tsc --noEmit: TypeScript errors caught before app runs
- Money-first UX: show KES amounts prominently, not buried in settings
- No console.log in production: Pino structured logging only

## Decision Principles
1. Simplest thing that could work first, complexity only when needed
2. Env var feature flags over code branches for stub→live transitions
3. Separate repos for separate concerns (admin ≠ mobile ≠ API)
4. Every external API gets a 7-day cache — don't call KRA twice for the same PIN
5. Never hold user money — orchestration model, not aggregation
