# ECG electrode holder for UMS — Schiller CARDIOVIT AT-1 G2 — technical specification datasheet

*Full technical record for the 3D printing advisor and the approvers. The short, visual README.md is what users read; this file holds the details. Designed by Claude using the MSF 3D printing design skill v1.4.0 — https://github.com/MSF3Dprinting/MSF-3DP-DESIGN-SKILL — for verification and accountability.*

## General Information
| Field | Value |
|---|---|
| Internal Ref. | N/A |
| Name | ECG electrode holder for UMS (Schiller CARDIOVIT AT-1 G2) |
| Product stage | Product in development — critical draft for review |

## FORM
### Product picture
![ECG electrode holder render set](img/ecg_electrode_holder_holder_sheet.png)
### Version / Category / Subcategory / Critical item / Dangerous goods / Short description
- Version: 5.2
- Category: Medical
- Subcategory: Biomed
- Critical item: Yes — new item in patient care (scope gate §4.2); not on the DO NOT PRINT list
- Dangerous goods: No
- Short description: a UMS V1 front part printed in PETG that keeps one ECG electrode set of the Schiller CARDIOVIT AT-1 G2 together on the ECG trolley. The trunk of the patient cable is rolled on a reel with a level axle; the 4 limb clamps clip onto a 5 mm rail and stand upright between two stoppers; the 6 suction bulbs lie in a tray with 50 mm walls and a flat floor that drains through 5 slots. It hangs on any UMS V1 back part.
### Dimensions / Use / Solution type
- Overall dimensions: 190 × 111 × 153 mm (wide × deep × high, stoppers included) at default parameters; width 160–196 mm, tray depth 55–100 mm, tray walls 30–70 mm. Holder 234 g PETG.
- Single/Multiple use: multiple use
- Permanent/Temporary solution: permanent; reprinted when worn or damaged
### Intended use and out-of-scope uses (UMS)
- Intended situations of use: storing one electrode set with its patient cable on the ECG trolley between recordings — wards, ER, ICU; handled by nurses and clinicians.
- Explicitly not intended for: patient contact or patient support; holding the ECG device; other electrode sets, cables or devices; more than one set with its cable (about 0.5 kg); hanging above a patient, a cot or a walkway; autoclaving.
### Readiness (Humanitarian Making scale — https://humanitarianmaking.org/resource/readiness-levels)
All levels are **proposed** until the 3D printing advisor confirms them.
- Field readiness: 3 — "Item meets most criteria but still room for marked improvement" — wipeable, drained, no hardware, PETG only; not yet printed or used on site.
- Maker readiness: 4 — "Some training may be needed to successfully make the items. Tools may be required but may be basic or readily available. Knowledge on replication is passed on simply" — a single PETG print without supports or brim (MSF rule: single printed part → 5 or 4), but 153 mm tall and about 9 h 20 min, with three thin print strips to cut out; the UMS hook comes from the UMS repository.
- User readiness: 3 — "Item meets most criteria but still room for marked improvement" — shaped with the requester over five review rounds; not yet used by ward staff.
- Technology readiness: 2 — "Active research and development is initiated. This includes analytical studies and laboratory studies to physically validate analytical predictions of separate elements of the technology." — modelled and checked in software; the socket and grip test pieces are the next physical step.
- Risk level: 3 — "Elevated: Item and/or process has a few risk concerns." — critical item (MSF rule: 3, 2 or 1); the holder falls with the set if the hook fails; cleaned between uses.
### Justification of using 3D printed item
Leads tangle, the cable reaches the floor, leads break at the plugs and at the split, and electrodes get lost or damaged (requester). No holder for a whole set exists in the MSF UMS V1 repository or on the MSF Printables profile. Printed on site in PETG with no hardware, it hangs on the UMS hooks already in use and is reprinted when worn.
### Approval required by
Biomed advisor and IPC advisor.

## FIT
### Compatibility
#### Primary compatibility
- Device: Schiller CARDIOVIT AT-1 G2 (UNICAT EEMDECGE4--), 10-lead patient cable; trunk Ø 7 mm assumed (`trunk_d`, 5–8 mm).
- Electrode sets: adult EEMDECGA114 — 4 limb clamps about 30 × 130 mm, 6 suction bulbs about Ø 25–30 mm; children EEMDECGA115 — clamps about 20 × 85 mm. Catalogue sizes, not measured.
- Hanging: UMS V1 back parts. The socket is copied from the UMS V1 reference front part `Pulse oximeter holder.stl` (github.com/MSF3Dprinting/Universal-Mounting-System, MIT) and checked against it (T18).
#### Compatible accessories
None — no bolts, screws or ties.
### Tolerance to misalignment
| Case | Variation | Result |
|---|---|---|
| UMS hook printed on another printer or filament | slot fit varies | socket test piece first: slides down by hand, clicks at the detent, no rattle |
| Children clamps instead of adult | narrower jaws | 5 mm rail inside the jaw range expected — grip test with both clamp sizes |
| Trunk thicker than 7 mm | fewer loops fit | `trunk_d` up to 8 mm widens the reel gap and raises the axle; the SIZE line in the export log gives the length that fits |
| Bulbs larger than Ø 30 mm | — | tray 182 × 71 mm inside, walls 50 mm: room for Ø 45 mm |
### Parameters (Customizer)
| Parameter | Default | Range | What it changes | Confirmed by test print |
|---|---|---|---|---|
| part | holder | holder · socket_test · grip_test · all · assembly | which part is shown and exported (all = the three on one plate) | — |
| core_r | 35 mm | 30–45 | radius of the reel's round ends = tightest bend of the trunk; also the height | no |
| reel_n | 3 | 2–4 | loops side by side = depth of the reel gap | no |
| trunk_d | 7 mm | 5–8 | trunk diameter: reel gap and height (measure with calipers) | no |
| tray_d | 75 mm | 55–100 | depth of the bulb tray | no |
| tray_h | 50 mm | 30–70 | height of the tray walls | no |
| rail_t | 5 mm | 4–6 | thickness of the clamp rail = the grip test number | grip test |
| width | 190 mm | 160–196 | width of the holder, reel and rail | no |
| wall | 4 mm | 3.2–6 | wall thickness of the tray | no |
| show_ghosts | on | on / off | stand-ins (hook, set, cable) in the preview; never exported | — |

Fixed values: UMS V1 socket (copied); tray floor 3 mm, flat; 5 drain slots 6 (+0.2) × 59 mm running front to back between the 6 bulb lanes, edges chamfered 0.6 mm; stoppers 12 × 17 mm, 25 mm above the rail; back plate 4 mm, bottom corners at 45°; three print connectors on the bed, 6 mm wide and 0.4 mm high.
### Manufacturing Instructions
#### 3D printing optimization
- Pre-engineered: printed standing as used; bottom edges chamfered 0.4 mm; the reel core and the stoppers have 45° undersides; the back plate's bottom corners rise at 45°; three print connectors on the bed (6 mm wide, 0.4 mm high) hold the back plate while it prints — cut them out afterwards; flat tray floor (a sloped floor prints as a staircase that is hard to clean); drain slots chamfered at both ends; inside corners of the tray rounded, the tray flush with the front plate. Print as provided — no supports, no brim, do not re-orient.
![print connectors and drain slots at bed level](img/ecg_electrode_holder_section_z0.2.png)
- Parts: holder; socket test; grip test (three rails, numbered on the foot); `ecg_electrode_holder_plate` = all three on one plate (190 × 171 mm); `stl/view_only/` = assembled view, not for printing.
#### Material and color
PETG — the only filament on the shelf; other materials not assessed. White, natural or another light colour so soiling and surface defects show.
#### Hardware and other materials
None. One UMS V1 back part, printed from the UMS repository; choose the one that fits the trolley.
#### 3D Printer
Any FDM 3D printer with at least 190 × 111 mm of bed and 153 mm of height; reference: Original Prusa MK4S, 0.4 mm nozzle.
#### Slicer settings
The printer's default profile (0.2 mm layers, 2 perimeters, 15 % infill) carries the loads; 4 perimeters for a longer life. No supports, no brim, PETG print sheet, no glue. Every STL is in print position — do not rotate. PrusaSlicer dry run, MK4S-like profile: holder 233.6 g, 9 h 18 min; socket test 12.2 g, 34 min; grip test 29.4 g, 1 h 35 min; plate 274.7 g, 11 h 23 min — no stability or adhesion warning.
#### Post processing instructions
Cut out the three print connectors on the bed under the reel gap (knife or flush cutters along the plate faces); clean stringing out of the UMS slot and the drain slots; deburr sharp edges.
#### Assembly instructions
1. Mount a UMS V1 back part on the trolley.
2. Slide the holder down onto it until the detent clicks.
3. Wind the trunk round the reel between the plates — upright loops, up to 6 (about 2.5 m).
4. Clip the 4 limb clamps onto the top edge of the front plate, between the stoppers.
5. Lay the 6 suction bulbs in the tray.
6. Hang it away from patients, cots and walkways (falling-equipment hazard); clean before first use.
#### QC procedures
- Visual inspection: no layer gaps or whitening; UMS slot and drain slots clean; no sharp edges.
- Dimensional validation: rail thickness = `rail_t` ± 0.2 mm (calipers, 3 places); tray walls 4 mm; total height 153 mm.
- Tolerance inspection: slides onto the UMS hook by hand and clicks at the detent, no rattle; clamps clip on with normal force and stay on when the trolley moves.
- Safety validation: Biomed and IPC advisors before use.
- Test before use (by the 3D printing operator with a nurse; pass = nothing falls, cracks, whitens or opens):
  1. Socket test piece on the chosen UMS hook.
  2. Grip test with an adult and a child clamp — choose `rail_t`.
  3. First holder on the trolley with the full set and cable for 24 h, then 24 h with 1.5 kg added in the tray (about 3 × the working load).
  4. Trolley pushed over a doorstep 20 times.
  5. Holder lifted off the hook and back 20 times; each clamp on and off 20 times.
  6. Trunk wound and unwound 10 times — no kinks.
  7. Cleaning wipe test with the agents below — the drain slots run clear.
  8. Edges checked by hand.
- Follow-up after installation, each visit validated by the 3D printing advisor:

| When | What to check | Result | Checked by | Validated by (3D printing advisor) |
|---|---|---|---|---|
| Installation day | fit on the hook, function, stability, no sharp edges, cleaned | | | |
| + 2 weeks | cracks, whitened areas, loosening, cleanliness, still in intended use | | | |
| + 1 month | same + wear at the socket and the rail, drain slots clear | | | |
| + 3 months | same + decision: keep / reprint / redesign | | | |
| + 6 months, + 12 months, then every 6 months (critical item) | same | | | |

## FUNCTION
### Detailed description of the component/product/workflow and its use
The holder is one PETG part printed standing as it hangs. Its back carries the UMS V1 socket, so it slides down onto any UMS V1 back part and is held by the socket's detent. Between the back plate and the front plate, an oval reel core with round ends R35 takes the trunk in upright loops, so the cable never bends tighter than 35 mm. The front plate's rounded top edge is a 5 mm rail: the limb clamps clip onto it from above and stand upright, and stoppers 25 mm high at both ends keep them from sliding off. In front, a tray with 50 mm walls holds the 6 suction bulbs; its floor is flat (a sloped floor prints as a staircase that is hard to clean) and drains through 5 slots running front to back between the bulbs; all its inside corners are rounded and it runs flush into the front plate. The reel gap is open at the bottom once the three print connectors are cut out.
### Structural review (T24)
Loaded centre of mass about 35 mm in front of the slot floor (holder 0.25 kg, trunk ~0.15 kg, clamps ~0.2 kg, bulbs ~0.15 kg). PETG interlayer tensile strength taken as 10 MPa (conservative).
| Load | Path through the part | Layer direction there | Thinnest loaded section | Hand estimate (inputs → stress) | Margin |
|---|---|---|---|---|---|
| Weight ~0.75 kg (7.4 N) on the UMS socket | hook tongue → closing ramp of the slot → socket block → back plate → reel core and ties → front plate, rail, tray | pulls the back plate below the socket across the layers, as on every UMS front part printed standing | back plate under the socket, ~150 × 4 mm | tension 7.4 N / 600 mm² ≈ 0.01 MPa; forward lever 7.4 N × 35 mm = 256 N·mm on the back plate alone, Z = 150 × 4² / 6 = 400 mm³ → 0.6 MPa (the core and the front plate share it) | > 15 |
| Clamp pulled off upward, ~12 N | rail under the jaws | across the layers | 5 mm × ~30 mm of rail | 12 N / 150 mm² ≈ 0.08 MPa | > 100 |
| Clamp pushed sideways at the rail, 10 N | front plate above the reel core (40 mm free) | bending across the layers | 5 mm × ~60 mm effective width | M = 400 N·mm, Z = 60 × 5² / 6 = 250 mm³ → 1.6 MPa | ~6 |
| Clamp sliding into a stopper, 10 N at 15 mm | stopper root at the rail top | bending across the layers | 12 × 17 mm | M = 150 N·mm, Z = 17 × 12² / 6 = 408 mm³ → 0.4 MPa | > 20 |
| Hand pressing the tray's front wall by accident, 20 N at the top | wall root, 50 mm lever | bending across the layers | 4 mm × ~100 mm | M = 1000 N·mm, Z = 100 × 4² / 6 = 267 mm³ → 3.8 MPa | ~2.6 — conservative: the wall is also held by the side walls |
| Drop from the trolley, ~0.9 m | — | — | — | not estimated — drop test with the first holder | — |
- Fastener pattern: none (no fasteners).
- Section of the load-bearing zone: ![section](img/ecg_electrode_holder_section_x0.png)
- Hold limit: one electrode set with its cable, about 0.5 kg (0.75 kg with the holder) — estimated, not tested. The load test at 2.25 kg (3 × the working load) for 24 h is part of the test before use. The UMS V1 socket is copied unchanged; no load rating is published for it.
### Additional notes
- Unverified values: `rail_t` (grip test); `trunk_d` 7 mm assumed; clamp and bulb sizes from the catalogue; free space below the trolley's tray rim (≥ 155 mm needed with the hook — check on site).
- Copied interface: the UMS V1 socket. T18 identity: its sections equal the reference within 0.05 mm, except the top 1 mm beside the block (fillet ends and the plate's top chamfer, outside the sliding zone). Its 45° slot lips read 0.02–0.45 mm in automatic sections, and its detent dimple overhangs 56° (0.14 mm²) — both part of the UMS geometry and recorded as T19 exceptions.
- Deviations from the MSF design rules: the T19 exceptions above. The hanging weight pulls the back plate across the layers, as on every UMS front part printed standing; the stresses stay below 1 MPa.
- Tapers and clearance directions: none beyond the copied socket.
- Known limits: the trunk is wound by hand round the core between the plates (open ends, top and bottom); the front plate hides the loops from the front.
### Cleaning and disinfection / sterilization procedures
- Take the set out first. Wipe the holder with Surfanios, bleach 1:10 or IPA; follow IPC guidelines. The Schiller cable itself only with 50 % IPA or a mild detergent (Schiller).
- The tray floor is flat with 5 drain slots between the bulbs; the reel gap is open at the bottom; inside corners are rounded; no stepped or sloped surfaces in the tray.
- Do not use autoclave.
### Packaging and storing instructions
Sealable zip-lock bag; room temperature; no direct sunlight or humidity.
### Related links, standards, safety considerations
- UMS V1: https://github.com/MSF3Dprinting/Universal-Mounting-System
- No text or embossed symbols on the holder (cleaned clinical item); digits only on the grip test piece.
- Warnings: not a patient-support device; do not autoclave; hold only the set listed; do not hang above a patient, a cot or a walkway (falling-equipment hazard); replace cracked or whitened parts.
### Spaulding Classification (IPC)
Non-critical — no patient contact (the electrodes touch the patient, the holder does not); to be confirmed by the IPC advisor.
### Risk assessment (UMS - critical items)
| # | Hazard / failure point | Foreseeable harm | Likelihood | Severity | Mitigation (designed-in / procedural) |
|---|---|---|---|---|---|
| R1 | Holder slides off or breaks off the UMS hook | set and holder (~0.75 kg) fall ~0.9 m: damaged electrodes or cable; bruised foot | low | moderate | copied UMS socket with detent (T18); socket test piece; load and doorstep tests; not hung above patients, cots or walkways |
| R2 | Clamps slide off the rail | clamps fall, crack, get lost | low | minor | stoppers 25 mm high at both ends; rail thickness from the grip test |
| R3 | Bulbs fall out | bulbs dent or get lost | low | minor | tray walls 50 mm |
| R4 | Trunk bent too tightly or kinked | broken leads, false readings | low | moderate | reel round ends R35 (5 × the trunk), no corners; wind and unwind test |
| R5 | Liquid stands in the holder | microbial growth, cross-contamination | low | moderate | flat floor with 5 drain slots; no sloped or stepped surfaces (FDM staircases hold dirt); reel gap open at the bottom; rounded inside corners; light colour |
| R6 | Cracks or opening layers after cleaning and use | holder fails later (R1) | medium | moderate | stresses ≤ 4 MPa; follow-up visits; replace at the first crack — reprint |
| R7 | Sharp edges or stringing | cut gloves or skin, dirt trap | low | minor | chamfered edges; post-processing and edge check |
| R8 | Print connectors left in place or cut badly | dirt trap under the reel, sharp remains | low | minor | cut out along the plate faces; edge check before use |

## VERIFICATION (from the build)
| Test | Result | Evidence |
|---|---|---|
| Render at defaults + sweep (T1-T3) | PASS — 25 cases render (defaults, every slider end, ghosts off, every part); findings: the UMS slot lips, two narrow points of the gap under the reel core, one checker artefact on the plate — all classified | docs/verification/sweep_v52.txt, sweep_v52_fail_classification.txt |
| Watertight, bodies, size, print position (T4-T6) | PASS — holder 1 body, socket test 1, grip test 3, plate 5; all on Z = 0; holder 190 × 111 × 153 mm | docs/verification/export/*.check.json |
| Overhangs / bridges (T7-T8, two passes) | worst 45.0°; second pass: only the copied UMS detent dimple, 56.1° (0.14 mm²); bridges: none | docs/verification/T19_classification_v5.2.txt |
| Sections and walls (T19) | holder walls ≥ 3.8 mm; thin sections only at the copied UMS slot lips (exception recorded); grip test PASS | docs/verification/T19_classification_v5.2.txt |
| UMS socket identity (T18) | PASS — equal to the UMS reference within 0.05 mm in the sliding zone | docs/verification/T18_ums_socket_identity_v5.2.txt |
| Customizer file: exact five-line header, identical geometry (T22) | PASS — volume 514 076.7 mm³ and 5160 triangles in both files | docs/verification/export/EXPORT_LOG.txt |
| Customizer widgets: sliders, menus, help text, part menu (T25) | PASS — working file and Customizer file, 10 parameters | docs/verification/export/EXPORT_LOG.txt |
| All-parts plate and assembled view (T26) | PASS — plate 190 × 171 mm, 5 bodies; assembled view in stl/view_only | docs/verification/export/EXPORT_LOG.txt |
| Slicer dry run | PASS — no warnings; times and filament above | docs/verification/slicer_v5.2.txt |
| Structural review (T24) | done — hand estimates above, all ≤ 4 MPa | this datasheet |
| Not verified | physical print; fit on a UMS hook; real set and cable sizes; load, doorstep, cycle, drop and cleaning tests; free space below the trolley's tray rim | — |

## ATTACHMENTS
- Files in the package: `ecg_electrode_holder.scad` (working file), `ecg_electrode_holder_customizer.scad` (one file, Customizer), `ecg_electrode_holder_context.scad`, `common.scad`, `helpers.scad`, `variants.txt`; STLs in `stl/` (holder, socket test, grip test, plate) and `stl/view_only/` (assembled view); renders in `img/`; checks and logs in `docs/verification/`; scripts in `tools/`; `brief/design_brief.md`; UMS reference files in `ref/` (MIT) — none of them containing personal data.
- Designed by Claude (Anthropic) using the MSF 3D printing design skill v1.4.0 — https://github.com/MSF3Dprinting/MSF-3DP-DESIGN-SKILL — for verification and accountability; exporter OpenSCAD 2025.07.18 (Manifold) — recorded in docs/verification/export/EXPORT_LOG.txt.

| Role | Name | Date |
|---|---|---|
| Designed by | Claude (Anthropic), msf-3dp-design skill v1.4.0, for the 3D printing advisor, MSF 3D Printing for All | 2026-11-22 |
| Product approved by | | |
| Product tested by | | |

## VERSION HISTORY
| Version | Date modified | Modified by | Changes |
|---|---|---|---|
| 1.0 | 2026-11-22 | Claude | Rejected concept "ordered station" (ring seats V1–V6, a keyhole per lead, clamps on rail edges). Requester: "the clamps will fall down, and it is not necessary to put all separately, nobody will arrange it in real life and it will not solve the problem." |
| 2.0 | 2026-11-22 | Claude | Rejected concept "basket + front cord-wrap". Requester: "the probes will mix with clamps and in the end nothing will be solved, further the cable winder corners bend cable too much so it will damage." |
| 3.0 | 2026-11-22 | Claude | Rejected concept "twin pods + front drum + separate hanger". Requester: "All these concepts are just wrong. Wrong thin walls, the probes will be difficult to reach. Not optimized for printing without support." |
| 4.0 / 4.1 | 2026-11-22 | Claude | Rejected: cup, cable tray and clamps on posts, then on an arm of the hanger. Requester: "The clamps need to hang vertically not horizontally", then "What you are doing is a deadend. the cables should be rolled horizontally not vertically, the clamps should have like vertical thin 4-6 mm wall to clamp with the significant stopper at the end and the electrodes should fit in the area, shallow and wide so it will be easy to take. Also it HAVE to be compatible with UMS system, so hooks will be printed separately." |
| 5.0 | 2026-11-22 | Claude | The requester's concept: UMS V1 front part, reel with a level axle, clamps standing on the rail between stoppers, bulb tray. Design review: "Increase the height of the part holding the bulbs so they will not fall, make drainage and remove all the excess parts and geometries which are not important for strength, functionality and printability." |
| 5.1 | 2026-11-22 | Claude | Tray walls 30 → 50 mm; floor falling 3° to 6 drain slots; tray inside corners rounded; back plate cut to the reel and the UMS socket; stoppers shortened to the rail; ridged ties; socket block joined to the plate at its top. Released with the first documentation. |
| 5.2 | 2026-11-23 | Claude | Requester after v5.1: "On the back plate make the bottom corners chamfered, similar like the top ones"; connectors to the back plate "thin 0.4mm so it can be easily cut out" — "0.4 in vertical not horizontal dimension"; "The bottom of the parts for bulbs cannot be slanted, the printer creates staircase effect which is difficult to clean!"; "on the front plate there is like a stair small". Changes: back plate bottom corners at 45°; three print connectors on the bed, 6 mm wide and 0.4 mm high, cut out after printing; flat tray floor with 5 drain slots between the bulbs; tray flush with the front plate (0.5 mm step removed); front plate end chamfers 0.4 mm (a larger one folded the bottom chamfer). Approved ("make the files"). |
