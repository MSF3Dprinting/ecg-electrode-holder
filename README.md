# ECG electrode holder for UMS — Schiller CARDIOVIT AT-1 G2

![overview](img/ecg_electrode_holder_holder_sheet.png)

**What it is:** a UMS V1 front part that keeps one ECG electrode set together — the cable trunk rolled on a reel, the 4 limb clamps standing on a rail, the 6 suction bulbs in a drained tray. **Use:** hung on the ECG trolley on any UMS V1 back part (hook), between recordings. **Not for:** patient contact or support, the ECG device itself, other sets or devices, hanging above a patient, a cot or a walkway.
**Fits:** Schiller CARDIOVIT AT-1 G2 (UNICAT EEMDECGE4--) with the adult set EEMDECGA114 or the children set EEMDECGA115: 4 limb clamps (adult 30 × 130 mm, child 20 × 85 mm), 6 suction bulbs (about Ø 25–30 mm), trunk Ø 7 mm up to 2.5 m (catalogue sizes, not measured). **Holds:** one set with its cable, about 0.5 kg (0.75 kg with the holder) — to be load-tested at 2.25 kg before use. **Critical item:** yes — draft for review; Biomed + IPC approve before use.

## Parts to print
| # | Part | File | Qty | Picture |
|---|---|---|---|---|
| T1 | UMS socket test — print first, slide it onto your UMS hook | `stl/ecg_electrode_holder_socket_test_v5.2.stl` | 1 | ![](img/ecg_electrode_holder_socket_test_iso.png) |
| T2 | Clamp grip test — rails 4, 5 and 6 mm; print first, tell us the number that holds a clamp best | `stl/ecg_electrode_holder_grip_test_v5.2.stl` | 1 | ![](img/ecg_electrode_holder_grip_test_iso.png) |
| 1 | Holder | `stl/ecg_electrode_holder_holder_v5.2.stl` | 1 | ![](img/ecg_electrode_holder_holder_iso.png) |
| 1+T | All three on one print plate (instead of 1, T1 and T2) | `stl/ecg_electrode_holder_plate_v5.2.stl` | 1 | ![](img/ecg_electrode_holder_plate_iso.png) |
| H | UMS V1 back part (hook) that fits your trolley | UMS repository: github.com/MSF3Dprinting/Universal-Mounting-System, `3D files/STLs/Back parts` | 1 | — |

All files are in print position: import, slice, print. No supports, no brim. `stl/view_only/` holds the assembled view — for looking, not for printing.

## Hardware
None — no bolts, screws or ties. The holder hangs on a printed UMS V1 back part.

## Print
- Material: PETG (the filament on the shelf) · colour: white, natural or another light colour.
- Settings: the printer's default profile (0.2 mm layers, 2 perimeters, 15 % infill) — loads are low; 4 perimeters for a longer life · no supports, no brim · MK4S: holder 234 g, about 9 h 20 min; socket test 12 g, 34 min; grip test 29 g, 1 h 35 min; all three on one plate 275 g, about 11 h 25 min.
- First print the two test pieces. Tell us whether the socket test slides on and clicks, and which rail (4, 5 or 6) holds a clamp best; then print the holder.
- After printing: cut out the three thin strips on the bed under the reel gap (6 mm wide, 0.4 mm high) with a knife or flush cutters along the plate faces — they only hold the back plate while it prints.

![the three strips to cut out, seen from above at bed level](img/ecg_electrode_holder_section_z0.2.png)

## Install / use
![on the trolley](img/ecg_electrode_holder_holder_context.png) ![lifted off the hook, seen from the back](img/ecg_electrode_holder_holder_exploded.png)
1. Mount the UMS hook on the trolley. Slide the holder down onto it until the detent clicks.
2. Wind the trunk round the reel between the two plates — upright loops round the oval core, up to 6 loops (about 2.5 m).
3. Clip the 4 limb clamps onto the top edge of the front plate, between the two stoppers; they stand upright.
4. Lay the 6 suction bulbs in the tray.
5. Hang it away from patients, cots and walkways; it lifts off the hook for cleaning.

## Clean
Take the set out. Wipe the holder with Surfanios, bleach 1:10 or IPA; the Schiller cable only with 50 % IPA or a mild detergent. Do not autoclave. The tray floor is flat with 5 drain slots between the bulbs, and the reel gap is open at the bottom, so nothing stays wet.

## Check
**Before use:** socket test slides on by hand and clicks · first holder on the trolley with the full set for 24 h, then 24 h with 1.5 kg added in the tray · trolley over a doorstep 20 times — nothing falls · off and on the hook 20 times · each clamp on and off 20 times · trunk wound and unwound 10 times · print strips cut out cleanly, no sharp edges · cleaned. **Hold limit:** one electrode set with its cable (about 0.5 kg). **Then, validated by the 3D printing advisor:**
| When | Check | Date | Result | Validated |
|---|---|---|---|---|
| Installation day | fit on the hook, function, stability, cleaned | | | |
| + 2 weeks | cracks, whitened areas, layers opening, loosening, cleanliness | | | |
| + 1 month | same + wear at the socket and the rail, drain slots clear | | | |
| + 3 months | same + keep / reprint / redesign | | | |
| + 6 months, + 12 months, then every 6 months (critical item) | same | | | |

Replace at the first crack, whitened area or opening layer — reprinting is the normal fix.

## Details
`DATASHEET.md` — full specification, parameters, structural review, tests, risk assessment, readiness, version history. `ecg_electrode_holder_customizer.scad` — one-file version for the OpenSCAD Customizer and the MSF customizer catalogue (sliders and menus, no code to edit).

| Role | Name | Date |
|---|---|---|
| Designed by | Claude (Anthropic), msf-3dp-design skill v1.4.0, for the 3D printing advisor, MSF 3D Printing for All | 2026-11-23 |
| Approved by (Biomed / IPC) | | |
| Tested by | | |

Version 5.2 — 2026-11-23. Designed by Claude using the MSF 3D printing design skill v1.4.0 — https://github.com/MSF3Dprinting/MSF-3DP-DESIGN-SKILL — for verification and accountability.
