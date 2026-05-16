# Gilded Obsidian Design System

### 1. Overview & Creative North Star
**Creative North Star: The Luxury Portfolio**
Gilded Obsidian is a high-end editorial design system tailored for professional photography and creative services. It rejects the "standard SaaS" aesthetic in favor of a cinematic, dark-room atmosphere. The system is built on a foundation of deep, warm blacks (`#201d12`) and metallic accents (`#d4af35`). 

The system utilizes intentional asymmetry and large negative spaces to create a sense of prestige. It breaks the traditional grid by allowing hero elements to float within atmospheric gradients, prioritizing focus and "breathing room" over information density.

### 2. Colors
The palette is a sophisticated interplay of deep charcoal and gold, designed to make visual content (images/portfolios) pop.

- **Primary Role:** The Gold (`#d4af35`) is used sparingly for high-impact actions and brand signifiers.
- **The "No-Line" Rule:** Sectioning is achieved through subtle shifts in the `surface-container` tiers or via wide spacing. Avoid 1px solid slate/gray borders. If a boundary is required, use a low-opacity primary tint (`primary/20`) to maintain the warmth of the palette.
- **Surface Hierarchy & Nesting:** 
    - Base layers use `background` (`#201d12`).
    - Input fields and cards use `primary_container` at 5% opacity to create a "recessed" look without hard edges.
- **The "Glass & Gradient" Rule:** Use radial gradients (`radial-gradient(circle_at_center, primary/20, transparent)`) as background overlays to create a soft "spotlight" effect behind primary content.
- **Signature Textures:** Incorporate large, thin-stroked geometric arcs in the background (10% opacity primary) to suggest a lens or shutter.

### 3. Typography
Gilded Obsidian uses the **Inter** family but treats it with editorial styling—tight tracking for headings and wide tracking for labels.

- **Display & Headlines:** Focus on `1.875rem` (30px) and `1.5rem` (24px). Headings use "Tight" tracking and "Bold" weights to command authority.
- **Body & Labels:** Reference the extracted `0.875rem` (14px) for body text and `0.75rem` (12px) for uppercase tracking-widest labels.
- **Typographic Rhythm:** The system relies on a significant jump between the 30px Hero titles and the 14px descriptive text, creating a clear "Curator" voice.

### 4. Elevation & Depth
Depth is created through light, not physics. We avoid heavy, multi-directional shadows in favor of "Glows."

- **The Layering Principle:** Use the `surface-container` tiers to stack elements. Higher-order elements (like active buttons) take on the Primary color, while lower-order elements use `surface_container_low`.
- **Ambient Shadows:** 
    - **Shadow-LG:** Used for buttons to give a subtle "lift."
    - **Shadow-2XL:** Used for featured brand elements (like the camera icon) with a `primary/20` tint to simulate a soft golden glow.
- **Glassmorphism:** Navigation and floating panels should utilize `backdrop-blur` with a semi-transparent `surface` fill to maintain the sense of a continuous atmosphere.

### 5. Components
- **Buttons:** Primary buttons are solid Gold (`#d4af35`) with Dark Background text. Secondary buttons use a transparent fill with a 20% primary border.
- **Input Fields:** Styled with a 5% primary tint and a subtle 20% primary border. The focus state should use a 1px solid primary ring—the only place a hard line is encouraged.
- **Social/Biometric Tiles:** Equal-width grid buttons with subtle borders, prioritizing iconography over text.
- **Dividers:** Use 10% opacity primary lines for "Or continue with" sections to keep the visual flow unbroken.

### 6. Do's and Don'ts
- **Do:** Use `tracking-widest` on all small uppercase labels.
- **Do:** Use 24px (1.5rem) or 32px (2rem) icons for primary navigation.
- **Don't:** Use standard blue links; all links must be Primary Gold or high-contrast Slate.
- **Don't:** Use sharp 90-degree corners. Maintain the `0.5rem` (rounded-lg) radius for a modern, professional feel.
- **Do:** Ensure all background elements are `pointer-events-none` to avoid interfering with the user's primary path.