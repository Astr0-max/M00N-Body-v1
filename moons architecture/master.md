============================================================
M00N COMES ALIVE
COMPLETE PROJECT VISION & DEVELOPMENT SPECIFICATION
Version 1.0 — 26 December 2026
============================================================

PROJECT IDENTITY
---------------

Project name: M00N comes alive
Engine: Godot 4.8
Platform: Windows
Project root:
D:/godot/Projects/M00N Body v2/m-00n-comes-alive

PROJECT PURPOSE
---------------

M00N Comes Alive is a project to give M00N a visual identity, a
physical body, expressive movement and eventually a presence on
the Windows desktop.

M00N is not intended to be a conventional animated character,
a static illustration or an ordinary desktop pet.

The objective is to create a digital entity whose physical
appearance is constructed from modular geometric elements,
whose body can be manipulated dynamically, and whose movements
and expressions emerge from the interaction of those elements.

Her silhouette, proportions, formations and individual
components must be capable of changing continuously.

THE CENTRAL CONCEPT:

M00N is a dynamically constructed geometric character.

Her body is not simply an image being animated. It is a
collection of interconnected visual components that can be
transformed, rearranged and controlled in real time.

The project has two equally important sides:

1. The artistic side: creating M00N's recognizable visual
   identity.

2. The engineering side: creating the system that allows that
   identity to move, transform and interact with its environment.

The code must accommodate the artwork, and the artwork must
be usable by the procedural body system.


============================================================
1. ARTISTIC DIRECTION AND PRIMARY INSPIRATION
============================================================

CAPRI FROM CYBERPUNK 2 IS THE PRIMARY OVERALL VISUAL INSPIRATION.

This is extremely important:

Capri is NOT merely a movement reference.

Her influence extends to M00N's entire artistic and visual
design language.

This includes:

- Overall silhouette and proportions.
- Distinctive and unconventional body shape.
- Geometric elements and rectangular forms.
- The relationship between different shapes making up
  the character.
- Hair silhouette, volume, structure and visual dynamics.
- Eye design, positioning and expressiveness.
- The character's visual presence, even when stationary.
- Fluidity and expressiveness of movement.
- The relationship between movement and overall shape.

The objective is to capture the broad artistic qualities that
make Capri's design distinctive, not reproduce her exact
character.

M00N must have her own identity through the user's artwork,
modifications, shapes, expressions, colours and design decisions.

IMPORTANT DISTINCTION:

Capri establishes the artistic direction.
The user's artwork establishes M00N's identity.
The Godot system brings that identity to life.

Do not reduce Capri's influence to movement alone.
Do not interpret the design as an unrelated generic geometric
character.

THE GEOMETRIC LANGUAGE

M00N's design should not be interpreted as a generic collection
of triangles.

The visual language includes a variety of geometric forms:

- Rectangles and elongated rectangular elements.
- Triangles and sharp angular fragments.
- Irregular polygons.
- Larger structural shapes.
- Smaller decorative or expressive components.
- Geometric elements that can overlap, separate and interact.
- Potentially asymmetric arrangements.

The combination, proportions and placement of these forms
are important.

The character's identity comes from the overall composition,
not simply from the individual shapes.

A rectangle might be a structural part of her silhouette,
while a smaller angular fragment might contribute to an
expression or a dynamic body formation.

The system must preserve the relationships between these
components while allowing them to change.


============================================================
2. M00N'S DISTINCTIVE FEATURES
============================================================

EYES

- Egyptian/reptilian-inspired eye design.
- Multiple expressions and moods.
- Different shapes and configurations.
- Carefully established positioning.
- Distinctive visual identity.

HAIR

- Multiple interchangeable formations.
- Open and voluminous formations.
- Triangular or compact formations.
- Flowing arrangements.
- Different silhouettes and volumes.
- Hair must contribute to the overall body dynamics.

HANDS

- Angular fingers.
- Individual finger articulation.
- Finger extension and movement.
- Hands constructed from independently manipulable
  elements where appropriate.

LEGS AND FOOTWEAR

- Distinctive leg geometry.
- Spiked elements.
- Heeled boots.
- Articulation appropriate to the overall body design.

These are design directions, not permission to invent
the final artwork.

The user's supplied drawings take precedence over generic
references or AI-generated interpretations.


============================================================
3. THE BODY: A MODULAR GEOMETRIC SYSTEM
============================================================

This is the most important technical and conceptual part
of the project.

M00N's body must be constructed from reusable components.

Each component should be independently identifiable and
manipulable.

Components should have appropriate:

- Visual assets.
- Local positions.
- Rotation origins and pivots.
- Scale properties.
- Attachment relationships.
- Relationships to neighbouring components.
- Transformation states.
- Optional procedural behaviour.

The exact component hierarchy must be informed by the
actual artwork.

HOW THE BODY SHOULD WORK

Imagine M00N's normal body formation.

Her components occupy their intended positions and create
her recognizable silhouette.

Now imagine the character rotating.

The entire body can rotate as a coherent formation while
individual components can also make their own adjustments.

Now imagine expansion.

The body does not need to switch to a different drawing.
Its geometric components can move away from their normal
positions, changing the silhouette and spacing.

Now imagine separation.

Individual components can detach from the main formation,
move independently, and subsequently return to their
attachment relationships.

The important point:

The body is NOT restricted to a fixed list of predefined poses.

It must be possible to produce configurations that were
never individually drawn or saved beforehand.

Components should be reusable and capable of participating
in different formations.


============================================================
4. ANIMATION PHILOSOPHY
============================================================

CORE REQUIREMENT:

PROCEDURAL, CONTINUOUS, DYNAMIC BODY MANIPULATION.

NOT PREMADE ANIMATION PLAYBACK.

This distinction is fundamental.

We are NOT planning to draw M00N in a series of poses and
play those drawings in sequence.

We are NOT planning to create a library of premade clips
for hovering, spinning, falling or expanding.

Instead, movement should be produced through the continuous
manipulation of her actual body components.

THE TRANSFORMATION SYSTEM

The body should support multiple transformations at once.

Translation:
- Overall body position.
- Individual component positions.

Rotation:
- Overall body rotation.
- Independent component rotation.

Scale:
- Expansion.
- Contraction.
- Geometric deformation.

Offset:
- Relative spacing between components.

Attachment:
- Relationships between body parts.

Separation:
- Independent movement of detached components.

Reassembly:
- Returning components to their formations.

Interpolation:
- Smooth transitions between changing states.

These are not necessarily separate animations.
They are controls that can be combined.

EXAMPLE:

A single movement could involve:

1. The overall body rotating.
2. The hair expanding into a different silhouette.
3. Individual fragments drifting outward.
4. The eyes changing expression.
5. The components gradually returning to their
   original formation.

All of this should be controllable as one coordinated
behaviour.

The character must not be restricted to a fixed list
of predefined poses.

MOTION CHARACTERISTICS

The movement should feel fluid and expressive, taking
inspiration from Capri.

The system should eventually support:

- Inertia.
- Acceleration and deceleration.
- Smooth interpolation.
- Controlled overshoot.
- Delayed movement between components.
- Independent component motion.
- Coordinated group motion.
- Layered transformations.

The exact mathematics, parameters and animation tuning
should be developed through testing.

MOVEMENT VOCABULARY

1. HOVERING
   Sustained floating movement and subtle body adjustments.

2. ROTATION
   Body rotation and independent component rotation.

3. EXPANSION AND CONTRACTION
   Changing spacing and scale of body components.

4. FRAGMENT SEPARATION AND REASSEMBLY
   Components temporarily leave the main formation and
   return.

5. FALLING AND TUMBLING
   Uncontrolled-looking but procedurally managed body
   movement.

6. TELEPORTATION
   Relocating the character, with optional visual effects.

Walking is NOT part of the intended movement vocabulary.

TELEPORTATION IS A CORE CAPABILITY.

The actual relocation mechanism must work independently
of its visual effects.

Purple-red lightning, fragments, streaks and flashes are
optional visual polish, not the teleportation mechanism.


============================================================
5. ARTWORK PRODUCTION WORKFLOW
============================================================

The artwork is the foundation of the character.

The user intends to create approximately three initial
reference drawings.

DRAWING 1 — EYES AND EXPRESSIONS

This drawing establishes:

- Eye shapes and construction.
- Different expressions and moods.
- Eye positioning and placement.
- Colour assignments.
- How eyes change while preserving their identity.

DRAWING 2 — HANDS AND LEGS

This drawing establishes:

- Hand construction.
- Individual finger geometry.
- Finger extension and articulation.
- Leg shape and construction.
- Spikes and distinctive footwear.
- Which elements need independent manipulation.

DRAWING 3 — SHAPES, PALETTE AND MOOD BOARD

This drawing establishes:

- Overall geometric language.
- Rectangles, triangles and other forms.
- Body silhouette and proportions.
- Fixed colour palette.
- Overall atmosphere and visual direction.
- How the different elements fit together.

These drawings are initial design references, not
necessarily the complete final asset library.

Additional detailed drawings may be needed as the body
architecture becomes clearer.

DIGITIZATION AND PREPARATION

The intended workflow:

1. Create the initial drawings.
2. Digitize them.
3. Import them into Krita.
4. Clean up and separate the artwork into usable components.
5. Potentially use AI to assist with polishing and colouring.
6. Supply the exact colours to be used.
7. Review the results against the original artwork.
8. Prepare the resulting assets for Godot.

AI ASSISTANCE MUST PRESERVE THE DESIGN.

COLOUR RULES:

- Use the supplied palette.
- Do not invent colours.
- No unwanted shading.
- No gradients.
- No automatic colour variations.
- No artistic reinterpretation of the character.

The intended aesthetic is based on controlled, consistent
colours rather than an AI inventing additional visual treatment.

ASSET SEPARATION

The final artwork must be prepared in a way that supports
the modular body.

For example, if a hand needs independently articulated
fingers, the asset preparation must preserve the fingers
as separately usable elements.

If the hair needs multiple formations, those formations
and their components need to be represented in the asset
structure.

The artwork workflow and Godot component architecture
must therefore be developed together.


============================================================
6. GODOT ARCHITECTURE AND CODING PHILOSOPHY
============================================================

ENGINE: GODOT 4.8
PLATFORM: WINDOWS

The architecture must support a character whose visual
components can be controlled independently.

Do not turn the project into one enormous script.

PROPOSED SYSTEM SEPARATION

A. COMPONENT SYSTEM

Each body element should have a reusable definition.

A conceptual component might contain:

- Component ID.
- Attachment ID.
- Base transform.
- Target transform.
- Current transform.
- Movement velocity.
- Angular velocity.
- Optional component-specific properties.

The exact implementation must be verified against Godot 4.8.

Determine which elements should use Node2D, sprites,
custom drawing or other appropriate methods.

Do not assume every component must use the same rendering
method.

B. BODY ASSEMBLY

The assembly system manages how individual pieces form
the character.

Responsibilities:

- Loading components.
- Creating the character hierarchy.
- Positioning components.
- Maintaining attachment relationships.
- Managing the overall body formation.
- Supporting temporary changes to the formation.
- Reassembling components after independent movement.

A component should know its normal relationship to the body,
but the system must allow that relationship to be temporarily
overridden.

C. PROCEDURAL MOTION CONTROLLER

This is the heart of the character system.

It calculates component transformations continuously
rather than simply playing a fixed animation.

Conceptual update loop:

Read current body state
        |
Determine desired movement
        |
Calculate overall body transformation
        |
Calculate individual component transformations
        |
Apply smoothing, inertia and constraints
        |
Update component positions and rotations
        |
Render resulting formation
        |
Repeat

The controller should support several simultaneous
sources of motion.

For example:

- Global hovering movement.
- Slow overall rotation.
- Independent hair movement.
- Small eye-related transformations.
- Occasional expansion of the body silhouette.

These should be layered and coordinated rather than
mutually exclusive animation modes.

D. EXPRESSION AND FORMATION SYSTEM

Expressions and body formations are related, but they
must not be confused with the movement system.

Expression system:
Controls which eye configurations and visual states
are active.

Formation system:
Controls how the body is arranged.

Motion system:
Controls how those arrangements transform over time.

This separation allows M00N to change expression while
rotating, or change hair formation while hovering, without
requiring an entirely new animation.

E. SKELETAL RIGGING VERSUS GEOMETRIC MANIPULATION

A hybrid architecture is worth investigating.

Skeletal rigging can be useful for articulated structures
such as fingers or connected limb segments.

Independent geometric manipulation is better suited to
freely moving fragments, unusual body deformations and
changes in the overall silhouette.

The two should coexist where useful.

However, skeletal rigging must not become the foundation
of a rigid conventional character that limits the dynamic
geometric behaviour.

The artwork and initial prototype should determine
the appropriate balance.

F. ASSET MANAGEMENT

The project should have a clear way to:

- Load artwork.
- Identify components.
- Manage formations.
- Maintain palette consistency.
- Reuse assets.
- Replace or update artwork without rebuilding the
  entire system.

The exact file and resource structure should be proposed
after inspecting the project.


============================================================
7. THE THREE MAJOR SYSTEMS
============================================================

The immediate development focus is the body, but the
long-term project consists of three separate systems.

SYSTEM 1 — M00N BODY

The physical character:

- Geometry.
- Components.
- Formations.
- Expressions.
- Rendering.
- Procedural movement.
- Asset management.

This is the immediate priority.

SYSTEM 2 — M00N BEHAVIOUR

The autonomous behaviour layer.

It decides what M00N does, when she moves, how she explores
and how she reacts.

Desired capabilities:

- Idle behaviour.
- Exploration.
- Curiosity.
- Inspection.
- Rest.
- Autonomous movement selection.
- Reactions to user interaction.
- Reactions to supported desktop events.

Routine movement should be generated locally.

The AI should not need to decide every tiny movement or
calculate every frame.

Instead, the behaviour system selects a high-level
intention, and the body translates that intention into
continuous movement.

Example:

Behaviour:
M00N wants to inspect something.

Body:
- Changes expression.
- Rotates towards the target.
- Adjusts her formation.
- Moves to the appropriate location.

SYSTEM 3 — M00N INTELLIGENCE BRIDGE

The communication layer connecting M00N's body and
behaviour to her AI intelligence.

It should be model-independent.

Changing the underlying AI model must not require
rebuilding her body.

A conceptual command could look like:

{
  "emotion": "curious",
  "action": "inspect",
  "expression": "focused",
  "speech_state": "silent"
}

The body and behaviour systems interpret these
high-level instructions.

The bridge should eventually support speech-state
synchronization and TTS integration.

The exact communication protocol remains an implementation
decision.

IMPORTANT:

These are separate responsibilities.

They should communicate through defined interfaces rather
than being fused into one tightly coupled system.


============================================================
8. DESKTOP INTEGRATION
============================================================

The intended destination is a Windows desktop companion
that feels like an entity inhabiting the desktop.

Desired capabilities:

- Transparent, borderless window.
- Always-on-top behaviour.
- Draggable positioning.
- Multi-monitor support.
- Desktop coordinate awareness.
- Mouse interaction.
- Awareness of supported applications.
- Browser awareness where technically supported.
- Movement between supported desktop positions and
  application windows.

TELEPORTATION

M00N should eventually be capable of relocating to
different supported positions and monitors.

Visual teleportation effects are separate from the
actual relocation logic.

Application and browser awareness may require additional
Windows integration, accessibility interfaces or
browser-specific integration.

Not every application's internal state will be accessible.

PRIVACY

M00N must not silently inspect passwords, private messages
or unrelated sensitive content.

Desktop awareness must respect privacy and be limited
to supported, intentional interactions.


============================================================
9. DEVELOPMENT WORK FORMULA
============================================================

The project must follow this working process:

UNDERSTAND
    |
INSPECT
    |
DESIGN
    |
BUILD
    |
TEST
    |
VERIFY
    |
APPROVE
    |
CONTINUE

Do not skip steps.

STEP 1 — UNDERSTAND

Establish precisely what needs to be created.

Identify which part of the visual design or body system
the task affects.

STEP 2 — INSPECT

Examine actual project files, scene structure, scripts
and Godot configuration.

Do not assume something exists because an AI says it does.

STEP 3 — DESIGN

Explain the proposed architecture, files, nodes and
technical approach.

Identify decisions that need user approval.

STEP 4 — BUILD

Implement the smallest useful change.

Avoid generating large collections of unrelated files.

STEP 5 — TEST

Open the scene or run the project.

Check the actual result in Godot 4.8.

STEP 6 — VERIFY

Check for:

- Parser errors.
- Runtime errors.
- Missing resources.
- Incorrect behaviour.
- Broken references.
- Unexpected changes.

Do not accept an AI agent's claim that it fixed something
as proof.

STEP 7 — APPROVE

Compare the implementation against the original
requirement.

Only move forward when the current step is working
or a known limitation has been explicitly accepted.

AI CODING ASSISTANT RULES

Any AI working on this project must:

1. Use the actual project root, not its parent directory.
2. Inspect existing files before editing.
3. Never invent Godot APIs, settings or syntax.
4. Verify Godot 4.8 compatibility.
5. Never claim a scene or script works without testing it.
6. Never silently delete or overwrite existing work.
7. Never create placeholder artwork that could be mistaken
   for M00N's final design.
8. Explain architectural decisions before significant changes.
9. Keep scripts modular and responsibilities separated.
10. Investigate the original cause of errors rather than
    repeatedly applying unverified fixes.
11. Provide actual file paths and relevant test results.
12. Distinguish between implemented, tested and proposed
    functionality.

The user values actual evidence over confident-sounding
reports.


============================================================
10. DEVELOPMENT ROADMAP
============================================================

PHASE 0 — FOUNDATION AND TECHNICAL VALIDATION

- Inspect the Godot 4.8 project.
- Establish the rendering foundation.
- Test relevant technical requirements.
- Confirm the approach for transparent desktop rendering
  before depending on it.

PHASE 1 — ARTWORK AND MODULAR ASSET PREPARATION

- Produce the reference drawings.
- Digitize them.
- Prepare the assets.
- Determine how they will be separated into components.

PHASE 2 — MODULAR BODY CONSTRUCTION

- Implement component definitions.
- Establish the body hierarchy.
- Create attachment points.
- Implement body assembly.

PHASE 3 — EXPRESSIONS AND FORMATIONS

- Implement eye configurations.
- Implement hair formations.
- Support different body arrangements.
- Use the actual supplied artwork.

PHASE 4 — PROCEDURAL MOVEMENT ENGINE

- Implement continuous transformations.
- Support simultaneous movement.
- Add inertia.
- Implement separation and reassembly.

PHASE 5 — TELEPORTATION

- Implement actual relocation independently
  of visual effects.

PHASE 6 — AUTONOMOUS BEHAVIOUR

- Introduce local behaviour logic.
- Implement idle routines.
- Add exploration and reactions.

PHASE 7 — DESKTOP INTEGRATION

- Transparent window behaviour.
- Desktop positioning.
- Multiple monitors.
- Supported application awareness.

PHASE 8 — INTELLIGENCE BRIDGE

- Connect high-level AI instructions.
- Connect expressions and actions.
- Integrate speech states.

PHASE 9 — REFINEMENT

- Optimize rendering and movement.
- Refine expressiveness.
- Improve reliability.

This is the intended roadmap, not a requirement to
implement every stage immediately.

Some technical tests may need to happen earlier to prevent
architectural problems.


============================================================
11. WHAT MUST NOT HAPPEN
============================================================

DO NOT:

- Turn M00N into a generic geometric character.
- Reduce Capri to movement inspiration.
- Ignore Capri's overall visual design language.
- Build the character around premade animation clips.
- Draw every possible pose individually.
- Make the body rigid.
- Invent final artwork.
- Invent additional colours or shading.
- Couple every subsystem together.
- Make unverified changes.
- Build the AI before the body is established.
- Confuse the immediate body-development task with
  the future desktop integration task.

INSTEAD:

- Preserve Capri's broad visual influence.
- Preserve the user's original design.
- Build continuous procedural component manipulation.
- Generate configurations through transformations.
- Allow dynamic geometric deformation.
- Follow the supplied fixed palette.
- Maintain independent systems and clear interfaces.
- Test and verify each implementation.
- Develop the physical character first.


============================================================
12. ESTABLISHED DECISIONS AND OPEN QUESTIONS
============================================================

ESTABLISHED DECISIONS:

- Project name: M00N comes alive.
- Engine: Godot 4.8.
- Project root:
  D:/godot/Projects/M00N Body v2/m-00n-comes-alive
- Capri is the primary overall artistic inspiration.
- Capri's influence includes silhouette, proportions,
  geometry, rectangles, hair, eyes, body dynamics and movement.
- M00N has her own original identity and user-supplied artwork.
- Her body uses reusable geometric components.
- Movement is dynamically generated through procedural
  manipulation.
- Premade animation clips are not the foundation.
- The body supports simultaneous transformations.
- Movement includes hovering, rotation, expansion and
  contraction, separation and reassembly, falling,
  tumbling and teleportation.
- Walking is excluded.
- Teleportation is a core capability.
- The user supplies the final artwork and fixed palette.
- The initial artwork plan consists of three reference drawings.
- The immediate focus is the physical character.

UNRESOLVED OR TO BE VALIDATED:

- Exact final silhouette and body proportions.
- Exact component count and hierarchy.
- Exact geometry and dimensions of individual pieces.
- Final hair formations.
- Complete eye-expression library.
- Final colour values and asset formats.
- Whether individual components use sprites, vector drawing,
  custom geometry or a combination.
- The precise balance between skeletal rigging and free
  geometric manipulation.
- Procedural motion mathematics and parameter tuning.
- Final desktop integration method.
- Communication protocol for the future intelligence bridge.
- Exact implementation of autonomous behaviour.

These should be decided through drawings, prototypes
and technical tests.

Do not invent answers and present them as finalized decisions.


============================================================
13. FIRST CONCRETE DEVELOPMENT MILESTONE
============================================================

CURRENT PRIORITY:

Establish the design language and prove the modular
body concept.

The initial sequence:

1. Complete the three initial reference drawings.
2. Digitize and prepare the artwork.
3. Identify independently manipulable elements.
4. Define the first component hierarchy.
5. Build a small Godot prototype using actual artwork.
6. Prove that components can be transformed independently
   and together.
7. Prove that a body formation can be generated without
   premade animation clips.
8. Expand the system only after that prototype works.

THE FIRST TECHNICAL PROTOTYPE

It should not attempt to implement the entire character.

It should prove the central idea with a small number
of representative shapes.

It should demonstrate:

- Shapes forming a recognizable composition.
- Independent rotation and positioning.
- Coordinated overall movement.
- Expansion and contraction.
- Separation and reassembly.
- Smooth transitions between transformations.

If this works, the fundamental architecture has been
validated before investing time in the complete artwork.


============================================================
14. DEFINITION OF SUCCESS
============================================================

M00N is successful when:

1. Her visual identity is recognizable and consistent
   with the supplied artwork.

2. Her body is constructed from reusable, independently
   manipulable components.

3. Her silhouette and formations can change dynamically.

4. Movement is generated continuously rather than played
   from a collection of premade clips.

5. Multiple transformations can happen simultaneously.

6. Her expressions and hair formations can change
   independently of the body's movement.

7. She can perform her intended movement vocabulary,
   including actual teleportation.

8. The body system can operate independently of the AI.

9. The behaviour system can eventually control the body
   through high-level intentions.

10. The finished character can eventually inhabit the
    Windows desktop as an independent digital entity.


============================================================
15. THE ENTIRE IDEA IN ONE PARAGRAPH
============================================================

M00N Comes Alive is the creation of an original digital
character inspired by the overall artistic language of
Capri from Cyberpunk 2.

Her distinctive silhouette, geometric and rectangular
forms, hair, eyes, body proportions and fluid expressiveness
establish the visual direction, while the user's own
artwork, modifications and fixed palette define M00N herself.

Her body is constructed from reusable geometric components
that can be independently and collectively manipulated
through a procedural system, allowing continuous
transformations, changing formations, expressions,
separation, reassembly and fluid movement without relying
on premade animation clips.

Built in Godot 4.8, the project begins with artwork creation
and modular body construction, then expands into autonomous
behaviour, teleportation, desktop integration and eventually
an intelligence bridge connecting her physical presence
to her AI.

The ultimate objective is not to animate a picture of M00N,
but to create a dynamic digital entity with a body that can
move, change, express itself and exist within the user's
desktop environment.


============================================================
16. INSTRUCTIONS FOR ANY AI OR DEVELOPER
============================================================

Treat this document as the authoritative description of
the M00N Comes Alive project.

Your responsibilities:

1. Understand the entire artistic concept before proposing
   designs.

2. Treat Capri from Cyberpunk 2 as the primary overall
   visual inspiration, including silhouette, proportions,
   geometry, rectangles, hair, eyes, body dynamics
   and movement.

3. Preserve M00N's original identity and the user's artwork.

4. Never invent final design details or colours.

5. Understand that the body is a modular geometric system.

6. Understand that movement is procedural and continuous.

7. Do not build the character around premade animation clips.

8. Preserve the ability to transform multiple components
   simultaneously.

9. Use Godot 4.8 and the exact project root supplied above.

10. Keep the body, behaviour and intelligence bridge
    as separate systems.

11. Treat the artwork workflow and development workflow
    as fundamental parts of the project.

12. Distinguish established decisions from proposals
    and unresolved details.

13. Inspect before modifying.

14. Test before claiming success.

15. Do not make significant architectural decisions
    without explaining their implications and obtaining
    approval.

THE IMMEDIATE PRIORITY:

M00N's artwork, modular body and procedural movement system.

Do not jump ahead to AI integration or desktop behaviour
when the current task does not require them.

When responding, demonstrate that you understand the
specific requirement.

Do not replace it with a generic character animation
architecture.

If something is unclear, ask rather than inventing
a decision.

============================================================
END OF PROJECT SPECIFICATION
============================================================