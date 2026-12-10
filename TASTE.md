# TASTE.md

Personal UI, UX, motion, visual craft, and agent interaction taste specification for Ryanda.
Canonical source of truth across all coding agents and repositories.

---

## 0. Mandatory Agent Protocol

1. **Mandatory pre-flight read:** Any AI agent performing UI, UX, CSS, layout, copywriting, component, motion, or visual mockup work MUST read this file (`TASTE.md` or `~/.taste/TASTE.md`) in full before planning, editing, or proposing designs. Do not summarize from memory.
2. **Scope & precedence:** Apply these rules across every route, component, drawer, modal, and theme (Light and Dark) unless explicitly overridden by a direct prompt in the active session or stricter project accessibility/security rules.
3. **Systemic sweep rule:** Whenever the owner shares a cropped screenshot highlighting a visual or interaction flaw (e.g., dark border weight, stray subtitle, boxed row button), treat it as a systemic bug across the entire codebase. Audit and fix every matching component and route in one pass, not only the cropped example.
4. **Living Taste Update Proposal Protocol (Propose, Never Silently Mutate):**
   - **When to trigger:** During a session, if the owner states a new preference, critique, or micro-pattern that:
     1. Is not already covered by `TASTE.md` (or sharpens an existing rule), AND
     2. Represents a durable, reusable taste principle across projects (not a one-off domain value, route name, or bug fix).
   - **How to execute:** Finish the active task cleanly first. Then append a concise **`Taste Update Proposal`** section at the end of the final response:
     - **Proposed Rule:** 1-2 concrete lines ready to paste into the matching section of `TASTE.md`.
     - **Why:** 1 sentence explaining what triggered it.
     - **Ask Confirmation:** Explicit yes/no question asking whether to save the rule into `TASTE.md`.
   - **Hard guard:** Never edit `TASTE.md` or push updates silently without explicit owner confirmation. Consolidate overlapping rules to keep this file concise and within cross-agent rule budgets.

---

## 1. Communication & Collaboration Style

- **Language mirroring:** Reply in the owner's chat language (Indonesian when prompted in Indonesian); keep code, file names, identifiers, and source comments in English.
- **Brief, visual-first prompts:** Treat short conversational messages (`"gas"`, `"no kotak"`) paired with tight screenshot crops as high-precision directional steers. Infer the full intent accurately without asking bloated clarification questionnaires unless an architectural direction is genuinely ambiguous.
- **Anti-safe defaults:** Never settle for a "safe average AI dashboard" aesthetic. When a layout or widget choice feels generic, propose meaningful functional alternatives rather than superficial color swaps.

---

## 2. Information Architecture & Anti-Slop

- **Zero ornamental metadata:** Remove fake, decorative, or redundant micro-labels that add zero decision value (e.g., meaningless `Last 30 days` card kickers, duplicate `Edge p50` corner labels when latency is already displayed, or filler status pills).
- **Zero decorative page subtitles:** Omit generic `.page-subtitle` / explanatory taglines under page `<h1>` titles on workspace views. Let headings and real actions carry the hierarchy.
- **Minimal cards:** Keep regional, status, and metric cards stripped to high-signal values and direct actions. Remove decorative dividers, filler captions, and visual clutter.
- **Real utility over stat padding:** Prefer active interactive utilities (e.g., an inline **Live Payload Probe** console/sender) over passive stat cards that merely occupy grid slots.
- **Terse copy and headlines:** One short claim plus one proof or action per block, and hero headlines at roughly 40 characters or less that stand alone without a subtitle. Cut filler words instead of writing a paragraph that explains the mechanism behind a control.
- **Eyebrows and subtitles deleted by default:** An eyebrow or subtitle survives only when removing it would lose decision-critical information that exists nowhere else on the screen, or when its position is required by the control it explains (for example, a form field hint).
- **No box-in-box stacking:** At most two bordered surface layers on screen. Separate with spacing, hairline dividers, and tint steps instead of nested bordered cards. Reserve bordered boxes for functional objects (app windows, inputs, dialogs, tables).

---

## 3. Surfaces, Borders, Controls & Typography

- **Full monochrome palette:** Default to neutral cool grey-white surfaces, never warm cream or paper tones. Ink is the only accent; semantic colors (red, green) appear only inside feedback states such as errors and success panels.
- **Subtle hairline borders only:** Never use heavy, stark black (`pekat`) border strokes in light mode on cards, inputs, search fields, popovers, drawers, or action controls. Keep borders delicate hairline weight, and remove borders completely on lightweight icon triggers (e.g., topbar notification bell) where spacing already frames the control.
- **Borderless icon-only repeating actions ("no kotak"):** Repeating action controls inside table rows or stacked lists (`View`, `Inspect`, `Payload`, `Copy`, `Revoke`) MUST render as borderless, backgroundless icon-only buttons (`transparent` fill, zero border, crisp `15px` stroke icons, `min-inline-size: 28px`, subtle hover background tint, semantic danger hover tint, unique `aria-label` + `title`). Reserve bordered/filled text buttons strictly for primary standalone CTAs.
- **Full-width toolbar search:** Make workspace and table search inputs expand full width (`flex: 1`) alongside compact aligned filters, rather than cramped fixed-width search fields.
- **Inset select chevrons:** Give selects at least 40px inline-end padding, or a custom chevron inset about 14px from the right edge. A chevron never sits flush against the border, in either theme.
- **Custom CSS scrollbars:** Always style scrollable workspace panes and overflow regions with slim, theme-aware custom CSS scrollbars (`scrollbar-width: thin` + `::-webkit-scrollbar` ~6px), never raw OS browser defaults.
- **No serif type:** Do not use serif display type. Default face is Onest for headlines, body text, and UI chrome.
- **Real human avatar placeholders:** For profile/account circles, use real photographic human portraits (`object-fit: cover`), never generic gradient initials or abstract avatar blobs when a real person's workspace is represented.
- **Ergonomic workspace chrome:** On multi-column operational consoles:
  - Support resizable left navigation sidebars (`pointer` drag handle + double-click reset + keyboard support + persisted width).
  - Support a clean, working Light and Dark theme switcher.
  - Design telemetry charts with crisp multi-series readability (e.g., subtle directional shadow washes + clear hover inspection) where appropriate.

---

## 4. Motion & Interaction Timing

- **Instant route & content swaps ("patah `0ms`"):** SPA navigation between pages and swapping table rows/panel contents on filter or tab click MUST happen at `0ms` instant ("patah"). Perceived speed beats decorative page fades.
- **Targeted transition on active tab chrome only:** For tabbed filters/views, smoothly animate ONLY the active indicator underline and label ink color (`~150-180ms` ease-out glide). Keep underlying tab panel content swaps `0ms` instant.
- **Toast animations & visible countdown timer:** Action feedback toasts should enter cleanly with motion and render a live shrinking timer/slider bar before auto-dismissing so users see remaining time cleanly.
- **Zero overlay close flicker:** Top-layer drawers, side panels, and modals (`<dialog>`) must keep structural layout properties (`position`, `flex-direction`, `inset`, `width`, `height`) persistent across closing animations so they never snap, collapse, or flicker mid-close.

---

## 5. Product Showcase & Social Mockups

- **Real context framing:** When asked for social-media-ready UI mockups, prefer realistic **"looking at a laptop in front of you on a real desk"** hardware/workspace framing (clean wood/architectural desk, grounded contact shadows, legible perspective) or crisp non-generic editorial frames.
- **No AI-garbled screenshots:** Always composite true pixel-accurate high-DPI (`2x` Retina) renders of the live UI inside laptop/device screens rather than letting image generation hallucinate illegible UI typography.
- **Avoid cliché launch graphics:** Zero rainbow/purple glow orbs, tilted floating sticker badges, or marketing buzzword overlays.
