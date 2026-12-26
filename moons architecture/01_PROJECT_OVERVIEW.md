# 01_PROJECT_OVERVIEW.md

## M00N Comes Alive — Project Overview

### Purpose
M00N Comes Alive is a project to give M00N a visual identity, a physical body, expressive movement and eventually a presence on the Windows desktop. M00N is not intended to be a conventional animated character, a static illustration or an ordinary desktop pet.

### The Objective
The objective is to create a digital entity whose physical appearance is constructed from modular geometric elements, whose body can be manipulated dynamically, and whose movements and expressions emerge from the interaction of those elements. Her silhouette, proportions, formations and individual components must be capable of changing continuously.

### The Central Concept
M00N is a dynamically constructed geometric character. Her body is not simply an image being animated. It is a collection of interconnected visual components that can be transformed, rearranged and controlled in real time.

The project has two equally important sides:
1. **The artistic side**: creating M00N's recognizable visual identity.
2. **The engineering side**: creating the system that allows that identity to move, transform and interact with its environment.

The code must accommodate the artwork, and the artwork must be usable by the procedural body system.

### Artistic Vision — Capri's Influence
**Capri from Cyberpunk 2 is the primary overall visual inspiration.** This is extremely important:

- Capri is NOT merely a movement reference.
- Her influence extends to M00N's entire artistic and visual design language.
- This includes: overall silhouette and proportions, distinctive and unconventional body shape, geometric elements and rectangular forms, the relationship between different shapes making up the character, hair silhouette volume structure and visual dynamics, eye design positioning and expressiveness, the character's visual presence even when stationary, fluidity and expressiveness of movement, and the relationship between movement and overall shape.

The objective is to capture the broad artistic qualities that make Capri's design distinctive, **not** to reproduce her exact character. M00N must have her own identity through the user's artwork, modifications, shapes, expressions, colours and design decisions.

### Important Distinction
- **Capri establishes the artistic direction.**
- **The user's artwork establishes M00N's identity.**
- **The Godot system brings that identity to life.**

Do not reduce Capri's influence to movement alone. Do not interpret the design as an unrelated generic geometric character.

### The Geometric Language
M00N's design should not be interpreted as a generic collection of triangles. The visual language includes:
- Rectangles and elongated rectangular elements
- Triangles and sharp angular fragments
- Irregular polygons
- Larger structural shapes
- Smaller decorative or expressive components
- Geometric elements that can overlap, separate and interact
- Potentially asymmetric arrangements

The combination, proportions and placement of these forms are important. The character's identity comes from the overall composition, not simply from the individual shapes. The system must preserve the relationships between these components while allowing them to change.

### Modular Body System
M00N's body must be constructed from reusable components. Each component should be independently identifiable and manipulable. Components should have appropriate visual assets, local positions, rotation origins and pivots, scale properties, attachment relationships, relationships to neighbouring components, transformation states, and optional procedural behaviour.

The exact component hierarchy must be informed by the actual artwork.

### Animation Philosophy — procedural, NOT premade
**CORE REQUIREMENT: PROCEDURAL, CONTINUOUS, DYNAMIC BODY MANIPULATION. NOT PREMADE ANIMATION PLAYBACK.**

We are NOT planning to draw M00N in a series of poses and play those drawings in sequence. We are NOT planning to create a library of premade clips for hovering, spinning, falling or expanding.

Instead, movement should be produced through the continuous manipulation of her actual body components.

### The Transformation System
The body should support multiple transformations at once:
- **Translation**: Overall body position, individual component positions
- **Rotation**: Overall body rotation, independent component rotation
- **Scale**: Expansion, contraction, geometric deformation
- **Offset**: Relative spacing between components
- **Attachment**: Relationships between body parts
- **Separation**: Independent movement of detached components
- **Reassembly**: Returning components to their formations
- **Interpolation**: Smooth transitions between changing states

These are not necessarily separate animations. They are controls that can be combined.

### Example Movement
A single movement could involve:
1. The overall body rotating
2. The hair expanding into a different silhouette
3. Individual fragments drifting outward
4. The eyes changing expression
5. The components gradually returning to their original formation

All of this should be controllable as one coordinated behaviour. The character must not be restricted to a fixed list of predefined poses.

### Motion Characteristics
The movement should feel fluid and expressive, taking inspiration from Capri. The system should eventually support:
- Inertia
- Acceleration and deceleration
- Smooth interpolation
- Controlled overshoot
- Delayed movement between components
- Independent component motion
- Coordinated group motion
- Layered transformations

### Movement Vocabulary
1. **HOVERING** — Sustained floating movement and subtle body adjustments
2. **ROTATION** — Body rotation and independent component rotation
3. **EXPANSION AND CONTRACTION** — Changing spacing and scale of body components
4. **FRAGMENT SEPARATION AND REASSEMBLY** — Components temporarily leave the main formation and return
5. **FALLING AND TUMBLING** — Uncontrolled-looking but procedurally managed body movement
6. **TELEPORTATION** — Relocating the character, with optional visual effects

**Walking is NOT part of the intended movement vocabulary. Teleportation is a core capability.**

### Artwork Production Workflow
The user intends to create approximately three initial reference drawings:
- **Drawing 1 — Eyes and Expressions**: Eye shapes, construction, different expressions and moods, eye positioning, colour assignments, how eyes change while preserving identity
- **Drawing 2 — Hands and Legs**: Hand construction, individual finger geometry, finger extension and articulation, leg shape and construction, spikes and distinctive footwear, which elements need independent manipulation
- **Drawing 3 — Shapes, Palette and Mood Board**: Overall geometric language, rectangles, triangles and other forms, body silhouette and proportions, fixed colour palette, overall atmosphere and visual direction, how the different elements fit together

### Three Major Systems (Long-term)
1. **M00N BODY** — Physical character: geometry, components, formations, expressions, rendering, procedural movement, asset management
2. **M00N BEHAVIOUR** — Autonomous behaviour layer: idle behaviour, exploration, curiosity, inspection, rest, autonomous movement selection, reactions to user interaction
3. **M00N INTELLIGENCE BRIDGE** — Communication layer connecting M00N's body and behaviour to her AI intelligence, model-independent

### Desktop Integration (Long-term)
- Transparent, borderless window
- Always-on-top behaviour
- Draggable positioning
- Multi-monitor support
- Desktop coordinate awareness
- Mouse interaction
- Awareness of supported applications

### Development Work Formula
**UNDERSTAND → INSPECT → DESIGN → BUILD → TEST → VERIFY → APPROVE → CONTINUE**

Do not skip steps.

### What Must NOT Happen
- Turn M00N into a generic geometric character
- Reduce Capri to movement inspiration
- Ignore Capri's overall visual design language
- Build the character around premade animation clips
- Draw every possible pose individually
- Make the body rigid
- Invent final artwork
- Invent additional colours or shading
- Couple every subsystem together
- Make unverified changes
- Build the AI before the body is established
- Confuse the immediate body-development task with the future desktop integration task

### Definition of Success
M00N is successful when:
1. Her visual identity is recognizable and consistent with the supplied artwork
2. Her body is constructed from reusable, independently manipulable components
3. Her silhouette and formations can change dynamically
4. Movement is generated continuously rather than played from a collection of premade clips
5. Multiple transformations can happen simultaneously
6. Her expressions and hair formations can change independently of the body's movement
7. She can perform her intended movement vocabulary, including actual teleportation
8. The body system can operate independently of the AI
9. The behaviour system can eventually control the body through high-level intentions
10. The finished character can eventually inhabit the Windows desktop as an independent digital entity

### The Entire Idea in One Paragraph
M00N Comes Alive is the creation of an original digital character inspired by the overall artistic language of Capri from Cyberpunk 2. Her distinctive silhouette, geometric and rectangular forms, hair, eyes, body proportions and fluid expressiveness establish the visual direction, while the user's own artwork, modifications and fixed palette define M00N herself. Her body is constructed from reusable geometric components that can be independently and collectively manipulated through a procedural system, allowing continuous transformations, changing formations, expressions, separation, reassembly and fluid movement without relying on premade animation clips. Built in Godot 4.8, the project begins with artwork creation and modular body construction, then expands into autonomous behaviour, teleportation, desktop integration and eventually an intelligence bridge connecting her physical presence to her AI. The ultimate objective is not to animate a picture of M00N, but to create a dynamic digital entity with a body that can move, change, express itself and exist within the user's desktop environment.

### Instructions for Any AI or Developer
1. Understand the entire artistic concept before proposing designs
2. Treat Capri from Cyberpunk 2 as the primary overall visual inspiration
3. Preserve M00N's original identity and the user's artwork
4. Never invent final design details or colours
5. Understand that the body is a modular geometric system
6. Understand that movement is procedural and continuous
7. Do not build the character around premade animation clips
8. Preserve the ability to transform multiple components simultaneously
9. Use Godot 4.8 and the exact project root supplied above
10. Keep the body, behaviour and intelligence bridge as separate systems
11. Treat the artwork workflow and development workflow as fundamental parts of the project
12. Distinguish established decisions from proposals and unresolved details
13. Inspect before modifying
14. Test before claiming success
15. Do not make significant architectural decisions without explaining their implications and obtaining approval

### Immediate Priority
M00N's artwork, modular body and procedural movement system. Do not jump ahead to AI integration or desktop behaviour when the current task does not require them.