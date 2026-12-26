# 05_ARTWORK_AND_ASSET_PIPELINE.md

## M00N Comes Alive — Artwork and Asset Pipeline

### The Artwork is the Foundation
The artwork is the foundation of the character. The entire procedural body system is built to accommodate and bring the artwork to life. Without the artwork, there is no M00N.

### Initial Reference Drawings
The user intends to create approximately three initial reference drawings. These are design references, not necessarily the complete final asset library. Additional detailed drawings may be needed as the body architecture becomes clearer.

### Drawing 1 — Eyes and Expressions
This drawing establishes:
- Eye shapes and construction
- Different expressions and moods
- Eye positioning and placement
- Colour assignments
- How eyes change while preserving their identity

**This is the highest priority drawing.** The expression system depends on having clear eye designs.

### Drawing 2 — Hands and Legs
This drawing establishes:
- Hand construction
- Individual finger geometry
- Finger extension and articulation
- Leg shape and construction
- Spikes and distinctive footwear
- Which elements need independent manipulation

### Drawing 3 — Shapes, Palette and Mood Board
This drawing establishes:
- Overall geometric language
- Rectangles, triangles and other forms
- Body silhouette and proportions
- **Fixed colour palette**
- Overall atmosphere and visual direction
- How the different elements fit together

### Colour Rules (CRITICAL)
These rules must be followed without exception:

| Rule | Reason |
|------|--------|
| **Use the supplied palette** | The aesthetic is based on controlled, consistent colours |
| **Do not invent colours** | No AI-invented additional visual treatment |
| **No unwanted shading** | Controlled aesthetic, not realistic shading |
| **No gradients** | Solid, consistent colours only |
| **No automatic colour variations** | Each colour must be explicitly specified |
| **No artistic reinterpretation of the character** | M00N's identity comes from the user's artwork, not AI interpretation |

**The intended aesthetic is based on controlled, consistent colours rather than an AI inventing additional visual treatment.**

### Asset Separation
The final artwork must be prepared in a way that supports the modular body. Key considerations:

#### If a hand needs independently articulated fingers:
- The asset preparation must preserve the fingers as separately usable elements
- Each finger should have its own visual reference or asset section
- The component system can then manipulate each finger independently

#### If the hair needs multiple formations:
- Those formations and their components need to be represented in the asset structure
- Multiple hair "segments" or "strands" that can be independently positioned
- Different formations can be activated by changing which components are active/visible

#### General asset preparation guidelines:
- **Separate what needs independent manipulation** — if a part needs to move independently, it must be separated in the artwork
- **Preserve attachment areas** — where components connect must be clearly defined
- **Maintain consistent pivot points** — pivot points should be marked or easily identifiable in the artwork
- **Keep the fixed palette in mind** — all colours must come from the supplied palette, no exceptions

### Digitization and Preparation Workflow
The intended workflow from initial drawing to Godot-ready assets:

1. **Create the initial drawings** — traditional or digital, as preferred by the user
2. **Digitize them** — scan or photograph at high resolution, or draw directly in digital medium
3. **Import them into Krita** — the user's preferred digital painting/preparation tool
4. **Clean up and separate the artwork into usable components** — isolate each geometric piece, each finger, each eye part, etc.
5. **Potentially use AI to assist with polishing and colouring** — BUT only if the AI preserves the design, palette and artistic intent. AI assistance must NOT reinterpret the character.
6. **Supply the exact colours to be used** — the fixed palette must be documented and followed
7. **Review the results against the original artwork** — ensure the digitized assets match the intended design
8. **Prepare the resulting assets for Godot** — organize files, name conventions, transform information

### AI Assistance Constraints
If AI is used to assist with polishing or colouring:

- **MUST preserve the design** — the core geometric language and silhouette must remain recognizable as M00N
- **MUST use the supplied palette** — no AI-invented colours
- **MUST NOT add gradients or shading** not in the intended aesthetic
- **MUST NOT reinterpret the character** — M00N's identity is defined by the user's artwork, not the AI's interpretation
- **All final colours must be from the supplied palette** — verified before anything enters the Godot project

### Godot Import Preparation
After Krita preparation, assets need to be readied for Godot 4.8:

#### File Organization
- All component assets go in `res://assets/moon/<part>/`
- Palette reference goes in `res://assets/references/palettes/`
- Inspiration/reference images go in `res://assets/references/inspiration/`
- Reference drawings go in `res://assets/references/artwork/`

#### Naming Conventions
- Use descriptive, consistent names
- Include component ID if available
- Avoid spaces; use underscores or camelCase
- Example: `eye_l_iris`, `hair_main_front`, `antenna_r_tip`

#### Import Settings (Godot 4.8)
- **Sprite2D import**: Use appropriate texture settings
- **Mesh import**: If using vector geometry
- **Color conversion**: None — keep colours as-is from the palette
- **Smoothing**: Disable if the aesthetic is geometric/clean
- **Filter**: Point or nearest if pixel-art aesthetic, or bilinear if smooth

#### Component Asset Structure
Each component's assets should ideally include:
- The visual asset (texture or geometry definition)
- Transform information (pivot point, offset)
- Attachment reference (which other component it attaches to)
- Colour palette index reference

### Component Separation Workflow
When preparing assets for the modular body:

1. **Identify which elements need independent manipulation** — refer to the component system docs
2. **Isolate those elements in the artwork** — separate them from the main drawing
3. **Define pivot points for each** — mark where rotation should occur
4. **Assign palette colours** — verify all colours are from the supplied palette
5. **Create separate asset files** — one per manipulable element
6. **Document the attachment relationships** — which component attaches to which
7. **Test in Godot** — import and verify transforms behave as expected

### Fixed Palette Enforcement
The project will have a enforced colour palette. No colours outside this palette will be accepted in the final assets.

**Enforcement methods:**
- All artists/AI must work from the documented palette
- Godot project will have palette colours as constants/references
- Any new asset must pass a palette check before being accepted
- The `resources/moon/configuration/` directory will hold the palette definition

### Pipeline Milestones
| Milestone | Deliverable |
|-----------|-------------|
| **Phase 1: Drawings Complete** | Three reference drawings: eyes, hands/legs, shapes/palette |
| **Phase 2: Digitization** | All drawings digitized and in Krita |
| **Phase 3: Component Separation** | Artwork separated into manipulable elements |
| **Phase 4: Asset Validation** | All assets validated against palette and design |
| **Phase 5: Godot Import** | All assets imported and tested in Godot 4.8 |
| **Phase 6: Component Definitions** | Component definitions created and linked to assets |

### Pipeline Ownership
- **User creates the artwork** — reference drawings, final assets
- **Godot developer implements the pipeline** — import settings, asset organization, component references
- **Both collaborate on palette documentation** — ensuring the colour rules are clear and followed

### Validation Checklist (Artwork)
- [ ] All colours are from the supplied fixed palette
- [ ] No gradients in final assets
- [ ] No unwanted shading
- [ ] AI assistance (if used) preserves the design
- [ ] Elements needing independent manipulation are separated
- [ ] Pivot points are defined or easily identifiable
- [ ] Attachment points are clear
- [ ] Reference drawings are complete and clear
- [ ] Asset file names are descriptive and consistent
- [ ] Assets import correctly into Godot 4.8

### Next Steps After Artwork Pipeline is Established
Once the artwork and asset pipeline is working:
1. Component definitions can be created linking to actual assets
2. The body assembly system can load real artwork
3. The motion controller can operate on real geometric forms
4. Expressions can use actual eye designs
5. The prototype can move from geometric placeholders to real M00N artwork

### Important: Artwork Workflow and Development Must Co-Develop
The artwork workflow and Godot component architecture must therefore be developed together. You cannot fully define one without the other. The component system's requirements (independent manipulation, pivot points, attachment relationships) directly inform how the artwork must be prepared. And the artwork's design (geometric language, colour palette, formations) directly informs the component system's requirements.

**Do not finish all the artwork first and then try to fit it into a component system.** Do not finish the component system first and then try to fit the artwork into it. Develop them together, iterating between the two.