---
name: Aureate Direction
colors:
  surface: '#fdf7ff'
  surface-dim: '#ded8e0'
  surface-bright: '#fdf7ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f8f2fa'
  surface-container: '#f2ecf4'
  surface-container-high: '#ece6ee'
  surface-container-highest: '#e6e0e9'
  on-surface: '#1d1b20'
  on-surface-variant: '#494551'
  inverse-surface: '#322f35'
  inverse-on-surface: '#f5eff7'
  outline: '#7a7582'
  outline-variant: '#cbc4d2'
  surface-tint: '#6750a4'
  primary: '#4f378a'
  on-primary: '#ffffff'
  primary-container: '#6750a4'
  on-primary-container: '#e0d2ff'
  inverse-primary: '#cfbcff'
  secondary: '#63597c'
  on-secondary: '#ffffff'
  secondary-container: '#e1d4fd'
  on-secondary-container: '#645a7d'
  tertiary: '#765b00'
  on-tertiary: '#ffffff'
  tertiary-container: '#c9a74d'
  on-tertiary-container: '#503d00'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#e9ddff'
  primary-fixed-dim: '#cfbcff'
  on-primary-fixed: '#22005d'
  on-primary-fixed-variant: '#4f378a'
  secondary-fixed: '#e9ddff'
  secondary-fixed-dim: '#cdc0e9'
  on-secondary-fixed: '#1f1635'
  on-secondary-fixed-variant: '#4b4263'
  tertiary-fixed: '#ffdf93'
  tertiary-fixed-dim: '#e7c365'
  on-tertiary-fixed: '#241a00'
  on-tertiary-fixed-variant: '#594400'
  background: '#fdf7ff'
  on-background: '#1d1b20'
  surface-variant: '#e6e0e9'
typography:
  display:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '400'
    lineHeight: 40px
    letterSpacing: -0.02em
  h1:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '500'
    lineHeight: 32px
    letterSpacing: -0.01em
  h2:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '500'
    lineHeight: 28px
    letterSpacing: -0.01em
  h3:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '500'
    lineHeight: 24px
    letterSpacing: 0em
  body-lg:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
    letterSpacing: 0em
  body-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
    letterSpacing: 0em
  label-md:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.04em
  label-sm:
    fontFamily: Inter
    fontSize: 11px
    fontWeight: '400'
    lineHeight: 14px
    letterSpacing: 0.02em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  unit: 4px
  container-padding: 20px
  stack-gap: 16px
  section-margin: 32px
  inline-gutter: 12px
---

## Brand & Style
The design system embodies an "Editorial Luxury" aesthetic, blending the functional clarity of high-end hospitality apps with the emotive warmth of a boutique wedding planner. The brand personality is poised, attentive, and sophisticated. It prioritizes white space and high-quality imagery to evoke a sense of calm and exclusivity. 

The style is rooted in **Minimalism** with **Tactile** accents. It avoids aggressive shadows and loud decorations, instead relying on precise typography, subtle tonal shifts, and a curated color palette to communicate premium quality. The interaction model should feel rhythmic and fluid, echoing the seamless service of a luxury concierge.

## Colors
The palette is built on a foundation of "Warm Alabaster" (#FAF9F7) to provide a soft, paper-like feel that is easier on the eyes than pure white. Contrast is provided by "Deep Charcoal" (#1A1A1A), used specifically for navigation headers and primary text to ground the interface.

The "Warm Gold" (#C8963E) accent is reserved for high-intent actions, active states, and premium signifiers. Status colors are desaturated and "dusty" in their background variations to maintain the sophisticated mood, ensuring that system messages do not disrupt the luxury aesthetic.

## Typography
This design system utilizes **Inter** for its neutral, architectural precision. To maintain the luxury feel, font weights are strictly limited; no element exceeds a weight of 500 (Medium). 

Hierarchy is established through size and letter-spacing rather than heavy weights. Display and H1 styles use slight negative letter-spacing for a tightly set, editorial look. Small labels use increased letter-spacing and occasional uppercase styling to create a sense of refined "tagging" seen in high-end retail.

## Layout & Spacing
The layout follows a fluid-to-safe-area model designed for mobile intimacy. A baseline 4px grid governs all measurements. Container padding is set to a generous 20px to allow content to "breathe" against the screen edges.

Vertical rhythm is maintained by using 16px gaps for related items (cards in a list) and 32px for distinct sections. The navigation bar is fixed at the top with a Deep Charcoal background, creating a clear anchor for the eye before descending into the Warm Off-White content area.

## Elevation & Depth
Depth is communicated through **Tonal Layering** and **Low-Contrast Outlines** rather than heavy shadows. 

1.  **Level 0 (Base):** Warm Off-White (#FAF9F7).
2.  **Level 1 (Cards):** Pure White (#FFFFFF) with a 1px border in #F1EFE8 or an extremely diffused 4% black shadow (blur 20px).
3.  **Level 2 (Modals/Popovers):** Pure White with a 1px Gold (#C8963E) top border or accent to signify high-priority interaction.

Transitions between levels should be soft and eased (300ms ease-out) to simulate a physical, graceful movement of paper or fabric.

## Shapes
The shape language balances approachability with structured professionalism.
*   **Cards & Containers:** 16px corner radius creates a soft, modern frame for photography.
*   **Input Fields:** 8px corner radius provides a sharper, more functional feel that distinguishes utilitarian elements from content.
*   **Badges & Pills:** Fully rounded (pill-shaped) to serve as distinct "objects" floating within the UI.
*   **Interactive Dividers:** Hairline strokes (1px) with 15% opacity Charcoal to maintain structure without visual noise.

## Components
*   **Primary Buttons:** Pill-shaped or 12px rounded, utilizing the Warm Gold (#C8963E) with white text.
*   **Secondary Buttons:** Deep Charcoal (#1A1A1A) text on a transparent background with a subtle bottom border or soft gray fill.
*   **Inputs:** 8px rounded corners, #F1EFE8 background, transitions to a 1px #C8963E border on focus.
*   **Cards:** 16px radius, white background. Images within cards should use "Center Fill" and maintain the top-corner radii.
*   **Navigation Bar:** Deep Charcoal background (#1A1A1A) with Gold or Off-White icons. Title text should be centered and set in H3.
*   **Status Badges:** Pill-shaped, using the light background status colors (e.g., Green #EAF3DE) with dark centered text.
*   **Booking/Service Cards:** Special layout with a thin Gold left-border to indicate "Premium" service status.