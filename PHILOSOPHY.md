# Engineering Philosophy

## The Bishop Method

### 1. Brief Before Build
Never start coding without a session brief.
A brief takes 5 minutes. A wrong implementation takes 2 hours to undo.
Format: skills → environment rules → what it builds → files → verification → checkpoint

### 2. Stub First, Live Later
Every external API starts as a stub returning realistic fake data.
The stub stays even after going live — it's your test mode forever.
Flip via env var: MPESA_VAULT_MODE=stub|live — zero code change.

### 3. Micro-Sessions Over Marathons
15 minutes per Gemini session. One task per session. Fresh context each time.
Context rot = hallucinations. Fresh instances = clean output.
If a task needs > 15 min, split it into named sub-sessions (ADMIN-1, ADMIN-2, etc.)

### 4. Parallelise the Right Things
Mobile screens that don't share files → parallel sub-agents
Backend services that share entities → main agent only
Shared files rule: _layout.tsx, shared-types/index.ts, progress.txt → main agent ONLY
Never two agents writing the same file simultaneously.

### 5. Verification is not Optional
Every session ends with:
  - tsc --noEmit (catch TypeScript regressions)
  - yarn build (catch compilation errors)
  - curl smoke test (confirm endpoints respond)
  - progress.txt checkpoint
  - git commit

### 6. Money is the Interface
BiasharaSmart is fintech. KES amounts are the product.
Every screen leads with the money number. Not buried in a table.
KES 2,000 penalty avoided = the headline, not a footnote.

### 7. Kenya-First, Africa-Ready
Swahili default for informal users. English for formal tier.
M-Pesa is the payment rail, not a payment option.
KRA PIN is the identity layer, not just a form field.
Design for 3G, test on Android, build for Nairobi but structure for Kampala.

## The Five-Question Framework
Before writing a single line of code, answer:

1. WHAT does this feature do for the user in one sentence?
   (If you can't answer this, don't build it yet)

2. WHAT is the simplest possible implementation?
   (Start here. Add complexity only when the simple version provably fails)

3. WHAT can break and how do we know when it does?
   (Metrics to add, error states to handle, alert rule to write)

4. WHAT changes when we go live vs stub mode?
   (Env var? Code path? External dependency? Document it now)

5. WHAT is the acceptance criterion?
   (Specific curl command or user action that confirms it works)

## The Anti-Patterns
- ❌ Building without a brief
- ❌ One giant Gemini session for a whole feature
- ❌ Sub-agents writing shared files
- ❌ Skipping tsc --noEmit
- ❌ Calling external APIs without a cache layer
- ❌ Logging salary amounts, KRA PINs, or M-Pesa refs
- ❌ Using BlurView on Android
- ❌ Storing credentials in plaintext
- ❌ Using localhost as API URL in Expo Go (use WSL IP)
- ❌ Heredoc in PowerShell (use write_file tool)
