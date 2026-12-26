# 07_GODOT_PROJECT_STRUCTURE.md

## M00N Comes Alive — Godot Project Structure

### Complete Directory Tree Explanation

This document explains every directory in the project, its responsibility, and which system owns it. The structure supports the separation between artwork, components, procedural movement, expressions, formations, testing, and future systems.

### Root Directory: res://

The Godot project root. All paths in this document are relative to this directory.

---

### 1. assets/ — Visual and Reference Assets

**Owner: Artwork & Component System**

This directory contains all visual assets and reference materials. It is separated from scripts to keep the code clean and art-focused.

#### assets/moon/ — M00N-Specific Visual Assets
All geometric components' visual assets live here. Organized by body part.

##### assets/moon/eyes/ — Eye Components and Assets
- **Owner: Expression System**
- Contains eye-related visual assets
- Iris textures, pupil assets, eyelid references
- Eye component artwork for the modular system
- Sub-components: iris, pupil, cornea, eyelashes if separately manipulable
- **Key files:** eye_texture.png, iris_reference.json, pupil_assets/

##### assets/moon/hair/ — Hair Components and Formations
- **Owner: Formation System / Hair System**
- Hair strand assets, formation references
- Multiple hair formation variants
- Hair fragments that can move independently
- **Key files:** hair_main.png, hair_formation_*.json, hair_fragment_*.png

##### assets/moon/head/ — Head Component
- **Owner: Component System**
- The head's main geometric shape
- Hair attachment points
- Eye mounting references
- **Key files:** head_shape.png, hair_attachment_ref.json

##### assets/moon/torso/ — Torso Component
- **Owner: Component System**
- Main body trunk/ torso geometric form
- Structural rectangle or polygon
- Attachment points for limbs
- **Key files:** torso_shape.png, attachment_points.json

##### assets/moon/arms/ — Arms Components
- **Owner: Component System**
- Left and right arm geometric forms
- Shoulder, elbow, wrist articulation references
- **Key files:** arm_l_shape.png, arm_r_shape.png, elbow_joint_ref.png

##### assets/moon/hands/ — Hands Components
- **Owner: Component System / Expression System**
- Angular fingers, individually manipulable elements
- Finger segments that can extend/retract
- **Key files:** hand_l_base.png, finger_l_1.png, finger_l_2.png, finger_l_3.png, hand_r_*(same structure)

##### assets/moon/legs/ — Legs Components
- **Owner: Component System**
- Distinctive leg geometry, spiked elements
- Footwear references
- **Key files:** leg_l_shape.png, leg_r_shape.png, boot_spike_ref.png, footwear_ref.png

##### assets/moon/feet/ — Feet Components
- **Owner: Component System**
- Foot geometry, distinctive shape
- **Key files:** foot_l.png, foot_r.png

##### assets/moon/details/ — Decorative/Expressive Components
- **Owner: Component System / Expression System**
- Smaller elements that contribute to expression or dynamics
- Decorative fragments, accents, markings
- **Key files:** various small geometric shapes, marking textures

##### assets/moon/effects/ — Visual Effect Assets
- **Owner: Motion System / Rendering**
- Temporary visual effects, particle configurations
- Lightning streaks (for teleportation, optional)
- Glow effects, halo elements
- **Key files:** glow_texture.png, particle_config.json, teleport_effect_*.png

#### assets/references/ — Reference and Inspiration Materials

##### assets/references/artwork/ — Reference Drawings
- **Owner: Artwork Workflow**
- The three initial reference drawings
- Drawing 1 — Eyes and Expressions (SVG/PNG)
- Drawing 2 — Hands and Legs (SVG/PNG)
- Drawing 3 — Shapes, Palette and Mood Board (SVG/PNG)
- Scanned traditional drawings
- Progress shots of digitization
- **Key files:** eyes_expressions.png, hands_legs.png, shapes_palette.png

##### assets/references/inspiration/ — Artistic Inspiration
- **Owner: Artistic Direction**
- Capri from Cyberpunk 2 reference images
- Geometric design language references
- Silhouette analysis documents
- Colour palette inspiration
- **Key files:** capri_silhouette.jpg, geometric_references.png, colour_inspiration.png

##### assets/references/palettes/ — Fixed Colour Palette
- **Owner: Artwork Enforcement**
- The definitive M00N colour palette
- No gradients, no shading variations
- Solid colour swatches only
- **Key files:** moon_palette.godotpalette, palette_reference.txt
- **Enforcement:** All new assets must use colours from this palette

---

### 2. scenes/ — Godot Scenes

**Owner: Scene Assembly System**

This directory contains all Godot scenes in the project. Scenes are organized by function.

#### scenes/moon/ — M00N Main Scene
- **Owner: Body Assembly System**
- The main M00N character scene
- Holds the complete body hierarchy
- Root Node2D or CharacterBody2D
- Contains all component instances
- **Key nodes:** MoonBodyAssembly, MoonExpressionController, MoonMotionController
- **Purpose:** The scene the user runs to see M00N in action

#### scenes/components/ — Component Test Scenes
- **Owner: Testing System**
- Individual scenes for testing single components
- Used during development to verify component behaviour
- Can test: independent manipulation, transforms, separation/reassembly
- **Key setups:** test_single_component.tscn, component_transform_test.tscn
- **Purpose:** Developer debugging and verification

#### scenes/testing/ — General Testing Scene
- **Owner: Testing System**
- The prototype scene for testing the modular component system
- Uses temporary geometric shapes (NOT M00N's final artwork)
- Demonstrates: multiple independently identifiable components, independent position/rotation changes, group movement, expansion/contraction, separation/reassembly
- **Labelling:** Must be clearly labelled as a prototype scene
- **Purpose:** Validating the core architecture before adding artwork

---

### 3. scripts/ — All GDScript Source Files

**Owner: Code Architecture System**

This is the largest directory, containing all project scripts. Organized by system responsibility.

#### scripts/moon/ — M00N-Specific Scripts
All M00N-related scripts live here, separated from desktop/behaviour/integration scripts.

##### scripts/moon/core/ — Core System Scripts
- **Owner: Core Body Architecture**
- Scripts that form the foundation of the body system
- Not dependent on higher-level systems

###### moon_character_controller.gd
- **Responsible for coordinating the overall character**
- Does NOT contain every component's implementation
- Orchestrates between motion, expressions, formation systems
- Updates each physics step
- **Key responsibilities:**
  - Overall character state management
  - Coordination between motion, expression and formation systems
  - Entry point for the physics process
  - Communication bridge between subsystems

###### moon_configuration.gd
- **Project configuration and constants**
- Loads palette, project settings, initial formation
- Holds references to key system instances
- **Key properties:**
  - Fixed colour palette reference
  - Initial formation name
  - Movement parameters (speed, inertia, etc.)
  - Enabled/disabled flags for subsystems

##### scripts/moon/components/ — Component System Scripts
- **Owner: Component Architecture**
- Individual component scripts

###### moon_component.gd
- **Represents an individual geometric component**
- Supports component identity, transforms, attachment information and independent manipulation
- **Key classes/features:**
  - `component_id: StringName` — unique identifier
  - `base_transform: Transform2D` — normal/rest position
  - `current_transform: Transform2D` — actual position
  - `target_transform: Transform2D` — goal position
  - `attachment_id: StringName` — what this attaches to
  - `is_separated: bool` — separation flag
  - `separation_progress: float` — 0 to 1
  - `reassembly_progress: float` — 0 to 1
  - `pivot_point: Vector2` — rotation pivot
  - `mesh_or_sprite: Reference` — the visual asset
  - `independent_manipulate()` — public method
  - `separate()` — public method
  - `reassemble()` — public method

###### moon_hardpoint.gd (optional)
- **Defines attachment points on the body**
- Useful for specifying where components connect
- Especially useful for the artwork-to-component pipeline

##### scripts/moon/assembly/ — Body Assembly System Scripts
- **Owner: Body Assembly System**
- Responsible for constructing the body from components

###### moon_body_assembly.gd
- **Responsible for constructing the body from components**
- **Key responsibilities:**
  - Loading component definitions
  - Creating the Node2D hierarchy
  - Positioning components based on base transforms
  - Maintaining attachment relationships
  - Managing the current body formation
  - Supporting temporary changes to the formation
  - Reassembling components after independent movement
  - `assemble_body()` — main method
  - `set_formation(name)` — change formation
  - `separate_component(id)` — detach a component
  - `reassemble_component(id)` — return component

##### scripts/moon/motion/ — Procedural Motion Controller Scripts
- **Owner: Motion System**
- Responsible for calculating and applying procedural transformations continuously

###### moon_motion_controller.gd
- **Responsible for calculating and applying procedural transformations continuously**
- **Key responsibilities:**
  - Continuous transformation (NOT premade animation clips)
  - Supporting simultaneous movement sources
  - Translation, rotation, scale application
  - Inertia and interpolation
  - Separation and reassembly handling
  - `physics_process(delta)` — called every physics frame
  - `update_transforms()` — calculate all component transforms
  - `set_hovering(target)` — set global hovering motion
  - `set_rotation(target_rad)` — set body rotation
  - `set_expansion(target_progress)` — set body expansion
  - `separate_component(id)` — initiate component separation
  - `reassemble_component(id)` — initiate reassembly

###### moon_motion_math.gd (utility)
- Mathematical helpers for the motion controller
- Lerp with inertia, smooth damp, inertia calculations
- Separation/reassembly progress math
- Interpolation helpers

##### scripts/moon/expressions/ — Expression Controller Scripts
- **Owner: Expression System**
- Controls eye configurations and visual states independently of body movement

###### moon_expression_controller.gd
- **Responsible for selecting and managing expressions independently of body movement**
- **Key responsibilities:**
  - Loading expression data from JSON files
  - Activating named expressions
  - Managing transitions between expressions
  - Applying eye configurations to the actual eye components
  - `set_expression(name)` — activate an expression
  - `set_expression_target(name)` — transition toward an expression
  - `update_expression(delta)` — each frame
  - `get_current_expression()` — return active expression name
  - `is_transitioning()` — check if mid-transition

###### moon_eye_component.gd (optional)
- **Represents a single eye system**
- Iris, pupil, eyelid control
- Expression-aware

##### scripts/moon/formations/ — Formation Controller Scripts
- **Owner: Formation System**
- Manages different body configurations and component arrangements

###### moon_formation_controller.gd
- **Responsible for managing different body configurations and component arrangements**
- **Key responsibilities:**
  - Loading formation data from JSON files
  - Activating named formations
  - Managing transitions between formations
  - Applying component arrangements from formation data
  - `set_formation(name)` — activate a formation
  - `set_formation_target(name)` — transition toward formation
  - `update_formation(delta)` — each frame
  - `get_current_formation()` — return active formation name
  - `is_transitioning_formation()` — check mid-transition

#### scripts/desktop/ — Desktop Integration Scripts
- **Owner: Future Desktop Integration System**
- NOT implemented in this task
- Placeholder for future: transparent window, always-on-top, draggable positioning
- Multi-monitor support awareness
- **Placeholder README exists in the directory structure**

#### scripts/behaviour/ — Autonomous Behaviour Scripts
- **Owner: Future Behaviour System**
- NOT implemented in this task
- Placeholder for future: idle behaviour, exploration, curiosity, inspection, rest
- Autonomous movement selection
- Reactions to user interaction
- **Placeholder README exists in the directory structure**

#### scripts/integration/ — Intelligence Bridge Scripts
- **Owner: Future Intelligence Bridge System**
- NOT implemented in this task
- Placeholder for future: LLM communication, TTS integration
- Model-independent communication protocol
- **Placeholder README exists in the directory structure**

---

### 4. resources/ — Runtime Resources

**Owner: Asset Management System**

This directory contains runtime resources that the scripts load at startup or during execution.

#### resources/moon/ — M00N-Specific Resources

##### resources/moon/components/ — Component Definitions
- **Owner: Component System**
- Component definition files, usually GDScript or JSON
- Lists all components, their attachments, base transforms
- Registry of all components in the body
- **Key files:** component_registry.gd, component_definitions.json

##### resources/moon/expressions/ — Expression Definitions
- **Owner: Expression System**
- Expression configuration files (JSON format)
- Named expressions: neutral, curious, focused, happy, sad, etc.
- Expression transition speeds
- **Key files:** neutral.json, curious.json, focused.json, happy.json, sad.json, angry.json, surprised.json, tired.json

##### resources/moon/formations/ — Body Formation Definitions
- **Owner: Formation System**
- Formation configuration files (JSON format)
- Named formations: normal, expanded, contracted, etc.
- Component arrangements for each formation
- Formation transition speeds
- **Key files:** normal.json, expanded.json, contracted.json

##### resources/moon/configuration/ — Project Configuration
- **Owner: System Initialization**
- Project-wide settings loaded at startup
- Palette reference
- Initial formation name
- Initial expression name
- Movement parameters
- **Key files:** project_settings.gd, palette_reference.txt, initial_state.json

---

### 5. data/ — Persistent Data

**Owner: Data System**

This directory contains data that may be saved, loaded, or persisted between sessions.

#### data/moon/ — M00N-Specific Data

##### data/moon/expressions/ — Expressed State Data
- **Owner: Expression System**
- Saved expression state between sessions
- Last expression used
- Transition progress if mid-transition
- **Key files:** last_expression.json, transition_progress.json

##### data/moon/formations/ — Formation State Data
- **Owner: Formation System**
- Last formation used
- Reassembly progress if components separated
- **Key files:** last_formation.json, component_progress.json

##### data/moon/component_definitions/ — Component Data
- **Owner: Component System**
- Persistent component state
- Separation status of each component
- Current transforms if saved
- **Key files:** component_states.json

---

### 6. tests/ — Test Data and Setups

**Owner: Testing System**

This directory contains test configurations and data, NOT executable tests (those run in Godot editor).

#### tests/components/ — Component Test Data
- Test configurations for individual components
- Expected transform values
- Separation/reassembly test scenarios

#### tests/assembly/ — Assembly Test Data
- Body formation test scenarios
- Component attachment verification

#### tests/motion/ — Motion Test Data
- Procedural motion test scenarios
- Inertia, interpolation test values

#### tests/integration/ — Integration Test Data
- System integration verification scenarios

---

### 7. Moons Architecture/ — Project Specification

**Owner: Project Documentation**

This directory contains the authoritative project specification. It is **preserved** and not modified during development.

- `master.md` — The complete 16-section project specification
- Supporting documentation files (01-10 as created in this task)
- **Never modified** during normal development
- **Always referenced** for design decisions

---

### Directory Structure Summary

| Directory | Owner | Purpose |
|-----------|-------|---------|
| `assets/moon/` | Artwork System | M00N's geometric component visuals |
| `assets/references/` | Artwork System | Reference drawings, inspiration, palette |
| `scenes/moon/` | Body Assembly | Main M00N character scene |
| `scenes/components/` | Testing | Component-level test scenes |
| `scenes/testing/` | Testing | Prototype testing scene |
| `scripts/moon/core/` | Core Architecture | Core body system scripts |
| `scripts/moon/components/` | Component Architecture | Individual component scripts |
| `scripts/moon/assembly/` | Body Assembly | Body construction system |
| `scripts/moon/motion/` | Motion System | Procedural motion controller |
| `scripts/moon/expressions/` | Expression System | Eye and visual state control |
| `scripts/moon/formations/` | Formation System | Body formation management |
| `scripts/desktop/` | Future System | Desktop integration (not yet) |
| `scripts/behaviour/` | Future System | Autonomous behaviour (not yet) |
| `scripts/integration/` | Future System | Intelligence bridge (not yet) |
| `resources/moon/` | Asset Management | Runtime resources |
| `data/moon/` | Data System | Persistent session data |
| `tests/` | Testing | Test configurations |
| `moons architecture/` | Documentation | Project specifications (preserved) |

### Future System Boundaries
- `scripts/desktop/` — Will contain transparent window, always-on-top, draggable positioning code after body system is solid
- `scripts/behaviour/` — Will contain autonomous behaviour, idle routines, exploration after body prototype is verified
- `scripts/integration/` — Will contain LLM communication, TTS, desktop event awareness after body and behaviour are established

These directories exist as **structure only** for this task. They contain placeholder README files explaining intended responsibility, but no functional implementations. The body must be capable of operating independently before these systems are added.

### Key Design Principles Reflected in Structure
1. **Separation of concerns** — Each system has its own directory and scripts
2. **Artwork-first approach** — Assets precede and inform the code
3. **Modular by design** — Component system supports independent manipulation
4. **Procedural over premade** — Motion controller generates transforms, doesn't play clips
5. **Expression/motion orthogonality** — Expressions and formations vary independently
6. **Clear boundaries** — Future systems don't mix into immediate body implementation
7. **Godot 4.8 compatibility** — All scripts and setups compatible with Godot 4.8
8. **Expandability** — Structure supports growth without rewriting
