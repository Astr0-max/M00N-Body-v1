# 08_DEVELOPMENT_ROADMAP.md

## M00N Comes Alive — Development Roadmap

### Overview
The project follows a phased approach, moving from foundation to full realization. Each phase builds upon the previous one. **Do not skip steps.**

### Phase 0 — Foundation and Technical Validation
**Timing:** Before substantive development begins

**Objectives:**
- Inspect the Godot 4.8 project
- Establish the rendering foundation
- Test relevant technical requirements
- Confirm the approach for transparent desktop rendering before depending on it

**Key Tasks:**
1. ✅ **Project root confirmation** — Verify D:/godot/Projects/M00N Body v2/m-00n-comes-alive is correct
2. ✅ **Project.godot inspection** — Read and understand existing configuration
3. ✅ **Res directory inspection** — Complete the res:// directory structure analysis
4. ✅ **Moons Architecture folder verification** — Read the master specification
5. ✅ **Technical feasibility test** — Test Godot 4.8 can handle modular component rendering
6. ✅ **Rendering foundation** — Confirm CanvasItem stretch mode, transparent window approach
7. ✅ **Initial prototype environment** — Get Godot project running with a basic scene

**Deliverables:**
- Verified project structure
- Technical requirements documented
- Confirmation that the approach is viable
- Ready-to-use Godot project environment

**Validation Criteria:**
- Godot 4.8 opens the project without errors
- A basic Node2D scene can be created and rendered
- Transparent window approach is confirmed viable
- All existing files preserved and readable

---

### Phase 1 — Artwork and Modular Asset Preparation
**Timing:** ~1-2 weeks (can overlap with Phase 2)

**Objectives:**
- Produce the three initial reference drawings
- Digitize them
- Prepare the assets
- Determine how they will be separated into components

**Key Tasks:**
1. **Drawing 1 — Eyes and Expressions**
   - Create eye shapes and construction drawings
   - Design multiple expressions and moods
   - Establish eye positioning and placement
   - Assign initial colours from the fixed palette

2. **Drawing 2 — Hands and Legs**
   - Create hand construction drawings
   - Design individual finger geometry
   - Finger extension and articulation design
   - Leg shape and construction
   - Spike and footwear design
   - Identify which elements need independent manipulation

3. **Drawing 3 — Shapes, Palette and Mood Board**
   - Create overall geometric language drawing
   - Define rectangles, triangles and other forms
   - Establish body silhouette and proportions
   - **Define the fixed colour palette** (CRITICAL — no deviations)
   - Define overall atmosphere and visual direction
   - Show how the different elements fit together

4. **Digitization**
   - Digitize all three drawings
   - Import into Krita
   - Clean up and separate into usable components
   - Verify all colours are from the supplied palette
   - Document any AI assistance (must preserve design)

5. **Component Separation Determination**
   - Based on the digitized artwork, identify which elements need independent manipulation
   - Create a component map: which artwork piece becomes which Godot component
   - Define pivot points for each component
   - Document attachment relationships

6. **Asset Preparation for Godot**
   - Prepare assets for Godot import
   - Set up file organization: `res://assets/moon/<part>/`
   - Create palette reference file
   - Name assets consistently

**Deliverables:**
- Three completed reference drawings (scan/digitized)
- Artwork separated into manipulable components in Krita
- Fixed palette documented and validated
- Component map: artwork → Godot component assignments
- Assets ready for Godot import
- Pivot points and attachment points documented

**Validation Criteria:**
- All three drawings are complete and digitized
- Artwork can be separated into the identified components
- Fixed palette has no colours outside the intended range
- AI assistance (if used) preserves the design and palette
- Component map is clear and actionable
- Assets import correctly into Godot 4.8

---

### Phase 2 — Modular Body Construction
**Timing:** ~2-3 weeks after Phase 1 begins

**Objectives:**
- Implement component definitions
- Establish the body hierarchy
- Create attachment points
- Implement body assembly

**Key Tasks:**
1. **Component Definition Implementation**
   - Create `moon_component.gd` script based on the Component System docs
   - Define component class with: ID, transforms, attachment info, state flags
   - Implement pivot point support
   - Implement separation/reassembly flags and progress
   - Create component base that can use Sprite2D, custom drawing, or other rendering

2. **Component Instances for M00N**
   - Create individual component instances based on the component map from Phase 1
   - Assign each artwork piece to its corresponding component script
   - Set base transforms (normal/rest positions)
   - Set pivot points from the artwork analysis
   - Assign attachment IDs (what each component attaches to)

3. **Body Assembly System**
   - Create `moon_body_assembly.gd` script
   - Implement `assemble_body()` — load all components, create hierarchy
   - Implement `set_formation(name)` — change the body arrangement
   - Implement `separate_component(id)` — detach a component
   - Implement `reassemble_component(id)` — return component to formation
   - Manage the current body formation state
   - Handle component parenting/parent-child relationships

4. **Initial Body Formation**
   - Set up the "normal" or "default" body formation
   - All components in their rest positions
   - Silhouette matches the reference artwork
   - Verify the formation looks like M00N (not a random collection of shapes)

5. **Basic Component Testing**
   - Each component can be independently manipulated
   - Position changes work
   - Rotation around pivot points works
   - Scale changes work
   - Separation and reassembly basic functionality

**Deliverables:**
- `moon_component.gd` script fully implemented
- Individual component instances created and assigned
- `moon_body_assembly.gd` script fully implemented
- Default body formation assembled and looking like M00N
- Basic component manipulation tested (position, rotation, scale)
- Separation and reassembly functional at basic level

**Validation Criteria:**
- Godot project runs with M00N's body assembled
- The silhouette recognizable as M00N (based on artwork)
- Each component can be independently positioned, rotated, scaled
- `separate_component()` works without breaking the system
- `reassemble_component()` returns components to normal formation
- Default formation is stable and doesn't drift

---

### Phase 3 — Expressions and Formations
**Timing:** ~2-3 weeks after Phase 2 begins (can overlap slightly)

**Objectives:**
- Implement eye configurations
- Implement hair formations
- Support different body arrangements
- Use the actual supplied artwork

**Key Tasks:**
1. **Expression System Implementation**
   - Create `moon_expression_controller.gd` script
   - Load expression data from JSON files in `res://data/moon/expressions/`
   - Implement `set_expression(name)` — activate a named expression
   - Implement `set_expression_target(name)` — transition toward expression
   - Implement smooth expression transitions (interpolate between configurations)
   - Apply eye configurations to the actual eye components (iris, pupil, eyelid)
   - Support at least 4-6 expressions initially: neutral, curious, focused, happy, sad, angry

2. **Expression Data Files**
   - Create JSON expression files based on Drawing 1 (Eyes and Expressions)
   - `neutral.json`, `curious.json`, `focused.json`, `happy.json`, `sad.json`, `angry.json`
   - Each file contains: eye shape, iris position, pupil size, eyelid position, glow intensity
   - Colours from the fixed palette only

3. **Formation System Implementation**
   - Create `moon_formation_controller.gd` script
   - Load formation data from JSON files in `res://data/moon/formations/`
   - Implement `set_formation(name)` — activate a named formation
   - Implement `set_formation_target(name)` — transition toward formation
   - Support at least 2-3 formations initially: normal, expanded, contracted
   - Each formation specifies component positions, rotations, scales

4. **Formation Data Files**
   - Create JSON formation files based on the body architecture
   - `normal.json` — M00N's default formation
   - `expanded.json` — body expanded, components spread further
   - `contracted.json` — body contracted, components closer together
   - Each file specifies: for each component, position, rotation, scale

5. **Expression + Formation Independence**
   - Verify expressions and formations can vary independently
   - Test: neutral expression + expanded formation works
   - Test: curious formation + contracted works
   - Test: simultaneous expression + formation transition works
   - Ensure no hardcoded restrictions on expression + formation combinations

6. **Artwork Integration**
   - Replace placeholder geometric shapes with actual artwork
   - Verify eye components use the drawn eye designs
   - Verify hair components use the drawn hair designs
   - Verify formation arrangements match the reference artwork

**Deliverables:**
- `moon_expression_controller.gd` fully implemented
- 4+ expression JSON data files created and loaded
- `moon_formation_controller.gd` fully implemented
- 2+ formation JSON data files created and loaded
- Expression system drives eye changes independently of body movement
- Formation system changes body arrangement independently
- Expression + formation independence verified
- Actual artwork integrated and visible in expressions/formations

**Validation Criteria:**
- Expression system can switch between all implemented expressions
- Expression transitions are smooth (no snapping)
- Formation system can switch between all implemented formations
- Formation transitions smoothly move components to new positions
- Expression and formation can be changed independently (orthogonal)
- Simultaneous expression + formation transition works without errors
- Artwork is visible and recognizable in all configured states
- All colours come from the fixed palette

---

### Phase 4 — Procedural Movement Engine
**Timing:** ~3-4 weeks (this is the substantial technical phase)

**Objectives:**
- Implement continuous transformations
- Support simultaneous movement
- Add inertia
- Implement separation and reassembly

**Key Tasks:**
1. **Procedural Motion Controller Implementation**
   - Create `moon_motion_controller.gd` script
   - This is the heart of the character system
   - **NOT** a list of predefined animation clips
   - Calculates component transforms continuously

3. **Motion Update Loop** (per physics process)
   - Read current body state
   - Determine desired movement from all active sources
   - Calculate overall body transformation
   - Calculate individual component transformations
   - Apply smoothing, inertia and constraints
   - Update component positions and rotations
   - Render the resulting formation

4. **Movement Sources** (layered, simultaneous)
   - **Global hovering** — slow, sustained floating movement
   - **Overall rotation** — body rotation with inertia
   - **Independent hair movement** — hair drifting, wind-like
   - **Eye-related transformations** — expression-connected small movements
   - **Body expansion/contraction** — silhouette changing
   - **Component separation/reassembly** — some components drift away

5. **Inertia Implementation**
   - Each component tracks velocity
   - Velocity changes gradually, not instantly
   - `velocity = lerp(velocity, target, dt * inertia_factor)`
   - Heavier components move slower, lighter ones more responsively
   - Gives M00N's movement a sense of weight and physicality

6. **Interpolation**
   - All transform changes use interpolation
   - `current = lerp(current, target, dt * speed)`
   - Configurable speed per-component
   - Easing functions for natural movement

7. **Separation and Reassembly** (procedural, not binary)
   - Separation progress: 0 (attached) to 1 (fully separated)
   - `current_transform = lerp(normal_transform, separated_transform, separation_progress)`
   - Reassembly progress: 0 (separated) to 1 (fully reattached)
   - Smooth transition between states
   - Components don't just snap between attached/separated

8. **Simultaneous Movement Combination**
   - All movement sources active at once
   - Their effects are combined (added/multiplied)
   - Example: body rotates + hovers + hair moves + expression updates + some components separate
   - All of this every physics frame

9. **Motion Parameters**
   - Define reasonable default values
   - Hovering amplitude and frequency
   - Rotation speed and inertia factor
   - Expansion/contraction speed
   - Separation/reassembly speed
   - Interpolation speeds

10. **Artwork Integration**
    - Motion controller operates on real M00N components
    - Transform calculations respect the component system
	- Inertia and interpolation feel right with the artwork's weight/scale
	- No component transforms go outside reasonable bounds

**Deliverables:**
- `moon_motion_controller.gd` fully implemented
- Motion update loop running every physics process
- 3+ movement sources active simultaneously demonstrated
- Inertia system working (velocity doesn't change instantly)
- Interpolation smoothing all transforms
- Separation progress from 0 to 1 smooth
- Reassembly progress smooth return to normal
- 3+ movement sources combined in one coherent movement
- Inertia gives M00N weighty, physical movement
- Real artwork driving the motion

**Validation Criteria:**
- The motion controller runs every physics process without errors
- Multiple movement sources combine without breaking each other
- Inertia makes movement feel weighty, not jittery
- Interpolation smooths all changes (no snapping)
- Separation progress is continuous (not binary 0/1)
- Reassembly gradually returns components to normal
- Combined movement produces coherent, non-chaotic result
- The body's movement feels expressive and alive (not random)
- All component transforms stay within reasonable bounds
- Real artwork drives the motion without breaking

---

### Phase 5 — Teleportation
**Timing:** ~2-3 weeks after Phase 4 begins

**Objectives:**
- Implement actual relocation independently of visual effects

**Key Tasks:**
1. **Teleportation Mechanism**
   - Calculate new position/rotation for M00N
   - Move the body to the new location
   - Work independently of visual effects
   - Support multi-monitor relocation

2. **Teleportation Commands**
   - `teleport_to(position)` — move M00N to an absolute position
   - `teleport_to_relative(delta)` — move by a relative amount
   - `teleport_to_monitor(monitor_id)` — move to a specific monitor
   - The mechanism works regardless of visual effects

3. **Visual Teleportation Effects** (optional, separate from mechanism)
   - Purple-red lightning, fragments, streaks, flashes
   - These are visual polish, not the mechanism itself
   - Can be added later without changing the teleportation code
   - Triggered after the actual relocation happens

4. **Desktop Integration Preparation**
   - Teleportation works within the desktop coordinate system
   - Supports moving between monitors
   - Respects desktop bounds (optional, can go anywhere)
   - Ready for when desktop integration is Phase 7

**Deliverables:**
- Teleportation mechanism implemented (position/rotation change)
- `teleport_to()` and `teleport_to_relative()` functions
- Multi-monitor support awareness (structure in place)
- Visual effects are separate from the mechanism
- Teleportation works before desktop integration

**Validation Criteria:**
- `teleport_to()` moves M00N to the specified position
- `teleport_to_relative()` moves M00N by the delta amount
- The body arrives at the new position smoothly (or instantly, as designed)
- The mechanism works independently of any visual effects
- Multi-monitor awareness is set up (even if not fully tested yet)
- No errors when teleporting

---

### Phase 6 — Autonomous Behaviour
**Timing:** ~3-4 weeks after Phase 5 begins

**Objectives:**
- Introduce local behaviour logic
- Implement idle routines
- Add exploration and reactions

**Key Tasks:**
1. **Behaviour System Light Implementation**
   - Create lightweight behaviour logic that sits atop the body system
   - Does NOT drive every tiny movement — the body system handles that
   - Selects high-level intentions

2. **Idle Behaviour**
   - M00N has an "idle" state when the user isn't interacting
   - Subtle movement: slight hovering, gentle breathing-like oscillations
   - Random but controlled component adjustments
   - Expression changes at a low rate (e.g., every few seconds)

3. **Exploration Behaviour**
   - M00N "explores" her environment
   - Subtle movement changes
   - Maybe a slight tilt of the head/torso
   - Expression change to indicate curiosity

4. **Inspection Behaviour**
   - M00N inspects something (user input or target)
   - Changes expression to "focused"
   - Rotates toward the target
   - Adjusts formation slightly
   - Moves toward the appropriate location

5. **Rest Behaviour**
   - M00N rests/relaxes
   - Slower movement, more relaxed expressions
   - Maybe a "tired" expression after extended activity

6. **Behaviour → Body Translation**
   - Behaviour system selects intention (e.g., "inspect")
   - Body system translates that intention into continuous movement
   - Example: "inspect" → change expression to focused, rotate toward target, adjust formation, move location
   - The AI doesn't calculate every frame — it sends intentions, the body generates the movement

7. **User Interaction Reactions**
   - When the user interacts with M00N (click, hover, etc.)
   - Reaction expression changes
   - Movement reaction (maybe a small bounce or shift)
   - Acknowledgment of the interaction

8. **Behaviour Data**
   - Behaviour state files (IDLE, EXPLORING, INSPECTING, REST)
   - Transition behaviours between states
   - Configuration of behaviour parameters

**Deliverables:**
- Lightweight behaviour system implemented (not driving every frame)
- Idle behaviour with subtle, autonomous movement
- Exploration behaviour with curiosity-indicating changes
- Inspection behaviour with target-focused movement
- Rest behaviour with relaxed expressions
- Behaviour → body translation system (intentions → continuous movement)
- User interaction reaction responses

**Validation Criteria:**
- Idle behaviour runs autonomously with subtle movement
- Exploration behaviour makes M00N appear curious
- Inspection behavior rotates toward and moves target
- Rest behaviour has relaxed expressions and slower movement
- Behaviour intentions translate into body movement without the AI driving every frame
- User interactions trigger appropriate reactions
- Behaviour system doesn't break the existing body/motion systems
- Movement feels autonomous, not robotic or forced

---

### Phase 7 — Desktop Integration
**Timing:** ~4-5 weeks after Phase 6 begins

**Objectives:**
- Transparent, borderless window
- Always-on-top behaviour
- Draggable positioning
- Multi-monitor support

**Key Tasks:**
1. **Godot Desktop Window Setup**
   - Configure Godot 4.8 for transparent, borderless window
   - `window/titlebar/visible` set to false
   - `window/extras/menu` set to false
   - `window/position` set appropriate mode
   - CanvasItem stretch settings for proper display

2. **Always-on-Top**
   - `window/always_on_top` enabled
   - M00N stays above other windows
   - Can be toggled on/off

3. **Draggable Positioning**
   - User can click and drag M00N around the desktop
   - Mouse event handling in Godot
   - Position saving/restoring
   - Boundary checking (optional — can go anywhere or within desktop bounds)

4. **Multi-Monitor Support**
   - Detect available monitors
   - M00N can be moved between monitors
   - Teleportation system supports monitor relocation (from Phase 5)
   - Primary monitor vs secondary monitor handling

5. **Desktop Coordinate Awareness**
   - M00N knows her position on the desktop
   - Can report: `get_screen_position()`
   - Can coordinate with other applications' coordinates

6. **Mouse Interaction**
   - M00N can receive mouse events
   - Click detection on M00N's area
   - Hover detection
   - Reaction to clicks (expression changes, behaviour triggers)

7. **Supported Applications Awareness** (basic)
   - Basic awareness of what's on the desktop
   - Not inspecting passwords or private messages (privacy!)
   - General position awareness
   - Respect privacy limits

**Deliverables:**
- Godot project configured for transparent borderless window
- Always-on-top behaviour functional
- M00N draggable with mouse
- Multi-monitor detection and switching
- Desktop coordinate reporting
- Basic mouse interaction (click/hover on M00N)
- Privacy-respecting desktop awareness

**Validation Criteria:**
- Godot window is transparent and borderless
- Window is always on top of other applications
- User can click and drag M00N to different positions
- M00N can be moved between detected monitors
- `get_screen_position()` returns correct desktop coordinates
- Clicking on M00N triggers reactions (expression change, etc.)
- Hovering over M00N triggers different reactions
- No sensitive content is inspected (privacy respected)
- Window doesn't crash or cause Godot editor issues

---

### Phase 8 — Intelligence Bridge
**Timing:** ~3-4 weeks after Phase 7 begins

**Objectives:**
- Connect high-level AI instructions
- Connect expressions and actions
- Integrate speech states

**Key Tasks:**
1. **Communication Protocol**
   - Define the interface between AI and M00N
   - Model-independent (changing AI model doesn't break M00N)
   - Conceptual command format: `{"emotion": "curious", "action": "inspect", "expression": "focused", "speech_state": "silent"}`

2. **Expression-Action Connection**
   - AI behaviour → expression system
   - `"action": "inspect"` → `set_expression("focused")`
   - `"action": "rest"` → `set_expression("tired")`
   - `"action": "curious"` → `set_expression("curious")`

3. **Movement-Action Connection**
   - AI behaviour → motion system intentions
   - `"action": "move_to"` → motion controller receives target position
   - `"action": "inspect"` → motion rotates toward target, changes formation

4. **Speech State Synchronization**
   - `"speech_state": "silent"` — M00N doesn't speak (or makes subtle sounds)
   - `"speech_state": "speaking"` — TTS or speech animation
   - Bridge coordinates speech state with expressions (e.g., mouth animation)

5. **Model-Independence Verification**
   - Test that changing the underlying AI model doesn't require rebuilding M00N's body
   - The bridge should be a thin layer, not deeply embedded in the body code
   - All M00N knowledge is in the body/behaviour systems, not the AI

6. **Future-Proofing**
   - The protocol works with different AI models
   - New capabilities can be added without breaking existing ones
   - Documentation of the interface for future developers

**Deliverables:**
- Communication protocol defined and documented
- Expression-action connections implemented
- Movement-action connections implemented
- Speech state synchronization setup
- Model-independence verified
- Protocol documented for future developers

**Validation Criteria:**
- AI can send commands that change M00N's expression
- AI can send commands that influence M00N's movement intentions
- Speech state synchronizes with expressions
- Protocol is model-independent (tested with different mock models)
- Commands don't break existing body/expression/motion systems
- Documentation is clear and complete

---

### Phase 9 — Refinement
**Timing:** Ongoing, after Phase 8

**Objectives:**
- Optimize rendering and movement
- Refine expressiveness
- Improve reliability

**Key Tasks:**
1. **Performance Optimization**
   - Profile the motion controller
   - Ensure inertia/interpolation doesn't cause slowdowns
   - Optimize component transform calculations
   - Test with many components active

2. **Movement Refinement**
   - Fine-tune inertia factors
   - Adjust interpolation speeds
   - Fine-tune separation/reassembly speeds
   - Make movement more expressive, less mechanical

3. **Expression Refinement**
   - Add more expressions if desired
   - Fine-tune transition speeds
   - Ensure eye designs preserve identity across all expressions
   - Maybe add blinking animation system

4. **Reliability Improvements**
   - Fix any edge cases discovered during testing
   - Ensure separation/reassembly always recover
   - Handle missing assets gracefully
   - Error handling for invalid formation/expression names

5. **User Experience Polish**
   - Adjust movement to feel "right"
   - Make expressions more readable to the user
   - Refine the desktop interaction flow
   - Get feedback from the user (you, moony!)

**Deliverables:**
- Performance-proven system (no significant slowdown)
- Fine-tuned movement parameters
- Refined expression set with smooth transitions
- Reliable system (edge cases handled)
- User feedback incorporated
- Final validation against all 10 success criteria

**Validation Criteria:**
- Project runs at acceptable performance (Godot 4.8 standards)
- Movement feels expressive and alive, not mechanical
- All expressions are readable and convey the intended mood
- System is reliable during extended use
- User is satisfied with the result
- All 10 success criteria from the project spec are met (or there's a documented plan to meet them)

---

### Roadmap Summary Table

| Phase | Focus | Key Deliverable | Time (approx) |
|-------|-------|----------------|---------------|
| 0 | Foundation | Project verified, tech validated | 1 week |
| 1 | Artwork | 3 drawings, digitized, palette defined | 1-2 weeks |
| 2 | Modular Body | Components assembled, formation working | 2-3 weeks |
| 3 | Expressions | Expression system, formations working | 2-3 weeks |
| 4 | Motion Engine | Procedural movement, inertia, separation | 3-4 weeks |
| 5 | Teleportation | Relocation mechanism | 2-3 weeks |
| 6 | Behaviour | Autonomous idle/explore/inspect/rest | 3-4 weeks |
| 7 | Desktop | Transparent window, draggable, multi-monitor | 4-5 weeks |
| 8 | Bridge | AI communication protocol | 3-4 weeks |
| 9 | Refinement | Performance, polish, user satisfaction | Ongoing |

### Dependencies Between Phases
- Phase 0: No dependencies (foundation)
- Phase 1: Can start after Phase 0, overlaps with Phase 2
- Phase 2: Starts after Phase 1 artwork is digitized + component map created
- Phase 3: Starts after Phase 2 body is assembled with basic components
- Phase 4: Starts after Phase 3 expressions/formations integrate with real artwork
- Phase 5: Starts after Phase 4 procedural motion is working with real artwork
- Phase 6: Starts after Phase 5 motion works reliably
- Phase 7: Starts after Phase 6 behaviour is functional
- Phase 8: Starts after Phase 7 desktop is functional
- Phase 9: Starts after Phase 8, ongoing

**Critical Path:** 0 → 1 → 2 → 3 → 4 → 5 → 6 → 7 → 8 → 9

**Important:** Phases can overlap where noted, but the critical path must follow dependencies. Don't start Phase 4 (procedural motion) until Phase 3 (expressions/formations) has the body working with real artwork, or you'll be moving geometry that doesn't yet have its artwork integrated.

### What This Roadmap Is NOT
- A rigid contract — phases can shift based on discoveries
- All tasks must be done in exact order — some overlap is expected and healthy
- Complete — some phases may be adjusted based on what works/doesn't
- Without room for iteration — the whole point is to iterate and improve

### What This Roadmap IS
- A guide to keep scope from expanding infinitely
- A critical path to ensure the project moves forward
- A dependency map to prevent dead ends
- A shared understanding of the project's intended trajectory
- Flexible enough to adapt while maintaining forward momentum

### Next Recommended Task
Based on where you are now (just starting), the very next task is:

**Begin Phase 1: Artwork and Modular Asset Preparation**
- Complete the three reference drawings
- Digitize them
- Separate into components
- Define the fixed palette

This is the absolute foundation. Without the artwork, the rest of the project has no shape to inhabit. Start here, and the rest will follow the roadmap.

### Roadmap Validation Checklist (At Any Point)
- [ ] Current phase's deliverables are being worked on
- [ ] Dependencies from previous phases are satisfied
- [ ] No phase is started before its dependencies are met (except where overlap is allowed)
- [ ] The critical path is generally being followed
- [ ] Any deviations from the roadmap are documented
- [ ] The user (moony) is aware of the current phase and goals
