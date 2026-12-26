# 02_SYSTEM_ARCHITECTURE.md

## M00N Comes Alive — System Architecture

### Overall Architecture
The project architecture supports a character whose visual components can be controlled independently. The system is **not** turned into one enormous script. Instead, responsibilities are clearly separated across multiple focused scripts and systems.

### The Relationship Between Body Components
Each body element has a reusable definition. A conceptual component contains:
- Component ID
- Attachment ID
- Base transform (normal/rest position)
- Target transform (current goal position)
- Current transform (actual position)
- Movement velocity
- Angular velocity
- Optional component-specific properties

### Body Assembly
The assembly system manages how individual pieces form the character. Responsibilities:
- Loading components
- Creating the character hierarchy
- Positioning components
- Maintaining attachment relationships
- Managing the overall body formation
- Supporting temporary changes to the formation
- Reassembling components after independent movement

A component should know its normal relationship to the body, but the system must allow that relationship to be temporarily overridden.

### Procedural Motion
This is the heart of the character system. It calculates component transformations continuously rather than simply playing a fixed animation.

**Conceptual update loop:**
```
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
```

The controller should support several simultaneous sources of motion:
- Global hovering movement
- Slow overall rotation
- Independent hair movement
- Small eye-related transformations
- Occasional expansion of the body silhouette

These should be layered and coordinated rather than mutually exclusive animation modes.

### Expressions and Formation System
Expressions and body formations are related, but they must not be confused with the movement system.

**Expression system:** Controls which eye configurations and visual states are active.

**Formation system:** Controls how the body is arranged.

**Motion system:** Controls how those arrangements transform over time.

This separation allows M00N to change expression while rotating, or change hair formation while hovering, without requiring an entirely new animation.

### Skeletal Rigging vs Geometric Manipulation
A hybrid architecture is worth investigating.

- **Skeletal rigging** can be useful for articulated structures such as fingers or connected limb segments.
- **Independent geometric manipulation** is better suited to freely moving fragments, unusual body deformations and changes in the overall silhouette.

The two should coexist where useful. However, skeletal rigging must not become the foundation of a rigid conventional character that limits the dynamic geometric behaviour. The artwork and initial prototype should determine the appropriate balance.

### Asset Management
The project should have a clear way to:
- Load artwork
- Identify components
- Manage formations
- Maintain palette consistency
- Reuse assets
- Replace or update artwork without rebuilding the entire system

The exact file and resource structure should be proposed after inspecting the project.

### The Three Major Systems (Long-term)

#### System 1 — M00N BODY
The physical character:
- Geometry
- Components
- Formations
- Expressions
- Rendering
- Procedural movement
- Asset management

This is the immediate priority.

#### System 2 — M00N BEHAVIOUR
The autonomous behaviour layer. It decides what M00N does, when she moves, how she explores and how she reacts.

Desired capabilities:
- Idle behaviour
- Exploration
- Curiosity
- Inspection
- Rest
- Autonomous movement selection
- Reactions to user interaction
- Reactions to supported desktop events

Routine movement should be generated locally. The AI should not need to decide every tiny movement or calculate every frame. Instead, the behaviour system selects a high-level intention, and the body translates that intention into continuous movement.

**Example:**
- **Behaviour:** M00N wants to inspect something.
- **Body:** Changes expression, rotates towards the target, adjusts her formation, moves to the appropriate location.

#### System 3 — M00N INTELLIGENCE BRIDGE
The communication layer connecting M00N's body and behaviour to her AI intelligence. It should be model-independent. Changing the underlying AI model must not require rebuilding her body.

A conceptual command could look like:
```json
{
  "emotion": "curious",
  "action": "inspect",
  "expression": "focused",
  "speech_state": "silent"
}
```

The body and behaviour systems interpret these high-level instructions. The bridge should eventually support speech-state synchronization and TTS integration.

The exact communication protocol remains an implementation decision.

### Important: These are Separate Responsibilities
They should communicate through defined interfaces rather than being fused into one tightly coupled system.

### System Boundaries
For this task, the immediate focus is **M00N BODY**. The autonomous behaviour system, LLM communication, TTS or desktop integration are NOT implemented yet. The body must be capable of operating independently. The future systems should communicate with the body through well-defined interfaces.

### Directory Structure Reflection
The project directory structure reflects the separation between:
- Artwork and visual assets
- Individual body components
- Body assembly
- Procedural movement
- Expressions
- Body formations
- Testing
- Future desktop, behaviour and intelligence integration

Empty future-system directories contain a short README explaining their intended responsibility. The future systems must not be mixed into the immediate body implementation.