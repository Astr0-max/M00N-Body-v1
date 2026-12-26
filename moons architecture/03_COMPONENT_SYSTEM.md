# 03_COMPONENT_SYSTEM.md

## M00N Comes Alive — Component System

### Individual Geometric Components
Each geometric component represents an independently manipulable piece of M00N's body. The system is designed around the principle that **any component should be independently positionable, rotatable and scalable** while still participating in the overall body formation.

### Component Identity
Every component has a unique identifier that allows the system to track it independently. This ID is used for:
- Looking up component definitions
- Managing attachment relationships
- Independent manipulation
- Separation and reassembly tracking

### Visual Asset References
Each component references its visual asset. This can be:
- A Godot `Sprite2D` texture region
- A `CanvasItem` drawing reference
- A custom geometry description
- A vector shape definition

**Important:** Not every component must use the same rendering method. Some may use sprites, others custom drawing, others vector geometry. The component system is agnostic to the specific rendering technique, only requiring that each component can report its current transform.

### Local Transforms
Each component stores:
- **Local position** relative to its parent or the body centre
- **Local rotation** in radians (Godot 4.8 real number)
- **Local scale** as a Vector2 (1,1 is normal size)

These local transforms are the foundation for all manipulation. Changes to local transforms are the primary way the procedural motion system influences M00N's appearance.

### Pivot Points
Each component has a pivot point — the point around which rotation occurs. The pivot point is critical for:
- Natural-looking rotation (e.g., a shoulder should rotate around the shoulder joint, not the component's geometric centre)
- believable expansion/contraction
- Separation that feels organic rather than mechanical

The pivot point is defined in local space and is specified during component assembly. It can be:
- The component's geometric centre (default)
- A user-defined point
- An articulation point for limb-like structures

### Attachment Relationships
Components form a hierarchy through attachment relationships. Each component has:
- **Attachment ID** — references the component it attaches to, or "body" if it attaches to the main body formation
- **Parent-child relationship** — optional explicit parent reference
- **Normal local transform** — the component's position/rotation/scale when the body is in its default formation

### Independent Manipulation
This is the core capability. Each component can be manipulated independently of others. The system provides:
- **Set local transform** — directly assign a new position/rotation/scale
- **Add transform offset** — add a delta to the current transform
- **Reset to normal** — return the component to its base/normal transform
- **Is separated** — flag indicating the component is currently detached from the main formation

### Component State
Each component tracks its current state:
- **Current transform** — the actual position/rotation/scale in world space
- **Target transform** — the goal transform the component is moving toward
- **Movement velocity** — how fast the component is moving
- **Angular velocity** — how fast the component is rotating
- **Separation flag** — whether the component has detached from the main formation
- **Reassembly progress** — how far along returning to the normal formation the component is

### Separation and Reassembly
This is a key capability of the modular system.

**Separation:**
- A component (or group of components) can detach from the main formation
- The separation flag is set
- The component is free to move independently
- Its transform changes are no longer constrained to maintain the body formation
- Visual appearance changes — the silhouette is affected

**Reassembly:**
- The component receives a goal to return to its normal formation
- Reassembly progress begins tracking
- The component moves toward its base transform
- Movement can be smoothed with interpolation
- Once progress reaches 100%, the separation flag is cleared
- The component is once again part of the main body formation

### Component Hierarchy Example
```
Body (root)
├── Head
│   ├── Hair
│   │   ├── Lock Strad #1
│   │   └── Lock Strad #2
│   ├── Eye L
│   │   ├── Iris
│   │   └── Pupil
│   ├── Antenna L
│   └── Antenna R
│       └── Tip
├── Torso
│   ├── Arm L
│   │   ├── Forearm L
│   │   └── Hand L
│   │       ├── Finger L #1
│   │       ├── Finger L #2
│   │       └── Finger L #3
│   ├── Arm R
│   │   └── ... (same structure)
│   ├── Skirt Fragment #1
│   ├── Skirt Fragment #2
│   └── Tail
└── Base Formation Anchor
```

**Note:** This is an illustrative example. The actual hierarchy is informed by the user's artwork.

### Rendering Method Flexibility
The component system does **not** assume every component must use the same rendering method. Possible approaches include:
- `Sprite2D` with a texture region
- `CanvasItem` custom drawing via `draw()` methods
- `MeshInstance2D` with generated geometry
- `Line2D` for angular/fragment elements
- Particle systems for decorative elements

What matters is that each component can report its current transform (position, rotation, scale) and that the assembly system can apply transforms to whatever rendering method the component uses.

### Component Definition (Conceptual GDScript)
```gdscript
class_name MoonComponent

# Component identity
var component_id: StringName
var attachment_id: StringName = "body"

# Transform information
var base_transform: Transform2D  # Normal/rest position
var current_transform: Transform2D  # Actual position
var target_transform: Transform2D  # Goal position

# Movement properties
var movement_velocity: float = 0.0
var angular_velocity: float = 0.0
var separation_progress: float = 0.0  # 0 = attached, 1 = fully separated
var reassembly_progress: float = 0.0  # 0 = at normal, 1 = returned

# State flags
var is_separated: bool = false
var is_active: bool = true

# Pivot point for rotation (in local space)
var pivot_point: Vector2 = Vector2.ZERO