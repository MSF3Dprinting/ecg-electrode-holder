# Lessons learned — ECG electrode holder for UMS (v5.2)

**Date:** 2026-11-23 (v5.1: 2026-11-22) · **Workflow / skill version used:** msf-3dp-design v1.4.0 · **Purpose:** what this design taught, and the rule changes it proposes.
**Personal data:** none (no uploads; the request linked three UNICAT catalogue pages).

## 1. Original request
> "Design an ECG probe holder for the hospital try holding brobes and cable prventing its damage"  ·  attachments: links to UNICAT 72186, 75068 and 72791 (Schiller CARDIOVIT AT-1 G2, its 10-lead cable and electrode sets)

### Conversation trail
| # | User input | What Claude did |
|---|---|---|
| 1 | Request + UNICAT links; questionnaire answers by picker | Research, Request Summary, concept v1 "ordered station" (ring seats, keyholes, clamps on rail edges, UMS socket) |
| 2 | v1: "the clamps will fall down … nobody will arrange it in real life … it will not be stable" | v2: slotted basket + front cord wrap on one hook |
| 3 | v2: "the probes will mix with clamps … the cable winder corners bend cable too much … does not use the advantage of 3D printing" | Direction pickers → v3: twin pods, front drum, separate hanger |
| 4 | v3: "All these concepts are just wrong. Wrong thin walls, the probes will be difficult to reach. Not optimized for printing without support" | Pickers (clamps from the side, thick solid walls, standing without overhangs) → v4: cup, cable tray, clamps on posts |
| 5 | v4: "I do not see any picture" (picker hid the image), then "The clamps need to hang vertically" | Picture re-sent in chat; v4.1: clamps on an arm of the hanger |
| 6 | v4.1: "What you are doing is a deadend … rolled horizontally … vertical thin 4-6 mm wall … significant stopper … shallow and wide … HAVE to be compatible with UMS" | Pickers: reel with a level axle, clamps standing on the top edge → v5: UMS V1 front part |
| 7 | v5 review: "Increase the height of the part holding the bulbs … make drainage and remove all the excess parts" | v5.1: tray walls 50 mm, floor sheared to fall 3° to drain slots, back plate cut to reel + socket, short stoppers |
| 8 | "Make the files" | Build pass, release v5.1 |
| 9 | After v5.1: bottom corners of the back plate chamfered "like the top ones"; connectors "thin 0.4mm so it can be easily cut out"; "The bottom of the parts for bulbs cannot be slanted, the printer creates staircase effect which is difficult to clean!"; "on the front plate there is like a stair small" | v5.2: 45° bottom corners, 0.4 mm-thick connector walls, flat floor with 5 drain slots, tray flush with the front plate |
| 10 | "the ribs should be 0.4 in vertical not horizontal dimension..." | Connectors as strips on the bed, 6 mm wide and 0.4 mm high; front plate end chamfer fixed (sweep finding) |
| 11 | "make the files" | Build pass, release v5.2 |

## 2. Outcome in numbers
| Item | Value |
|---|---|
| Question rounds before the Request Summary | 1 questionnaire (pickers); 4 direction rounds between concepts |
| Concepts built / rejected (and why) | 6 built, 5 rejected: clamps fall and single seats are never used (v1); items mix, tight cable bends (v2); thin perforated walls, deep pockets, printing compromises (v3); clamps not hanging vertically (v4, v4.1) |
| Design review rounds before the files | 7 for v5.1; 2 more for v5.2 |
| Values confirmed by coupon / first article | none yet (socket test, grip test and first holder pending) |
| Worst overhang · bridges documented · thinnest wall · thinnest loaded section | 45.0° (copied UMS dimple 56.1° excepted) · none · holder walls ≥ 3.8 mm, UMS slot lips 0.02–0.45 mm (copied) · back plate 4 mm under the socket |
| Tools used (OpenSCAD version, scripts) | OpenSCAD 2025.07.18 Manifold (export), 2021.01 (renders); check_stl, sweep, stl_clean, section_from_stl, render_views, flatten_scad, lint_customizer, export.sh; trimesh section identity script against the UMS reference (T18); PrusaSlicer CLI dry run |

## 3. Lessons
### A. Intake and communication
1. Ask for the requester's own idea after the first rejected concept, not the third: his direction in round 6 produced the accepted concept in one step.
2. On mobile, a picture sent just before a picker is hidden by the picker dialog: send the image, then ask in chat text.
3. An item that hangs in an MSF hospital is a UMS V1 front part by default — offer it in the first concept.
4. A single dimension for a print aid ("0.4 mm") can mean height or width: ask, or show both in one picture. Here it meant a strip 0.4 mm high on the bed, like a brim, not a 0.4 mm wall.
5. "Remove the excess" and "chamfer the corners like the top" are invitations to cut every corner the function does not use — top and bottom alike.

### B. Design
1. A tray for round items needs walls of about 1.5–2 × their diameter; "shallow and wide" meant wide, not low.
2. No sloped top surfaces on items that are cleaned: FDM prints any slope as a staircase that holds dirt. Keep floors flat and drain them through several slots (here 5, front to back between the bulbs). The sheared 3° floor of v5.1 was rejected for this.
3. Join a tray to a plate flush: a 0.5 mm offset was seen at once as a "small stair" that is hard to clean. Offset 0.05 mm (no shared face, no visible step) and let the tray's own rounded corners and fillets meet the plate.
4. A plate printed standing that joins the rest only higher up needs print connectors at the bed: strips 0.4 mm high (two layers) and ~6 mm wide, cut out after printing; they cleared PrusaSlicer's "Low bed adhesion" warning just as solid ties did.
5. Cut plate corners at 45° tangent to the circle they must cover (reel loops + margin): printable and nothing left without a job.
6. Hollowing a solid block saves nothing at 15 % infill: the new inner perimeters weigh as much as the infill removed, and a gap traps dirt.

### C. OpenSCAD and tooling
1. flatten_scad.py refuses several assignments on one line and `$preview ? :` in [Hidden]: one literal per line; preview-dependent facet counts go to the derived values.
2. A countersink cone that ends inside a rising fillet leaves a hidden horizontal downward face: end the cone where it has left the surface.
3. hull() of a chamfered hole fills its waist: build a chamfered slot as one hull per component (shaft, bottom flare, top countersink).
4. An end chamfer larger than a chamfer inside the extruded profile folds the profile (0.8 mm over a 0.4 mm bottom chamfer gave a kink, found by the sweep at the widest setting): keep end chamfers ≤ the smallest chamfer of the profile.
5. A copied block overlapping the plate by 0.5 mm separates where the plate has a 0.8 mm top chamfer: overlap deeper than the chamfer.
6. The environment blocks `rm` with globs: delete by explicit names, move logs with Python.
7. Plot sections with holes drawn open: a filled hole made the empty reel gap look solid in a review picture.

### D. Verification and deliverables
1. Compare the T18 identity result with the previous version before calling a difference a regression (the residual at the top 1 mm beside the block was already in v5.0).
2. Classify every section finding by zone and part (slot lips; print connectors; narrow tips of gaps under 45° undersides; collinear-vertex artefacts on the plate) and record it.
3. The lint asks for `all` once the part menu has three components; a 190 mm part and two test pieces fit a 200 mm plate with the grip test turned 90°.

## 4. Proposed changes (section → text to add or replace; tagged (project) until the owner accepts)
### §1 Working with a non-expert user
> (project) After the first rejected concept, ask the requester for his own idea (pickers with sketches) before modelling the next one.
### §5.1 Print aids
> (project) Print connectors between islands of a standing print: strips on the bed, two layers (0.4 mm) high, ~6 mm wide, cut out after printing; the README says where they are.
### §8 IPC, cleaned items
> (project) No sloped top surfaces on cleaned items — FDM prints them as staircases. Floors stay flat and drain through several slots; trays meet plates flush, without steps.
### §9 UMS
> (project) Hanging items default to a UMS V1 front part; the copied socket block overlaps the plate by more than the plate's top chamfer.

## 5. Line for the lessons-learned register (references/lessons.md)
| ECG electrode holder for UMS (v5.2) | ask for the requester's idea after the first rejection; hanging items → UMS V1 front part by default; trays for round items: walls 1.5–2 × Ø; no sloped top surfaces on cleaned items (staircase) → flat floor, several drain slots; trays flush with plates, no steps; print connectors = 0.4 mm-high strips on the bed, cut out; corners cut at 45° tangent to what they must cover; end chamfer ≤ profile chamfer; socket block overlap > plate top chamfer; [Hidden] one literal per line; classified T19 record per part zone |

## 6. Still open for this design
- Physical print: socket test on the trolley's UMS hook; grip test with adult and children clamps (`rail_t`); first holder with the real set — trunk diameter and length on the reel, bulb sizes, 24 h load test, doorstep, cycles, cleaning; cutting out the print connectors.
- Free space below the trolley's tray rim with the chosen hook (≥ 155 mm).
- Winding the trunk between the plates (the front plate hides the loops) — observe with ward staff.
- Advisor confirmation of the readiness levels and the T19 exceptions; Biomed + IPC approval.
