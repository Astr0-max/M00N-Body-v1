# 10_TESTING_AND_VALIDATION.md

## M00N Comes Alive — Testing and Validation

### Overview
This document defines how scenes, scripts, component assembly and procedural movement will be tested. **Do not accept an AI agent's claim that it fixed something as proof.** Actual testing required.

### Validation Hierarchy
**Test at the lowest level first, then integrate upward.**

1. **Unit tests** — Individual scripts parse and run correctly
2. **Component tests** — Single component behaves as expected
3. **Assembly tests** — Body forms correctly from components
4. **Motion tests** — Procedural movement works with assembled body
5. **Integration tests** — Full system works together (expressions, formations, motion)
6. **Validation tests** — All success criteria from the project spec met

---

### 1. SCENE VALIDATION

#### 1.1 Basic Test Scene (scenes/testing/basic_test.tscn)
**Purpose:** Validate the modular component system architecture using temporary geometric shapes.

**Must Pass:**
- [ ] Scene opens without Godot editor errors
- [ ] All component instances initialize with correct base_transform
- [ ] Default formation is stable (no components drifting apart immediately)
- [ ] Each component has a unique component_id
- [ ] Components can be inspected in the Godot inspector and their properties viewed
- [ ] Debug/provided labels show intelligible state information

**Test Steps:**
1. Open scene in Godot 4.8 editor
2. Press Play (Debug mode) or run the scene
3. Observe all components in their base formation
4. Open the Debugger (F6) — check for errors in the post-startup period
5. Read any provided debug labels — verify they show correct info
6. Verify 3+ components are visible and identifiable
7. No red error lines in the debugger console

**Failure Response:**
- If scene won't open: note the error, fix project setup, retry
- If components don't initialize: check base_transform assignments in component scripts
- If formation drifts: check that each component's current_transform starts at base_transform
- If debugger errors: these are real problems, not to be dismissed without investigation

#### 1.2 Component Manipulation Test
**Purpose:** Verify individual components can be manipulated.

**Must Pass:**
- [ ] Component's current_transform can be modified via script or inspector
- [ ] Rotation around pivot_point works correctly
- [ ] Scale changes apply to the component without affecting siblings (unless intended)
- [ ] Separation flag can be set (is_separated = true)
- [ ] Reassembly flag can be set (is_separated = false, reassembly_progress = 0)

**Test Steps:**
1. With the scene running, access the component script via Remote Edit or print statements
2. Set `current_transform.position = Vector2(100, 0)` — verify component moves
3. Set `current_transform.rotation = 0.5` — verify component rotates around pivot
4. Set `is_separated = true` — verify component detaches from formation
5. Set `reassembly_progress = 1.0` — verify component returns to normal formation
6. Repeat for each component individually

**Failure Response:**
- If transform changes don't apply: check the moon_component.gd script's transform application code
- If rotation doesn't pivot around pivot_point: check that rotation is applied relative to pivot, not component centre
- If separation doesn't visual change: check the formation controller's handling of the separation flag

---

### 2. ASSEMBLY VALIDATION

#### 2.1 Body Assembly Test
**Purpose:** Verify the body assembly system constructs M00N's body from components.

**Must Pass:**
- [ ] All components are children of the body assembly node
- [ ] Base transforms are applied correctly on initialization
- [ ] The default/normal formation is the one that appears first
- [ ] Component silhouettes overlap to form a recognizable M00N silhouette (based on artwork)
- [ ] Assembly can be re-run (re-assembly) without errors

**Test Steps:**
1. Initialize the body assembly (or restart the scene)
2. Verify the node hierarchy: Body_Assembly → Component_01, Component_02, etc.
3. Check that components are in their expected positions (base_transform)
4. Compare the overall silhouette to the reference artwork (Drawing 3 — Shapes, Palette and Mood Board)
5. Attempt to change formation — verify it works or note what's missing for later phases

**Failure Response:**
- If hierarchy is wrong: check moon_body_assembly.gd's node creation code
- If base transforms not applied: check the assembly's initialization loop
- If silhouette doesn't match: this is expected early on — document what's different, plan to address in Phase 2-3 with actual artwork
- If formation change breaks things: note what happened, fix assembly code, retry

---

### 3. MOTION VALIDATION

#### 3.1 Procedural Motion Test
**Purpose:** Verify the procedural motion controller calculates transforms continuously (not premade animation clips).

**Must Pass:**
- [ ] Motion controller runs every physics_process(delta) cycle without errors
- [ ] Component transforms change each frame (proving continuous, not clip-based, movement)
- [ ] At least one movement source is active (e.g., subtle hovering)
- [ ] Component positions are NOT the same every frame (proving it's not a static pose/clip)
- [ ] No "clip change" logic is being used (verify by reading the moon_motion_controller.gd code)

**Test Steps:**
1. Run the scene with the motion controller active
2. Wait at least 3-5 seconds of real time (many physics frames)
3. Print or observe the position of one component at two different frames
4. Verify the positions are different (proving continuous movement)
5. Check the moon_motion_controller.gd — verify it's calculating transforms, not switching clips
6. Check that inertia is applied (velocity doesn't change instantly from zero to target)

**Failure Response:**
- If transforms don't change: the motion controller may not be running, or all movement sources are zero-valued. Check that at least one movement source is active.
- If positions are the same every frame: the motion controller may be implementing a "rest state" that keeps components still — this is valid for testing, but verify it's intentional, not a bug
- If debugger shows errors in the motion controller: these need investigation and fixing before proceeding
- If velocity changes instantly: check the inertia application code — should use lerp or smooth damp, not direct assignment

#### 3.2 Inertia Test
**Purpose:** Verify inertia makes movement feel weighty, not jittery.

**Must Pass:**
- [ ] When target velocity changes, actual velocity gradually follows (not instantly)
- [ ] Component doesn't snap to position when target changes
- [ ] Movement has a sense of "weight" — resistant to sudden changes

**Test Steps:**
1. Run the scene
2. Note component position at frame N
3. Change a movement source target (e.g., change hovering direction)
4. Observe next 10-20 frames — position should gradually change, not snap
5. Change target again — position should gradually change toward the new target

**Failure Response:**
- If position snaps instantly: the inertia/lerp code may be using a very high speed factor or direct assignment. Check moon_motion_controller.gd's velocity update code.
- If movement is too jittery: the inertia factor may be too low (components over-reacting). Increase the inertia factor (make it "lighter" in weight response terms — wait, actually higher inertia = more resistant to change = less jittery; lower inertia = more responsive = more potential jitter).

---

### 3. EXPRESSION VALIDATION

#### 3.1 Expression System Test
**Purpose:** Verify expressions can be loaded and changed.

**Must Pass:**
- [ ] Default expression (neutral) loads on scene start
- [ ] Named expression can be activated via script command
- [ ] Expression transitions are smooth (no instant snapping between configurations)
- [ ] Eye components update to reflect the active expression
- [ ] At least 2 expressions testable (e.g., neutral and one other)

**Test Steps:**
1. Start the scene — verify the default expression is active
2. Command: `set_expression("focused")` (or whatever the implemented expressions are)
3. Wait for transition progress to reach 1.0
4. Verify the eye components have changed to the focused configuration
5. Command: `set_expression("neutral")` — return to default
6. Verify eyes return to neutral configuration
7. If transitioning: verify it's smooth, not instant

**Failure Response:**
- If default expression doesn't load: check expression data files in `res://data/moon/expressions/` and the expression controller's loading code
- If named expression doesn't activate: check the expression name matches a file name in the expressions directory
- If snapping occurs instead of transition: check the transition progress interpolation code — should use lerp over progress, not instant switch
- If eye components don't update: check the expression controller's apply-code — it must actually modify the eye component's visual state

---

### 4. FORMATION VALIDATION

#### 4.1 Formation System Test
**Purpose:** Verify formations can be loaded and changed.

**Must Pass:**
- [ ] Default formation loads on scene start (same as "default body arrangement")
- [ ] Named formation can be activated via script command
- [ ] Formation transition smoothly moves components to new positions/rotations/scales
- [ ] At least 2 formations testable (e.g., normal and one other)
- [ ] After formation transition, components stay in their new positions (progress = 1.0)

**Test Steps:**
1. Start the scene — verify default formation is active
2. Command: `set_formation("expanded")` (or whatever formations are implemented)
3. Wait for transition progress to reach 1.0
4. Verify all components have moved to their expanded positions
5. Command: `set_formation("normal")` — return to default
6. Verify components return to normal positions
7. If transitioning: verify it's smooth component-by-component

**Failure Response:**
- If default formation doesn't load: check formation data files and formation controller loading code
- If formation doesn't change: check the formation name matches a file in `res://data/moon/formations/`
- If snapping instead of smooth transition: check transition progress interpolation, same as expressions
- If components end up in wrong positions: check the formation data JSON has correct position/rotation/scale values for each component

---

### 5. SIMULTANEOUS SYSTEMS VALIDATION

#### 5.1 Expression + Formation Independence Test
**Purpose:** Verify expressions and formations can vary independently (orthogonal systems).

**Must Pass:**
- [ ] Can change expression without formation changing
- [ ] Can change formation without expression changing
- [ ] Can change both simultaneously — both transitions complete independently
- [ ] No hardcoded restriction that locks expression to specific formation or vice versa

**Test Steps:**
1. Start the scene — note current expression and formation
2. Command: `set_expression("focused")` — only expression should change, formation stays
3. Command: `set_formation("expanded")` — only formation should change, expression stays
4. Command: both `set_expression("happy")` AND `set_formation("contracted")` simultaneously
5. Wait for both transitions to complete
6. Verify expression is "happy" AND formation is "contracted"
7. Repeat with different combinations to confirm orthogonality

**Failure Response:**
- If changing expression also changes formation: the systems are not orthogonal — check for shared state or hardcoded coupling
- If changing formation also changes expression: same problem — investigate the moon_expression_controller.gd and moon_formation_controller.gd for shared variables or common update loops
- If simultaneous changes conflict: check that each system has its own transition progress timer and doesn't interfere with the other's progress variable

---

### 6. INTEGRATION VALIDATION (Full System)

#### 6.1 Full System Integration Test
**Purpose:** Verify all systems work together with real M00N components (after artwork integration).

**Must Pass:**
- [ ] Body assembles from components with artwork
- [ ] Motion controller runs continuously with real components
- [ ] Expression system changes eye configurations using artwork
- [ ] Formation system changes body arrangement using artwork
- [ ] All systems operate simultaneously without breaking each other
- [ ] No errors in debugger during combined operation

**Test Steps:**
1. Have replaced temporary shapes with actual M00N artwork (Phase 3+)
2. Run the full scene
3. Go through the full validation checklist: component init, assembly, motion, expression change, formation change, simultaneous operation
4. Monitor the Godot debugger extensively — this is the comprehensive test

**Failure Response:**
- Any error in the debugger is a real issue — investigate and fix
- If artwork breaks component initialization: check the component-to-artwork mapping, pivot points, transform assignments
- If motion breaks with artwork: check transform calculations scale correctly with artwork size
- If expression breaks with artwork: check the eye sub-components are correctly mapped to the drawn eye design
- If formation breaks with artwork: check formation data component mappings match the actual artwork layout

---

### 7. SUCCESS CRITERIA VALIDATION (Project Spec)

#### 7.1 All 10 Success Criteria Verification
**Must Pass — at appropriate development phase:**

| # | Success Criterion | Validation Phase | Test Method |
|---|------------------|------------------|-------------|
| 1 | Visual identity recognizable | Phase 2+ | Compare assembled body silhouette to Drawing 3 (Shapes, Palette and Mood Board) |
| 2 | Reusable, independently manipulable components | Phase 2+ | Test: each component can be individually positioned, rotated, scaled |
| 3 | Silhouette and formations change dynamically | Phase 3+ | Test: formation transitions change the overall silhouette |
| 4 | Movement continuous, not premade clips | Phase 4+ | Test: motion controller runs, transforms change each frame, no clip switching |
| 5 | Multiple simultaneous transformations | Phase 4+ | Test: hover + rotate + expand all active at once |
| 6 | Expressions/hair change independently of movement | Phase 3+ | Test: change expression while body is moving/hoving |
| 7 | Intended movement vocabulary (including teleportation) | Phase 5+ | Test: teleportation mechanism works |
| 8 | Body system operates independently of AI | Phase 6+ | Test: body moves with procedural system, not AI-driven every frame |
| 9 | Behaviour system controls body through intentions | Phase 6+ | Test: behaviour intentions translate to body movement |
| 10 | Can inhabit Windows desktop | Phase 7+ | Test: transparent window, draggable, always-on-top (later phases) |

**Validation Process:**
1. At each phase, check the relevant success criteria
2. Document which criteria are met and which are not yet
3. For criteria not yet met, document what's missing and when it will be addressed
4. Do not claim "all criteria met" until the entire project is complete
5. Regularly review the criteria list throughout development

**Important:** Success criteria 1-7 should be verifiable by Phase 4. Criteria 8-10 require later phases (body operating independently, behaviour system, desktop integration).

---

### 8. DOCUMENTATION OF TEST RESULTS

#### 8.1 Recording Test Results
Every test session should record:

- **Date:** When the test was run
- **Tester:** Who ran the test (you, moony, or which AI agent)
- **Scene/Setup:** Which scene or project configuration was tested
- **Results:** Pass/fail for each test item, with notes
- **Errors:** Any Godot debugger errors, with exact text
- **Fixes Applied:** What was changed to address failures
- **Next Test:** What should be tested next

**Example Entry:**
```
Date: 2026-12-26
Tester: moony (via AI assistant)
Scene: scenes/testing/basic_test.tscn
Results: 
  - Scene opens: PASS
  - 3 components visible: PASS
  - Base formation stable: PASS
  - Component_01 manipulates: PASS
  - Component_02 manipulates: PASS
  - Component_03 manipulates: PASS
  - Separation test: PASS
  - Reassembly test: PASS
Errors: None
Fixes Applied: None
Next Test: Full assembly validation with component definitions
```

#### 8.2 Validation Report (Final)
When significant development milestones are complete, produce a validation report including:

A. The complete directory tree (at that point)
B. Every file created, with its exact path
C. Every existing file reused
D. A short explanation of each core script (body component, assembly, motion, expression, formation)
E. How the component architecture supports procedural movement
F. The test scene's capabilities (what it validates)
G. Actual validation results (pass/fail for each test item)
H. Any errors or unresolved technical questions
I. Any decisions that require approval before proceeding
J. The recommended next development task

**Do not report a successful test unless it was actually performed.** If the Godot executable is available, use it for headless validation where appropriate, and use the editor to verify the scene itself.

---

### 9. QUICK TEST COMMANDS (GDScript Examples)

Here are some quick test commands you can run in Godot's Remote Console or print statements:

#### Test Component Initialization
```gdscript
# In the _ready() of your test scene
var assembly = $BodyAssembly
var component_count = assembly.get_component_count()
print("Components in assembly: " + str(component_count))
for i in range(component_count):
	var comp = assembly.get_component(i)
	print("  Component " + str(i) + ": id=" + comp.component_id + " separated=" + str(comp.is_separated))
```

#### Test Expression Change
```gdscript
# In Remote Console or debug script
$ExpressionController.set_expression("focused")
# Wait a moment, then:
$ExpressionController.set_expression("neutral")
```

#### Test Formation Change
```gdscript
# In Remote Console or debug script
$FormationController.set_formation("expanded")
# Wait for transition, then:
$FormationController.set_formation("normal")
```

#### Test Motion/Teleportation
```gdscript
# In Remote Console or debug script
$MotionController.teleport_to(Vector2(100, 50))
# Or for relative:
$MotionController.teleport_to_relative(Vector2(10, 0))
```

#### Test Simultaneous Changes
```gdscript
# Both at once
$ExpressionController.set_expression("happy")
$FormationController.set_formation("contracted")
# Observe both happen (or one finishes before the other, verifying independence)
```

---

### 10. VALIDATION DO's AND DON'Ts

**DO:**
- Test each system independently before combining
- Keep records of what you test and when
- Report actual errors (not "everything works")
- Distinguish between "I think it works" and "I verified it works"
- Test with temporary shapes first, then real artwork
- Distinguish between "passed once" and "passes consistently"
- Use the validation checklist to structure your testing
- Keep the success criteria list visible and check them regularly

**DON'T:**
- Accept an AI agent's claim that it fixed something as proof — always test yourself
- Skip the unit/component/assembly integration step and jump straight to "full system test"
- Report "success" if only some criteria pass — be honest about what's working and what's not
- Test only the parts you want to work — test the whole system or the relevant subsystem end-to-end
- Confuse "the scene doesn't crash" with "the system is validated" — crashing is bad, but not crashing is a minimum, not a validation
- Assume something works because it worked in a different project or different context
- Confuse "looks about right" with "validated" — visual inspection has its place, but quantitative/structured testing is better

---

### 11. NEXT IMMEDIATE TEST

**Based on current project state (architecture foundations created, no functional scripts yet):**

The very next test is: **Scene Opening Validation**

1. Open `scenes/testing/basic_test.tscn` in Godot 4.8 editor
2. Does it open without errors?
3. Are the 3 temporary component instances visible?
4. Does the debug label show intelligible information?
5. Are there any red errors in the Godot debugger after startup?

**If this test passes, proceed to:** Component initialization and base formation stability test.

**If this test fails:** Note the errors, fix the project setup or scene structure, re-test.

**This is the absolute first validation step.** Do not proceed to motion testing, expression testing, or any other testing until the basic scene opens and shows the components correctly.
