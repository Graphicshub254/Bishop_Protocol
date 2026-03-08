# Bishop_Protocol
## Portable AI Engineering OS — Clone & Go
## Repo: \github.com/Graphicshub254/Bishop_Protocol## Format: Markdown only — works with any CLI (Gemini, Claude, Cursor, Copilot)

---

## THE IDEA

One repo. Clone it. Run \setup.sh\. Any AI CLI you point at it becomes
instantly equipped with your exact engineering style, tools, MCP servers,
skills, and problem-solving framework.

\\ash
git clone https://github.com/Graphicshub254/Bishop_Protocol.git
cd Bishop_Protocol
bash setup.sh   # installs MCPs, tools, registers skills with Gemini CLI
\
From that moment, your AI CLI knows:
- Your design system (Bishop Protocol dark theme, mint/gold/navy)
- Your tech stack preferences (NestJS, Expo, PostgreSQL, TypeScript)
- Your MCP servers and how to use them
- Your problem-solving framework (micro-sessions, parallelisation contracts)
- Your pitfall database (everything that broke before, so it doesn't again)
- Your project patterns (monorepo, stub-first, tier-aware defaults)
- Your business context (BiasharaSmart, Kenya fintech, KRA, M-Pesa)

---

## REPO STRUCTURE

\Bishop_Protocol/
├── README.md                        ← This file
├── setup.sh                         ← One-command bootstrap
├── setup-windows.ps1                ← PowerShell version for WSL2 environments
│
├── IDENTITY.md                      ← Who Bishop is, what he builds, stack preferences
├── STYLE.md                         ← Bishop Protocol design system
├── PHILOSOPHY.md                    ← Engineering philosophy and decision principles
│
├── skills/
│   ├── README.md                    ← How to use skills
│   ├── backend/
│   │   ├── nestjs-patterns.md       ← Module/service/controller patterns
│   │   ├── typeorm-patterns.md      ← Entity design, migrations, queries
│   │   ├── api-design.md            ← REST conventions, error handling, pagination
│   │   └── security-patterns.md    ← Auth, encryption, rate limiting
│   ├── mobile/
│   │   ├── expo-patterns.md         ← Expo SDK 54 patterns, pitfalls, navigation
│   │   ├── react-native-ui.md       ← Bishop Protocol mobile components
│   │   └── i18n-patterns.md         ← i18next setup, typed keys, tier defaults
│   ├── infra/
│   │   ├── docker-patterns.md       ← Compose files, networking, WSL2 quirks
│   │   ├── observability.md         ← OTel, Prometheus, Grafana, Loki, Jaeger
│   │   └── database.md              ← PostgreSQL tuning, indexes, EXPLAIN
│   ├── ai-engineering/
│   │   ├── gemini-cli-patterns.md   ← Session management, brief format, parallelisation
│   │   ├── mcp-servers.md           ← All MCP servers, when to use each
│   │   ├── brief-writing.md         ← How to write Gemini session briefs
│   │   └── context-management.md   ← Anti-context-rot strategies
│   └── fintech-kenya/
│       ├── kra-etims.md             ← eTIMS API, PIN validation, NIL returns
│       ├── mpesa-daraja.md          ← Daraja API, STK push, reconciliation
│       ├── paye-calculator.md       ← Kenya tax bands, NHIF, NSSF, reliefs
│       └── carbon-credits.md        ← Kenya carbon market, ACMI, Gold Standard
│
├── mcp-servers/
│   ├── README.md
│   ├── settings.json.template       ← Drop into ~/.gemini/settings.json
│   ├── servers/
│   │   ├── gsd.md                   ← get-shit-done: context rot prevention
│   │   ├── bs-memory.md             ← Session memory: pitfalls, decisions, context
│   │   ├── aider-mcp.md             ← Surgical file edits via Aider
│   │   ├── context7.md              ← Accurate library docs (NestJS, Expo, etc.)
│   │   ├── sequential-thinking.md  ← Structured reasoning for complex problems
│   │   ├── postgres-pro.md          ← Live DB queries from CLI
│   │   ├── n8n-mcp.md               ← Build n8n workflows from CLI
│   │   ├── opentelemetry-mcp.md     ← Query Jaeger traces from CLI
│   │   └── playwright-mcp.md        ← Browser automation from CLI
│   └── install/
│       ├── install-all.sh           ← Installs all MCP servers
│       ├── install-windows.ps1      ← Windows/WSL2 version
│       └── verify.sh                ← Checks all MCPs are responding
│
├── pitfalls/
│   ├── README.md
│   ├── wsl2-pitfalls.md             ← WSL2 networking, port forwarding, paths
│   ├── powershell-pitfalls.md       ← PowerShell vs bash, heredoc, encoding
│   ├── nestjs-pitfalls.md           ← TypeORM gotchas, circular deps, auth
│   ├── expo-pitfalls.md             ← Metro, shared-types, Android BlurView
│   ├── postgres-pitfalls.md         ← psql auth, migrations, peer auth
│   └── gemini-cli-pitfalls.md       ← Rate limits, context rot, sub-agents
│
├── templates/
│   ├── brief-template.md            ← Standard Gemini session brief template
│   ├── micro-session-template.md   ← 15-min micro-session format
│   ├── checkpoint-template.ps1      ← progress.txt checkpoint PowerShell snippet
│   ├── git-commit-template.md       ← Commit message conventions
│   └── parallelisation-contract.md  ← Sub-agent parallelisation template
│
├── roadmaps/
│   ├── README.md
│   ├── fintech-kenya-roadmap.md     ← BiasharaSmart Phase 1–6 reference
│   ├── ai-engineering-roadmap.md    ← How to build any product with AI CLIs
│   └── carbon-market-roadmap.md     ← Kenya carbon credits expansion path
│
└── llms.txt                         ← GitMCP compatibility — AI reads this first
