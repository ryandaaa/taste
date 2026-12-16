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

**Every element earns its place.** Start with an empty screen. Add visible UI only when removing it would cost the user essential information, a meaningful action, or orientation. Keep accessibility cues, keyboard focus, and necessary feedback intact.

### Choose the mode by surface

- **Operational UI** covers dashboards, editors, forms, and other working surfaces. Keep content stable, actions discoverable, and feedback immediate. Use monochrome surfaces and reserve color for meaningful states.
- **Expressive UI** covers landing pages, product introductions, and visual showcases. Create visual richness through type, composition, depth, materials, light, and purposeful motion. Leave unnecessary controls and explanatory copy out.
- **Mixed surfaces** use the mode that fits each region. A marketing hero may animate while the embedded product demo responds instantly to filters and selections.

### Content and structure

- **Zero ornamental metadata:** Remove fake, decorative, or redundant micro-labels that add zero decision value (e.g., meaningless `Last 30 days` card kickers, duplicate `Edge p50` corner labels when latency is already displayed, or filler status pills).
- **Zero decorative page subtitles:** Omit generic `.page-subtitle` / explanatory taglines under page `<h1>` titles on workspace views. Let headings and real actions carry the hierarchy.
- **Minimal cards:** Keep regional, status, and metric cards stripped to high-signal values and direct actions. Remove decorative dividers, filler captions, and visual clutter.
- **Real utility over stat padding:** Prefer active interactive utilities (e.g., an inline **Live Payload Probe** console/sender) over passive stat cards that merely occupy grid slots.
- **Terse copy and headlines:** One short claim plus one proof or action per block, and hero headlines at roughly 40 characters or less that stand alone without a subtitle. Cut filler words instead of writing a paragraph that explains the mechanism behind a control. Borrow rhythm and hierarchy from design references. Write original copy around actions and outcomes specific to the product.
- **Eyebrows and subtitles deleted by default:** An eyebrow or subtitle survives only when removing it would lose decision-critical information that exists nowhere else on the screen, or when its position is required by the control it explains (for example, a form field hint).
- **No box-in-box stacking:** At most two bordered surface layers on screen. Separate with spacing, hairline dividers, and tint steps instead of nested bordered cards. Reserve bordered boxes for functional objects (app windows, inputs, dialogs, tables).
- **Intentional endings.** Treat the footer as the final composition of a landing page. Consider oversized brand typography, meaningful navigation, and restrained brand interactions. Avoid filler links and generic multi-column sitemap templates.

---

## 3. Surfaces, Borders, Controls & Typography

- **Interface icons.** Use SVG icons with consistent stroke weight, optical size, and alignment. Avoid keyboard symbols and Unicode arrows as control icons. Give icon-only controls accessible names and hide decorative SVGs from assistive technology.
- **Expressive palette.** Start with the same cool neutrals. Allow a restrained accent for product imagery, atmospheric lighting, or depth. Tune luminance separately in light and dark themes so text and actions remain the focal point. When color itself is on display, vary the palette across demos while keeping the surrounding workspace neutral. Check text, icons, and selected states against each actual background.
- **Quiet interface chrome.** Keep navigation, scrollbars, and utility controls visually subordinate to expressive content. Prefer compact branding, neutral controls, and subtle grey scrollbars. Reserve strong accent colors for meaningful focal points.
- **Material-inspired backgrounds.** Derive subtle background textures from the product's physical or digital context. Examples include drafting grids, paper grain, canvas texture, and soft material lighting. Reduce contrast behind typography.

- **Operational palette:** Default to neutral cool grey-white surfaces, never warm cream or paper tones. Ink is the only accent; semantic colors (red, green) appear only inside feedback states such as errors and success panels.
- **Subtle hairline borders only:** Never use heavy, stark black (`pekat`) border strokes in light mode on cards, inputs, search fields, popovers, drawers, or action controls. Keep borders delicate hairline weight, and remove borders completely on lightweight icon triggers (e.g., topbar notification bell) where spacing already frames the control.
- **Borderless icon-only repeating actions ("no kotak"):** Repeating action controls inside table rows or stacked lists (`View`, `Inspect`, `Payload`, `Copy`, `Revoke`) MUST render as borderless, backgroundless icon-only buttons (`transparent` fill, zero border, crisp `15px` stroke icons, `min-inline-size: 28px`, subtle hover background tint, semantic danger hover tint, unique `aria-label` + `title`). Reserve bordered/filled text buttons strictly for primary standalone CTAs.
- **Full-width toolbar search:** Make workspace and table search inputs expand full width (`flex: 1`) alongside compact aligned filters, rather than cramped fixed-width search fields.
- **Inset select chevrons:** Give selects at least 40px inline-end padding, or a custom chevron inset about 14px from the right edge. A chevron never sits flush against the border, in either theme.
- **Custom CSS scrollbars:** Always style scrollable workspace panes and overflow regions with slim, theme-aware custom CSS scrollbars (`scrollbar-width: thin` + `::-webkit-scrollbar` ~6px), never raw OS browser defaults. In sidebars, reveal the thumb on hover, focus within, or scrolling. Keep the gutter stable as it appears.
- **No serif type:** Do not use serif display type. Default face is Onest for headlines, body text, and UI chrome. In code viewers, reserve monospace for source and line numbers. Keep file names, tabs, and actions in the UI face. Highlight syntax and reserve the code area with a line-shaped skeleton while loading.
- **Expressive typography.** Allow personality-driven sans-serif typefaces such as Urbanist, Satoshi, or similar geometric families on expressive surfaces. Tune optical spacing, weight, and line height for each display size. Prefer locally hosted variable fonts when licensing permits.
- **Real human avatar placeholders:** For profile/account circles, use real photographic human portraits (`object-fit: cover`), never generic gradient initials or abstract avatar blobs when a real person's workspace is represented.
- **Ergonomic workspace chrome:** On multi-column operational consoles:
  - Support resizable left navigation sidebars (`pointer` drag handle + double-click reset + keyboard support + persisted width).
  - Group navigation by proximity. Keep the first item closer to its heading than the last item is to the next group. Center collapsed icons on a shared axis.
  - For repeated inspection, dock details beside the content on wide screens. Use tonal surface changes and rounded panels to separate regions. Preserve the selected item and scroll position as the grid reflows. Test opening and closing at the three-to-two-column breakpoint for flicker. Use a dedicated detail view when both panes cannot fit.
  - Support a clean, working Light and Dark theme switcher.
  - Design telemetry charts with crisp multi-series readability (e.g., subtle directional shadow washes + clear hover inspection) where appropriate.

---

## 4. Motion & Interaction Timing

- **Instant operational route & content swaps ("patah `0ms`"):** SPA navigation between pages and swapping table rows/panel contents on filter or tab click MUST happen at `0ms` instant ("patah"). Perceived speed beats decorative page fades.
- **Tab feedback.** Match the active indicator to the design system, whether an underline or a filled pill. Animate the indicator and label color over about 150–180ms. Swap available content immediately.
- **Control feedback.** A second press on an open menu trigger closes it. Keep pressed, checked, and selected states visible immediately. On expressive controls, a brief scale overshoot can settle around that state without moving adjacent controls.
- **Toast animations & visible countdown timer:** Action feedback toasts should enter cleanly with motion and render a live shrinking timer/slider bar before auto-dismissing so users see remaining time cleanly.
- **Zero overlay close flicker:** Top-layer drawers, side panels, and modals (`<dialog>`) must keep structural layout properties (`position`, `flex-direction`, `inset`, `width`, `height`) persistent across closing animations so they never snap, collapse, or flicker mid-close.

---

### Expressive motion

- **Stable scrolling.** Keep native wheel, trackpad, touch, and keyboard scrolling. Prefer CSS sticky positioning for pinned content. Smooth visual effects independently of scroll position. Never counteract scrolling with per-event layout corrections.
- **Flicker-free reveals.** Leave initially visible content in place. Prepare only offscreen elements for entrance animation before they reach the viewport. Reveal once and keep content readable if motion is disabled or scripts fail.
- **Soft transitions.** Prefer continuous opacity and focus changes when revealing a surface in place. Use a hard geometric mask only when the shape communicates something specific.
- **Signature interaction.** Give expressive experiences one memorable interaction derived from the product, headline, or brand identity. Let motion reinforce meaning through the element itself. Keep surrounding interactions quieter.
- **Spatial continuity.** Preserve visual identity and spatial relationships across transitions. When an element exists in consecutive scenes, animate its journey between positions, scales, and states instead of unnecessarily replacing it.
- **Interruptible motion.** Expressive transitions must remain smooth when interrupted, reversed, or triggered repeatedly. Continue from the current rendered state. Avoid abrupt resets, animation queues, and delayed interaction locks.
- **One-time introductions.** Include an intro only when it serves the experience. Provide a clear, keyboard-accessible way to proceed. Once dismissed, release its scroll space without a jump. Scrolling up or using Back to top must return to the main content for the rest of that page load. Let the first gesture land on the hero without carrying past it. Overlap the intro exit and hero entrance, then release the overlay when the transition finishes. Avoid automatically focusing the brand link. Preserve visible focus for keyboard navigation.
- **Atmospheric backgrounds.** Keep motion and contrast low enough that the foreground stays legible throughout the animation. Reduce background intensity behind content compared with a standalone introduction.

### Performance and accessibility across modes

- Choose the simplest implementation that delivers the intended effect. Avoid unnecessary runtime dependencies, pause continuous animation offscreen or in hidden tabs, and provide a static fallback for unavailable graphics features.
- Respect `prefers-reduced-motion`. Remove nonessential motion and keep every action and destination available. Check slow wheel steps, rapid reversals, keyboard navigation, and both themes when reviewing scroll effects.

## 5. Product Showcase & Social Mockups

- **Working demos.** Show components doing a recognizable task. Let visitors change a setting and see its effect in context. Reuse the actual component and link directly to its example or source when available.

- **Real context framing:** When asked for social-media-ready UI mockups, prefer realistic **"looking at a laptop in front of you on a real desk"** hardware/workspace framing (clean wood/architectural desk, grounded contact shadows, legible perspective) or crisp non-generic editorial frames.
- **No AI-garbled screenshots:** Always composite true pixel-accurate high-DPI (`2x` Retina) renders of the live UI inside laptop/device screens rather than letting image generation hallucinate illegible UI typography.
- **Avoid cliché launch graphics:** Avoid decorative rainbow or purple glow orbs, tilted floating sticker badges, or marketing buzzword overlays.
- **Social preview readiness.** Include project-specific Open Graph and Twitter Card metadata for published landing pages. Prepare distinct, brand-consistent preview concepts for selection when appropriate. Verify that preview assets are publicly accessible.
