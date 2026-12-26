# 09_TECHNICAL_DECISIONS.md

## M00N Comes Alive — Technical Decisions

### Confirmed Technical Decisions

| Decision | Rationale | Status |
|----------|-----------|--------|
| **Godot 4.8 as engine** | Project specification mandates Godot 4.8; proven capable of modular 2D systems | ✅ Confirmed |
| **Project root: D:/godot/Projects/M00N Body v2/m-00n-comes-alive** | Specified in project identity; all paths resolve from here | ✅ Confirmed |
| **Modular geometric components (NOT premade animation clips)** | Core philosophical requirement; enables dynamic deformation, infinite configurations | ✅ Confirmed |
| **Procedural, continuous movement** | Core animation philosophy; movement generated through component manipulation, not clip playback | ✅ Confirmed |
| **Three reference drawings initial artwork** | Specified in artwork workflow; manageable starting point | ✅ Confirmed |
| **Fixed colour palette — no invented colours** | Aesthetic requirement; controlled consistent colours rather than AI-invented treatment | ✅ Confirmed |
| **No gradients, no shading in final assets** | Maintains the intended geometric aesthetic | ✅ Confirmed |
| **Capri from Cyberpunk 2 as primary artistic inspiration** | Specified artistic direction; influences silhouette, proportions, geometry, hair, eyes, dynamics | ✅ Confirmed |
| **M00N has her own identity through user's artwork** | Distinction: Capri sets direction, user's artwork defines M00N | ✅ Confirmed |
| **Body supports simultaneous transformations** | Multiple controls can combine (rotation + expansion + separation + etc.) | ✅ Confirmed |
| **Walking excluded from movement vocabulary** | Specified; movement is hovering, rotation, expansion/contraction, separation/reassembly, falling/tumbling, teleportation | ✅ Confirmed |
| **Teleportation is core capability** | Core capability; actual relocation mechanism independent of visual effects | ✅ Confirmed |
| **Body, behaviour and intelligence bridge as separate systems** | Clear interface boundaries; future systems don't fuse into body | ✅ Confirmed |
| **Development work formula: UNDERSTAND→INSPECT→DESIGN→BUILD→TEST→VERIFY→APPROVE→CONTINUE** | Prevents scope creep; ensures each step is validated | ✅ Confirmed |
| **Artwork workflow and development workflow co-develop** | Can't fully define one without the other; iterate between artwork prep and component architecture | ✅ Confirmed |
| **Initial focus: Phase 0 through Phase 4** | First concrete milestone is proving the modular body concept | ✅ Confirmed |
| **Testing scene uses temporary geometric shapes only** | Prototype validates architecture before integrating real artwork | ✅ Confirmed |

### Proposed Solutions (Not Yet Finalized)

| Area | Proposed Solution | Requires Approval |
|------|-------------------|-------------------|
| **Component rendering method** | Each component can use Sprite2D, CanvasItem custom drawing, or MeshInstance2D — decision based on artwork type and pivot requirements | 📋 User approval |
| **Inertia factor default value** | Recommended: 0.1 per physics step (heavier components resist change, lighter ones more responsive) — needs playtesting | 📋 User approval |
| **Interpolation speed default** | Recommended: 8.0 per second (adjustable per-component) — balance between responsiveness and smoothness | 📋 User approval |
| **Separation progress calculation** | `current = lerp(normal, separated, progress)` with continuous 0→1 progress, not binary | 📋 User approval |
| **Expression system data format** | JSON files in `res://data/moon/expressions/` — flexible, editable without code changes | 📋 User approval |
| **Formation data format** | JSON files in `res://data/moon/formations/` — same approach as expressions | 📋 User approval |
| **Motion update frequency** | Physics process (`physics_process(delta)`) — consistent with Godot 2D physics timing | 📋 User approval |
| **Initial component count** | Start with 3-5 components for prototype, scale to 10-15 for full character | 📋 User approval |
| **Camera/system for desktop positioning** | Godot Window properties + CanvasItem stretch for transparent borderless desktop window — to be implemented in Phase 7 | 📋 User approval |
| **Teleportation mechanism** | Position/rotation change independent of visual effects; visual effects (lightning, fragments) separate | 📋 User approval |
| **Behaviour → body translation** | AI sends intentions (not frame-by-frame commands); body system generates continuous movement | 📋 User approval |

### Unresolved Questions (Requiring Investigation/Testing)

| Question | Current Thinking | Next Step |
|----------|-----------------|-----------|
| **Exact component count for initial prototype** | 3-5 components minimum to validate architecture; scale to 10-15 for meaningful M00N | Test with 3 components first, evaluate need for more |
| **Pivot point determination from artwork** | Must be defined during component separation in Phase 1; method depends on artwork style | Investigate during Phase 1 digitization |
| **Inertia factor optimal value** | Only discoverable through playtesting; recommended starting point: 0.1 per physics step | Build prototype, test, adjust |
| **Interpolation speed optimal value** | Recommended 8.0/sec starting point; may need adjustment for different component types | Build prototype, test, adjust |
| **Separation/reassembly visual bounds** | How far can components separate before the silhouette becomes unrecognizable? | Test in prototype; bound by artwork recognizability |
| **Palette enforcement method** | How strictly to enforce the fixed palette in user-created or AI-assisted assets | Define in Phase 1 palette documentation |
| **Expression → eye component mapping** | How many individual eye sub-components (iris, pupil, eyelid, etc.) per eye | Determine from Drawing 1 (Eyes and Expressions) detail level |
| **Formation transition interpolation method** | Per-component lerp of position/rotation/scale — or something more complex | Test both, choose based on smoothness results |
| **Desktop window transparency method** | Godot 4.8 CanvasItem transparency + borderless window removal — to be validated in Phase 0 | Test in Phase 0 technical validation |
| **Teleportation: instant or smoothed** | Instant reposition vs. smoothed transition — design decision based on gameplay feel | Decide based on user preference for M00N's character |
| **Behaviour intention format** | What exactly does an "intention" contain? Minimal: {action, target} — or more detail? | Design during Phase 6 development, test with actual AI integration |
| **Multi-monitor teleportation bounds** | Can M00N teleport completely freely, or are there desktop bounds? | Design based on user preference; implement basic version first |

### Decisions Requiring User (Moony) Approval Before Proceeding

These are the technical decisions that need your explicit approval before the project advances past the current phase:

1. **Component rendering method choice** — How should each geometric component be rendered in Godot?
   - Option A: Sprite2D with texture regions from artwork
   - Option B: CanvasItem custom drawing via `draw()` methods
   - Option C: MeshInstance2D with generated geometry
   - Option D: Mixed — different components use different methods
   - Your choice affects: art pipeline, component scripts, transform handling

2. **Initial component count for prototype** — How many geometric components should the first prototype have?
   - Minimum: 3 (validates architecture with minimal complexity)
   - Recommended: 5-7 (gives enough variety to demonstrate separation/reassembly)
   - Your choice affects: Phase 2 implementation complexity, testing complexity

3. **Inertia factor starting value** — What inertia factor should the motion controller use initially?
   - Recommended: 0.1 per physics step (standard starting point)
   - Alternative: lower (more responsive, less "weighty") or higher (more "weighty", potentially jittery)
   - Affects: how M00N's movement feels physically

4. **Interpolation speed starting value** — What interpolation speed should the motion controller use?
   - Recommended: 8.0 per second (standard starting point)
   - Alternative: faster (more responsive, potentially overshooting) or slower (more deliberate, possibly dragging)
   - Affects: how smooth movement feels

5. **Expression starting set** — Which 4-6 expressions should the initial implementation include?
   - Recommended: neutral, curious, focused, happy, sad, angry (covers basic mood spectrum)
   - Alternative: different set based on the specific eye designs in Drawing 1
   - Affects: how expressive M00N can be from the start

6. **Palette enforcement strictness** — How strictly must the fixed palette be enforced?
   - Option A: Absolute — no assets with colours outside palette accepted under any circumstances
   - Option B: Strong — palette preferred, minor deviations addressed case-by-case
   - Option C: Flexible — palette is guide, artistic licence allowed (changes the project's aesthetic)
   - Affects: overall look and consistency of M00N

7. **Teleportation style** — Should teleportation be instant or smoothed?
   - Option A: Instant — position/rotation change happens instantly each frame the command is active
   - Option B: Smoothed over 0.2-0.5 seconds — gradual transition to new position
   - Affects: how M00N feels when teleporting (disappearing/reappearing vs. animation)

8. **Behaviour intention minimal format** — What's the minimum data an AI behaviour command should contain?
   - Option A: `{action: "move_to", target: position}` — absolute minimum
   - Option B: `{action: "move_to", target: position, speed: 150}` — with speed parameter
   - Option C: `{action: "move_to", target: position, easing: "ease_out"}` — with easing
   - Affects: how the AI communicates with M00N's body system

---

### Decision Process Going Forward

**For each technical area, the process is:**

1. **Document** the options and current thinking (as above)
2. **Present** to moony with rationale and trade-offs
3. **moony approves** one option (or proposes alternative)
4. **Decision is finalized** and documented as "confirmed"
5. **Implementation proceeds** with the confirmed decision
6. **If circumstances change**, the decision can be revisited and updated

**No technical decision is finalized without explicit approval.** This document serves as the record of proposals and pending decisions, not as finalized choices.

### How to Read This Document

- **✅ Confirmed**: Decisions already made and confirmed
- **📋 Proposed**: Solutions under consideration, awaiting approval
- **🔍 Unresolved**: Questions that need investigation or testing before decision
- **🔒 User Approval**: Decisions that require moony's explicit go-ahead before proceeding

**Do not implement any solution marked as proposed or unresolved without approval.** Wait for the go-ahead, then proceed.

### Immediate Next Technical Decision

The very next decision needed (to proceed from the current architecture foundation phase) is:

**Initial component count for the prototype** — How many geometric components should we start with in the first prototype?

**Options:**
- **3 components** — Minimum viable to validate the architecture. Simple, fast to prototype, enough to demonstrate separation/reassembly, assembly, transforms. May feel too sparse for M00N but sufficient for architecture validation.
- **5-7 components** — Good balance between validation speed and variety. Demonstrates more formation possibilities, more interesting silhouettes, still manageable for prototype. Recommended starting point.
- **10+ components** — Full initial feel but slower prototype development. May be overwhelming for first validation. Risk of over-investing in geometry before validating the core concept.

**My recommendation:** Start with **5 components** — enough to demonstrate the architecture's value without excessive complexity. Can always add more later once the core system is proven.

**Your approval needed on this before Phase 2 implementation begins.**

### Technical Decision Summary as of Creation

| Category | Status |
|----------|--------|
| Engine (Godot 4.8) | ✅ Confirmed |
| Project root | ✅ Confirmed |
| Modular components (no premade clips) | ✅ Confirmed |
| Procedural continuous movement | ✅ Confirmed |
| Three reference drawings | ✅ Confirmed |
| Fixed colour palette | ✅ Confirmed |
| No gradients/shading | ✅ Confirmed |
| Capri as primary inspiration | ✅ Confirmed |
| M00N identity through user artwork | ✅ Confirmed |
| Simultaneous transformations | ✅ Confirmed |
| Walking excluded | ✅ Confirmed |
| Teleportation core capability | ✅ Confirmed |
| Body/behaviour/bridge separate | ✅ Confirmed |
| Development work formula | ✅ Confirmed |
| Artwork/development co-develop | ✅ Confirmed |
| Initial phase focus (0-4) | ✅ Confirmed |
| Testing scene temporary shapes | ✅ Confirmed |
| **Initial component count** | **📋 Pending your approval** |
| **Inertia factor** | 📋 Pending your approval |
| **Interpolation speed** | 📋 Pending your approval |
| **Expression starting set** | 📋 Pending your approval |
| **Palette enforcement** | 📋 Pending your approval |
| **Teleportation style** | 📋 Pending your approval |
| **Behaviour intention format** | 📋 Pending your approval |

*Continue down the roadmap — each pending decision will be presented as we reach that point in development.*
