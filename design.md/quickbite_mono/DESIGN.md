# Design System Document: The Editorial Vending Experience

## 1. Overview & Creative North Star
**Creative North Star: "The Brutalist Sommelier"**

This design system moves away from the "convenience store" aesthetic of typical vending apps and instead adopts the persona of a high-end, curated snack gallery. It utilizes **Organic Brutalism**—a style characterized by heavy-weight typography, sharp structural integrity, and an uncompromising commitment to high-contrast white space. 

By treating energy bars and healthy snacks like luxury goods, we elevate the mundane act of purchasing a snack into a premium digital ritual. We break the "template" look through **intentional asymmetry**: large-scale typography may bleed off-canvas, and food photography is treated with heroic proportions, often breaking the bounds of traditional containers to create a sense of tactile depth.

---

## 2. Colors & Surface Philosophy
The palette is a stark, high-fidelity triad of Black, White, and Vivid Green. We utilize Material Design token mapping to ensure systematic application across all interfaces.

### The "No-Line" Rule
**Explicit Instruction:** Designers are prohibited from using 1px solid borders for sectioning. Structural boundaries must be defined solely through background shifts. For example, a `surface-container-low` section sitting on a `surface` background provides all the separation necessary. We rely on the eye’s ability to perceive tonal change rather than drawing "boxes."

### Surface Hierarchy & Nesting
Treat the UI as a series of physical layers—like stacked sheets of fine, heavy-stock paper.
- **Base Layer:** `surface` (#f9f9f9) – The canvas.
- **Sectioning:** `surface-container-low` (#f3f3f4) – Subtle grouping.
- **Elevated Components:** `surface-container-lowest` (#ffffff) – Used for primary cards to create a "pop" against the background.

### Signature Textures & The Glass Rule
While the user requested "flat design," we introduce "soul" through **Glassmorphism** for floating elements (e.g., the "Basket" summary or "Live Status" overlays). Use semi-transparent surface colors with a `20px` backdrop-blur. 
- **CTA Soul:** Main buttons should use the `primary` (#000000) token, but for high-end hero sections, use a subtle 1% noise texture or a microscopic tonal shift to `primary-container` (#3b3b3b) to prevent the black from feeling "dead" on OLED screens.

---

## 3. Typography: The Editorial Voice
We utilize a pairing of **Space Grotesk** (Display/Headlines) and **Inter** (Body/Labels) to balance character with extreme readability.

*   **Display (Space Grotesk):** Large, loud, and unapologetic. Used for snack names and caloric highlights. 
    *   *Display-LG:* 3.5rem / Tight tracking (-0.02em).
*   **Headline (Space Grotesk):** Used for category headers.
    *   *Headline-MD:* 1.75rem / Bold.
*   **Body & Labels (Inter):** High-legibility sans-serif for nutritional facts and UI metadata.
    *   *Body-MD:* 0.875rem / Regular / Increased line-height (1.5) for breathability.

**Identity Note:** Hierarchy is conveyed through scale, not just weight. A `Display-LG` title next to a `Label-SM` price creates a "high-fashion" tension that feels expensive and intentional.

---

## 4. Elevation & Depth: Tonal Layering
Traditional structural lines are replaced by **Tonal Layering**.

*   **The Layering Principle:** To create a card, do not use a stroke. Place a `surface-container-lowest` (#ffffff) card on a `surface` (#f9f9f9) background. The delta is subtle, sophisticated, and clean.
*   **Ambient Shadows:** Use only for floating action buttons or modal overlays. 
    *   *Spec:* `Y: 20px, Blur: 40px, Color: rgba(0, 0, 0, 0.06)`. This mimics natural light rather than digital "drop shadows."
*   **The "Ghost Border" Fallback:** If a border is required for accessibility (e.g., input focus), use the `outline-variant` (#c6c6c6) at **20% opacity**. Never use 100% opaque borders.

---

## 5. Components

### Buttons
*   **Primary:** Solid `primary` (#000000) with `on-primary` (#e2e2e2) text. Sharp corners (`none` or `sm: 0.125rem`).
*   **Secondary:** Solid `secondary` (#006e2f) for "Success" or "Add to Cart" actions.
*   **Tertiary:** Ghost style with `label-md` text. No container.

### Cards & Lists (Vending Selection)
*   **The Forbidden Rule:** No divider lines. Use `0.75rem` (xl) spacing or a shift from `surface-container-low` to `surface` to denote item changes.
*   **Hero Snack Cards:** Feature high-quality photography that bleeds off the right edge of the card, creating a sense of "physical" presence.

### Input Fields
*   **Style:** Minimalist. Underline-only or subtle `surface-variant` fills.
*   **Focus State:** The label shifts to `secondary` (#006e2f) to provide a high-contrast signal of activity.

### Additional App-Specific Components
*   **Nutritional Grade Chip:** A `secondary-fixed` (#4ae176) chip with `on-secondary-fixed` (#002109) text to highlight healthy choices.
*   **Live Vending Progress:** A `primary` background bar that grows across the top of the screen (0.25rem height), utilizing the sharp-corner aesthetic.

---

## 6. Do’s and Don’ts

### Do:
*   **DO** use massive amounts of white space. If a layout feels "crowded," double the padding.
*   **DO** use "Full" roundedness (9999px) *only* for status pills and selection chips to contrast against the sharp-cornered (0px-4px) primary containers.
*   **DO** ensure food photography is shot on clean, neutral backgrounds to match the `surface` tokens.

### Don't:
*   **DON'T** use 1px dividers or borders to separate content. It breaks the editorial flow.
*   **DON'T** use standard "Grey" for text. Use `on-surface-variant` (#474747) for a softer, more premium contrast.
*   **DON'T** use icons for everything. Often, a well-set `label-md` in all-caps is more authoritative and "high-end" than a generic glyph.