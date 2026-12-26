# 04_PROCEDURAL_MOTION.md

## M00N Comes Alive — Procedural Motion Architecture

### Core Requirement: Continuous Transformation
**The body should support multiple transformations at once.** These are not necessarily separate animations — they are controls that can be combined.

### Translation
- **Overall body position** — the entire character can move across the desktop
- **Individual component positions** — each geometric piece can shift independently

### Rotation
- **Overall body rotation** — the entire character can rotate as a coherent formation
- **Independent component rotation** — each component can rotate on its own pivot

### Scale
- **Expansion** — body components move outward, changing the silhouette and spacing
- **Contraction** — body components move inward
- **Geometric deformation** — non-uniform scaling that changes the shape

### Inertia
The motion system should support inertia — the tendency of components to resist changes in motion. This gives M00N's movement a sense of weight and physicality. Components have:
- Mass-like resistance to sudden changes
- Gradual acceleration toward target transforms
- Gradual deceleration when reaching goals
- A sense of "weight" in the movement

### Interpolation
Smooth transitions between changing states are essential. The system uses interpolation to move components from their current transform toward a target transform over time, rather than snapping instantly.

Interpolation methods may include:
- **Linear interpolation** (lerp) — simple direct transition
- **Easing functions** — ease-in, ease-out for natural movement
- **Spline interpolation** — for more complex motion paths
- **Smooth damp** — velocity-based smoothing

### Simultaneous Transformations
Multiple transformations can happen at once. For example, a single movement could involve:
1. The overall body rotating
2. The hair expanding into a different silhouette
3. Individual fragments drifting outward
4. The eyes changing expression
5. The components gradually returning to their original formation

All of these should be controllable as one coordinated behaviour. The key is that the system supports **layered transformations** — global + individual + group, all happening at the same time.

### Component-Level Movement
Each component can have its own movement script that calculates:
- Where it should be right now based on the current transformation state
- How its independent motion contributes to the overall formation
- Whether it should be in attachment mode or separation mode
- How it should interpolate toward its goal

### Group Movement
Components can move together as a group while still maintaining their individual identities. For example:
- The hair formation can as a group expand or contract
- The eye area can move independently of the rest of the head
- The torso fragments can shift together while staying connected

Group movement is achieved by applying a common transformation offset to a set of components, while each component still has its own independent adjustments on top.

### Separation and Reassembly (Procedural)
The procedural motion system handles separation and reassembly through continuous transformation, not binary states.

**Separation process:**
1. A transformation goal is set that moves components away from their normal positions
2. The separation progress increases from 0 to 1 over time
3. During this period, each component's actual position is: `current = lerp(normal, separated, progress)`
4. The silhouette changes continuously as progress increases
5. Once progress reaches 1, components are fully separated and free to move independently

**Reassembly process:**
1. A transformation goal is set that moves components back toward their normal positions
2. The reassembly progress increases from 0 to 1
3. During reassembly: `current = lerp(separated, normal, progress)`
4. The silhouette continuously reverts to the normal formation
5. Once progress reaches 1, the component is fully reattached

### Why Premade Animation Clips Are NOT the Foundation
This is fundamental to the project's philosophy.

**We are NOT planning to draw M00N in a series of poses and play those drawings in sequence.**

**We are NOT planning to create a library of premade clips for hovering, spinning, falling or expanding.**

**Why?**
- Premade clips restrict the character to a fixed set of configurations
- It's impossible to produce configurations that were never individually drawn or saved beforehand
- The body is NOT restricted to a fixed list of predefined poses
- Configurations must be producible that were never individually drawn beforehand
- The system must support dynamic geometric deformation, not just playing back recorded motion
- Movement should emerge from the interaction of components, not be triggered from a clip library

### The Motion Controller Architecture
The procedural motion controller is the heart of the character system. It works as follows:

**Each frame (or physics step):**
```
1. Read current body state
   - Current transforms of all components
   - Current separation/reassembly progress
   - Current movement velocities

2. Determine desired movement
   - From the motion controller's active transformation sources
   - Global hovering intention
   - Rotation intention
   - Expansion/contraction intention
   - Component-level adjustments
   - Expression-related transformations

3. Calculate overall body transformation
   - Overall position delta
   - Overall rotation delta
   - Overall scale delta

4. Calculate individual component transformations
   - For each component:
     a. Determine its group movement contribution
     b. Determine its independent adjustment
     c. Apply separation/reassembly progress
     d. Calculate target transform
     e. Calculate interpolation toward target
     f. Update velocity based on inertia

5. Apply smoothing, inertia and constraints
   - Smooth the transforms using interpolation
   - Apply inertia to velocities
   - Enforce any constraints (e.g., minimum distance between components)
   - Clamp values as needed

6. Update component positions and rotations
   - Apply the final transforms to each component
   - The rendering system sees the updated transforms

7. Render the resulting formation
   - All components are now in their new positions
   - The body's silhouette reflects the current transformations
   - Repeat from step 1
```

### Simultaneous Movement Sources
The motion controller supports multiple sources that are layered:

**Source 1: Global Hovering**
- Slow, sustained floating movement
- Subtle body adjustments
- Continuous, low-amplitude motion

**Source 2: Overall Rotation**
- Slow, continuous body rotation
- Can be clockwise or counterclockwise
- May have inertia and easing

**Source 3: Independent Hair Movement**
- Hair components have their own motion
- Can be wind-like, drifting, subtle
- Independent of body movement

**Source 4: Eye Expressions**
- Small transformations around the eye area
- Blink, focus, mood changes
- Typically subtle

**Source 5: Body Expansion/Contraction**
- The body silhouette expands or contracts
- Can be rhythmic or responsive
- Affects spacing between all components

**Source 6: Component Separation/Reassembly**
- Some components drift away, others return
- Can be partial or full separation
- Coordinated or random-looking

All these sources are active at the same time, and their effects are combined (added/multiplied) to produce the final component transforms.

### Technical Implementation Notes
- All transformations work in **local space** relative to the body's root
- The body has an **overall transform** (position, rotation, scale) that affects all components
- Each component has its **local transform** relative to the body
- Inertia is tracked per-component (velocity that gradually changes)
- Interpolation uses Godot 4.8's `Vector2.lerp()`, `float.lerp()`, and `InterpolationHelper` functions
- Separation/reassembly progress is a float in [0, 1] range
- Delta time is accounted for in all movement calculations

### Decoupling from Premade Clips
The motion controller **never** queries: "What clip should play right now?"

Instead, it always queries: "What transforms should each component have right now based on the current motion state?"

This fundamental difference — asking "what transforms?" vs "what clip?" — is what enables:
- Infinite configuration possibilities
- Dynamic geometric deformation
- Smooth combination of multiple movement types
- Configurations never before individually drawn
- The body feeling "alive" rather than "played"

### Movement Math (Conceptual)
For each component each frame:

```
# 1. Start with normal (rest) transform
transform = component.base_transform

# 2. Add overall body movement
transform = transform * body_rotation
transform.position += body_translation

# 3. Add component-specific movement
transform = transform * component_rotation
transform.position += component_translation

# 4. Apply separation/reassembly
transform = lerp(transform, component.separated_transform, separation_progress)
transform = lerp(transform, component.normal_transform, reassembly_progress)

# 5. Apply inertia / velocity
component.velocity = lerp(component.velocity, target_velocity, dt * inertia_factor)
transform.position += component.velocity * dt

# 6. Interpolate toward target
transform = lerp(transform, component.target_transform, dt * interpolation_speed)

# 7. Update the component's actual transform
component.current_transform = transform
```

This math is executed every physics process step, producing continuous, smooth movement that's always changing based on the current state.

### Key Principle: The Body is Always Changing
There is no "idle pose" that the character stays at forever. Even when no specific movement is intended, there are always subtle adjustments, breathing-like oscillations, or slow drifts that keep the body feeling alive. The procedural system generates this automatically.

### What This System Does NOT Do
- Does not play animation clips
- Does not have a finite list of poses
- Does not transition between predefined states
- Does not use inverse kinematics for a rigid skeleton
- Does not rely on recorded motion data

### What This System DOES Do
- Continuously calculates transforms every frame
- Supports unlimited configuration possibilities
- Enables dynamic geometric deformation
- Allows configurations never before individually drawn
- Generates movement that feels alive and expressive
- Supports layered, simultaneous transformations
- Provides smooth interpolation between states
- Enables separation and reassembly of components
- Works with any artwork that uses modular components