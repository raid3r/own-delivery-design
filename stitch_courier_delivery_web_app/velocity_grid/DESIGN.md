# Design System Strategy: Kinetic Precision

## 1. Overview & Creative North Star
This design system is built upon the "Kinetic Precision" philosophy. In the world of logistics and courier services, the typical UI is cluttered, industrial, and often stressful. We are moving in the opposite direction: **High-End Editorial Logistics**. 

The goal is to transform data—tracking numbers, transit times, and delivery routes—into a calm, authoritative experience. We achieve this by rejecting the standard "grid-of-boxes" look in favor of intentional asymmetry, massive typographic contrast, and tonal layering. This system feels like a premium concierge service rather than a warehouse scanner. We use white space not just as a gap, but as a structural tool to drive focus and reduce the cognitive load of a fast-moving user.

## 2. Colors & Surface Architecture
The palette is anchored by a vibrant, high-energy orange (`primary`) that signals action, balanced against a sophisticated range of "cool slate" neutrals.

### The "No-Line" Rule
To achieve a signature premium feel, **1px solid borders are prohibited for sectioning.** We do not use lines to separate content. Instead, boundaries must be defined through:
*   **Background Color Shifts:** A `surface-container-low` section sitting on a `surface` background.
*   **Tonal Transitions:** Using the hierarchy of `surface-container` tokens to define depth.

### Surface Hierarchy & Nesting
Treat the UI as a series of physical layers. 
*   **Base:** `surface` (#f5f7f9) is your canvas.
*   **The Nesting Principle:** Place `surface-container-lowest` (#ffffff) cards inside a `surface-container-low` (#eef1f3) wrapper. This creates a natural, soft "lift" that looks more bespoke than a traditional bordered box.

### The "Glass & Gradient" Rule
To avoid a flat, "out-of-the-box" appearance:
*   **Glassmorphism:** For floating elements like navigation bars or mobile action sheets, use `surface` colors at 80% opacity with a `backdrop-filter: blur(16px)`.
*   **Signature Textures:** Main CTAs should utilize a subtle linear gradient from `primary` (#9c3f00) to `primary-container` (#ff7a2f). This provides a "glow" and professional polish that flat fills lack.

## 3. Typography
We utilize a pairing of **Manrope** for structural impact and **Inter** for functional precision.

*   **Display & Headlines (Manrope):** These are our "Editorial" anchors. Use `display-lg` (3.5rem) for hero numbers (e.g., "48 Hours to Delivery"). The geometric nature of Manrope conveys modern reliability.
*   **Body & Labels (Inter):** This is the workhorse. Inter is chosen for its exceptional legibility at small sizes. Use `body-md` (0.875rem) for most data points to maximize the information density while maintaining breathability.
*   **The Hierarchy Gap:** Create a "Signature Scale." Pair a very large `headline-lg` title with a very small `label-sm` subtitle. This high-contrast pairing is a hallmark of high-end digital design.

## 4. Elevation & Depth
In this design system, depth is achieved through **Tonal Layering** rather than structural shadows.

*   **The Layering Principle:** Stack `surface-container` tiers. For example, a "Package Detail" side panel should be `surface-container-highest` to naturally sit "above" the main `surface` content.
*   **Ambient Shadows:** If a floating element (like a modal) requires a shadow, use a "Cloud Shadow." 
    *   **Blur:** 40px–60px.
    *   **Opacity:** 4%–8%.
    *   **Color:** Use a tinted version of `on-surface` (#2c2f31) rather than pure black to keep the light looking natural.
*   **The "Ghost Border" Fallback:** If a border is strictly required for accessibility (e.g., a search input), use a "Ghost Border." Apply the `outline-variant` (#abadaf) at **15% opacity**. Never use 100% opaque borders.

## 5. Components

### Buttons
*   **Primary:** Gradient fill (`primary` to `primary-container`). Roundedness `lg` (0.5rem) or `full`. Type should be `title-sm` for authority.
*   **Secondary:** No fill. `surface-container-high` background on hover. Use `primary` for the text color.
*   **Tertiary:** Text only using `primary` with no container, used for low-priority actions.

### Input Fields
*   **Structure:** Use `surface-container-low` for the field background. No border. 
*   **States:** On focus, the background shifts to `surface-container-highest`.
*   **Error:** Use `error` (#b02500) for the label text and a `Ghost Border` using `error_container`.

### Cards & Lists
*   **Strict Rule:** No divider lines. Separate items in a delivery list using `1.5rem` of vertical whitespace (from the spacing scale) or by alternating background colors between `surface` and `surface-container-low`.
*   **Status Indicators:** Use `tertiary` (#7a5400) for "In Transit" and `primary` (#9c3f00) for "Urgent Action."

### Custom Courier Components
*   **The Kinetic Tracker:** A glassmorphic horizontal bar representing the delivery journey. Use a `primary` to `primary-fixed` gradient for the "progress" portion to make it feel alive.
*   **Data Strips:** High-density, borderless rows for tracking events. Use `label-md` for timestamps and `title-sm` for the event description, separated by a 24px horizontal gap.

## 6. Do's and Don'ts

### Do:
*   **Embrace the Asymmetry:** Let your "Delivery Stats" panel be significantly wider than your "User Profile" panel to create visual interest.
*   **Use Tonal Shifts:** If a section feels "lost," change its background color to `surface-container-low` instead of adding a border.
*   **Prioritize Scanning:** Use `label-sm` in all-caps with 0.05em tracking for "Over-the-shoulder" readability of tracking IDs.

### Don't:
*   **No Boxes in Boxes:** Avoid the "Russian Doll" effect of nested bordered cards. If a card is inside a section, use whitespace to define it.
*   **Avoid High Contrast Borders:** Never use `outline` at 100% opacity; it breaks the "Editorial" flow and makes the app look like a standard utility tool.
*   **No Generic Grids:** Don't default to a 12-column grid. Let the content dictate the width. Use wide gutters (32px+) to maintain the "premium" feel.

### Accessibility Note:
While we use subtle tonal shifts, ensure the contrast between `on-surface` text and any `surface-container` background meets WCAG AA standards. If the background is too light to differentiate, increase the shift between the container tiers (e.g., skip from `surface` to `surface-container-high`).