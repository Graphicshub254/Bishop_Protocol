# Bishop Protocol Design System

## Colors
```
navy:   #0B1A2A   ← primary background
mint:   #2AF598   ← primary accent, CTAs, success states
gold:   #D4AF37   ← secondary accent, warnings, premium features
danger: #FF3B30   ← errors, destructive actions
white:  #FFFFFF   ← primary text
white60: rgba(255,255,255,0.6)  ← secondary text
white40: rgba(255,255,255,0.4)  ← tertiary text, labels
```

## Glass Card Pattern
```
background: rgba(15,34,55,0.92)
border: 1px solid rgba(255,255,255,0.1)
border-radius: 24px
backdrop-filter: blur(20px)   ← iOS/web only
-webkit-backdrop-filter: blur(20px)  ← always add prefix
Android fallback: rgba(15,34,55,0.95) solid — NO BlurView on Android
```

## Typography
```
hero:    36px bold  — page titles
title:   24px bold  — section headers
money:   28px mint  — KES amounts (always monospace)
body:    16px       — main content
caption: 13px white60 — supporting text
label:   11px white40 uppercase tracking-wider — section labels
```

## Spacing
```
grid: 8px base unit
card padding: 20px
section gap: 24px
button height: 64px (primary CTA)
```

## Animations
```
slide-up + fade-in: translateY(20px) → 0, opacity 0 → 1
duration: 300ms ease-out
React Native: Reanimated (native thread) — NOT Animated API
Stagger list items: 50ms delay per item
```

## Mobile Patterns
```
FAB: 72px circle, mint background, bottom-right
Progress bars: mint fill, animated on mount, rounded caps
Status badges: pill shape, colored border + background tint
MoneyAmount: always KES prefix, always comma-formatted, mint color
```
