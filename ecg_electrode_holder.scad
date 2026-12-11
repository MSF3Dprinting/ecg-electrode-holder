/* ===== DESIGN SUMMARY =====
 * Part / purpose:    ECG electrode holder (v5.2) for one electrode set of the Schiller CARDIOVIT AT-1 G2 (UNICAT
 *                    EEMDECGA114 adult, EEMDECGA115 children, cable of EEMDECGE4--). A UMS V1 front part: it slides
 *                    down onto any UMS V1 back part (hooks printed separately from the UMS repository). The trunk
 *                    of the patient cable is rolled on a reel with a level axle (loops upright, never tighter than
 *                    core_r); the 4 limb clamps clip onto the thin top edge of the front plate, between two large
 *                    stoppers, and stand upright; the 6 suction bulbs lie in a wide tray at the front whose walls
 *                    keep them in; its flat floor drains through slots between the bulbs.
 * Version:           5.2 2026-11-23   Designer: Claude, msf-3dp-design skill v1.4.0
 * Critical part:     yes -> draft for review (new item in patient care, section 4.2)
 * Material:          PETG, white / natural / light colour (IPC); the only filament on the shelf
 * Environment:       indoor ward, room temperature; wiped with Surfanios, bleach 1:10 or IPA with the set taken
 *                    out (the Schiller cable itself: 50 % IPA or mild detergent only)
 * Loads:             set ~0.35 kg + trunk ~0.15 kg + holder ~0.25 kg hang on the UMS socket; printed standing, the
 *                    weight pulls the back plate below the socket across the layers (< 1 MPa); the socket is the
 *                    UMS V1 geometry, copied. Hand estimates in the DATASHEET.
 * Print orientation: standing as used; walls vertical, reel core with 45 deg underside, stoppers with 45 deg
 *                    undersides; 0.4 mm high strips on the bed join the plates while printing (cut out after);
 *                    no supports, no brim
 * Mating hardware:   none - any UMS V1 back part
 * Fits used:         UMS V1 socket (copied from the UMS reference files); clamp grip = rail thickness (grip test
 *                    piece 4, 5, 6 mm)
 * Interfaces:        UMS V1 back parts; limb clamps (test piece); bulbs ~Ø25-30 mm, adult clamp 30 x 130 mm,
 *                    child clamp 20 x 85 mm (catalogue data)
 * Unverified values: rail_t (test piece), trunk_d (7 assumed), bulb sizes
 * Flags:             disinfection (wiped); critical draft; direct user contact (handled by staff)
 * Deviations:        none
 * Verified:          see DATASHEET (sweep, check_stl, socket identity check, structural review); exporter
 *                    OpenSCAD 2025.07 Manifold
 * Not verified:      physical print, fit on the UMS hook, real set and cable, load, drop and cleaning tests
 * Approval:          Biomed + IPC
 * ========================== */
include <common.scad>
include <helpers.scad>

/* [Part selection] */
// Part to show or export, each in its print position
part = "holder"; // [holder:Holder - UMS front part with reel clamp rail and bulb tray, socket_test:UMS socket test piece - checks the slide fit on your printer, grip_test:Clamp grip test - rails 4 5 and 6 mm thick, all:All three on one print plate - holder and both test pieces, assembly:Assembled view on a UMS hook - not for printing]

/* [Cable reel] */
// Radius of the round ends of the reel core, mm - the trunk never bends tighter
core_r = 35; // [30:1:45]
// Loops side by side on the reel - sets how deep the reel is
reel_n = 3; // [2:1:4]
// Diameter of the trunk of the patient cable, mm (7 assumed - check with calipers)
trunk_d = 7; // [5:0.5:8]

/* [Bulb tray] */
// Depth of the bulb tray from the reel to its front, mm
tray_d = 75; // [55:5:100]
// Height of the bulb tray walls, mm - high enough that the bulbs cannot roll out
tray_h = 50; // [30:5:70]

/* [Clamp rail] */
// Thickness of the clamp rail, mm = the number on the grip test piece that held a clamp best
rail_t = 5; // [4:0.5:6]

/* [Size] */
// Width of the holder, mm
width = 190; // [160:2:196]
// Wall thickness of the tray, mm
wall = 4; // [3.2:0.4:6]

/* [Preview] */
// Show the UMS hook, the electrodes, the clamps and the cable in the preview (never exported)
show_ghosts = true;

/* [Hidden] */
// UMS V1 socket - read from 'Pulse oximeter holder.stl' (github.com/MSF3Dprinting/Universal-Mounting-System,
// 3D files/STLs/Front parts, MIT), 2026-11-22. Reference frame: slot centre x 46, slot floor y 52, block back y 56, top z 120
ums_w = 44;          // block width
ums_t = 4;           // block thickness = slot depth
ums_h = 38;          // block height at the slot floor (34 at its back: 45 deg underside)
ums_sf = 35;         // slot width at the floor
ums_so = 27;         // slot width at the opening (45 deg flanks)
ums_r0 = 6;          // closing ramp of the slot floor: starts 6 mm below the top
ums_r1 = 2;          // ... and ends 2 mm below the top
ums_dz = 33.1;       // detent dimple: centre below the top
ums_dr = 1.3;        // detent dimple: radius
ums_dd = 0.8;        // detent dimple: depth into the slot floor
ums_fr = 2.83;       // fillet block side - back face
ums_ct = 0.4;        // chamfer, block top back edge
bp_t = 4;            // back plate = reel rear flange (the slot floor side), as the reference wall
n_l = 2;             // loop layers round the core
jaw = 26;            // free height above the loops for the clamps' rear jaws
stop_w = 12;         // rail stoppers: width
stop_h = 25;         // rail stoppers: height above the rail
stop_o = 6;          // rail stoppers: overhang beyond each face of the rail
stop_d = 12;         // rail stoppers: depth below the rail top
base_t = 3;          // tray floor, flat (a sloped floor prints as a staircase that is hard to clean)
n_lane = 6;          // bulb lanes across the tray; a drain slot between each two (width drain_d, common.scad)
tie_w = 6;           // print connectors on the bed between the plates: width (cut out after printing)
tie_h = 0.4;         // print connectors: height - two layers
r_floor = 4;         // tray inside fillet
corner_r = 12;       // tray front corners

// ===== Derived values =====
nc = $preview ? 6 : 12;            // facets of small roundings
nt = $preview ? 48 : 128;          // facets of the reel core and the back plate
cb = chamfer_bottom;
ct = chamfer_top;
W = width; X_c = W / 2;
// Y from the hook outward: socket block | back plate | reel channel | front plate (clamp rail) | bulb tray
y_sf = ums_t;                      // slot floor = back face of the back plate
y_bp1 = y_sf + bp_t;               // front face of the back plate
ch_w = reel_n * trunk_d + 2;       // reel channel
y_fp0 = y_bp1 + ch_w; y_fp1 = y_fp0 + rail_t;   // front plate
y_tr1 = y_fp1 + tray_d;            // front of the tray
y_f = y_tr1 - wall;                // inside face of the tray front wall
y_t0 = y_fp1 + 0.05;               // inside back of the tray: flush with the front plate (0.05 avoids a shared face)
z_c = core_r + n_l * trunk_d + 4;  // reel axle height
H = z_c + core_r + n_l * trunk_d + jaw;          // top of the plates and the socket
L_s = W - 2 * (core_r + n_l * trunk_d + 6);      // straight part of the reel core
x_cl = X_c - L_s / 2; x_cr = X_c + L_s / 2;
R_f = core_r + n_l * trunk_d + 6;  // back plate round the reel: loops + 6 mm
x_b = z_c > R_f / sqrt(2) ? x_cl + z_c - R_f * sqrt(2) : x_cl - sqrt(max(0, R_f * R_f - z_c * z_c));  // 45 deg bottom corners meet the bed
dr_l = y_f - y_t0 - 2 * r_floor - 4;  // drain slot length: the flat floor less 2 mm at each end
reel_m = reel_n * sum([for (k = [1 : n_l]) 2 * L_s + 2 * PI * (core_r + trunk_d * (k - 0.5))]) / 1000;

assert(L_s >= 0, "the holder is too narrow for the reel - make it wider or the core smaller");
assert(W <= max_part[0] && y_tr1 <= max_part[1] && H + stop_h <= max_part[2], "over the 200 mm print limit");
echo(str("SIZE holder ", W, " x ", round(y_tr1), " x ", round(H + stop_h), " mm (wide x deep x high, stoppers included); reel R",
         core_r, ", ", reel_n * n_l, " loops of a ", trunk_d, " mm trunk (", round(reel_m * 10) / 10, " m); bulb tray ",
         round(W - 2 * wall), " x ", round(tray_d - wall), " mm, walls ", tray_h, " mm, flat floor, ",
         drain_d > 0 ? n_lane - 1 : 0, " drain slots; clamp rail ", rail_t, " mm, ",
         round(W - 2 * stop_w), " mm between the stoppers"));
echo("HARDWARE none - any UMS V1 back part");

// ===== Geometry helpers =====
function sum(v, i = 0) = i >= len(v) ? 0 : v[i] + sum(v, i + 1);
function rev(v) = [for (i = [len(v) - 1 : -1 : 0]) v[i]];
function e_norm(p, q) = let(d = q - p) [d[1], -d[0]] / norm(d);
function miter(n1, n2) = (n1 + n2) / (1 + n1 * n2);
function inset(pts, d) = let(n = len(pts))
    [for (i = [0 : n - 1]) let(p = pts[i], a = pts[(i - 1 + n) % n], b = pts[(i + 1) % n]) p - d * miter(e_norm(a, p), e_norm(p, b))];
function rpts(spec, fn = nc) = let(n = len(spec))
    [for (i = [0 : n - 1]) let(p1 = spec[i][0], r = spec[i][1], p0 = spec[(i - 1 + n) % n][0], p2 = spec[(i + 1) % n][0])
        each (r > 0 ? _fillet_pts(p0, p1, p2, r, fn) : [p1])];
function arc(c, r, a0, a1, n = 16) = [for (i = [0 : n]) let(a = a0 + (a1 - a0) * i / n) c + r * [cos(a), sin(a)]];
// Closed solid through rings of equal length, each counter-clockwise seen from the end of the list; flat caps
module loft(rings) {
    n = len(rings[0]); m = len(rings);
    faces = concat([[for (i = [0 : n - 1]) i]],
                   [for (k = [0 : m - 2], i = [0 : n - 1]) each [[k * n + i, (k + 1) * n + i, (k + 1) * n + (i + 1) % n],
                                                               [k * n + i, (k + 1) * n + (i + 1) % n, k * n + (i + 1) % n]]],
                   [[for (i = [n - 1 : -1 : 0]) (m - 1) * n + i]]);
    polyhedron([for (r = rings) each r], faces, convexity = 10);
}
function yz_ring(pts, x) = [for (p = pts) [x, p[0], p[1]]];         // Y-Z outline (CCW) at x, for lofts along +X
function xz_ring(pts, y) = [for (p = rev(pts)) [p[0], y, p[1]]];    // X-Z outline (CCW) at y, for lofts along +Y
// Prism along X from a Y-Z outline, edges chamfered 45 deg at x0 (c0) and x1 (c1)
module x_extrude(pts, x0, x1, c0 = cb, c1 = ct)
    loft(concat(c0 > 0 ? [yz_ring(inset(pts, c0), x0)] : [], [yz_ring(pts, x0 + c0), yz_ring(pts, x1 - c1)], c1 > 0 ? [yz_ring(inset(pts, c1), x1)] : []));
// Rounded rectangle offset inward by d, counter-clockwise seen from +z, at height z
function rrect_ring(x0, x1, y0, y1, r, d, z) =
    let(c = [[x1 - r, y0 + r], [x1 - r, y1 - r], [x0 + r, y1 - r], [x0 + r, y0 + r]])
    [for (k = [0 : 3], i = [0 : nc]) let(a = -90 + 90 * k + 90 * i / nc) [c[k][0] + (r - d) * cos(a), c[k][1] + (r - d) * sin(a), z]];

// ===== UMS V1 socket (use position: on the back of the back plate, top flush with H) =====
// Block profile (Y-Z, counter-clockwise): 45 deg underside, 0.4 mm chamfer on the top back edge, 1 mm into the plate
// (deeper than the plate's 0.8 mm top chamfer, so the block's top stays joined to the plate)
function ums_block_pts() = [[0, H - ums_h + ums_t], [y_sf + 1, H - ums_h - 1], [y_sf + 1, H], [ums_ct, H], [0, H - ums_ct]];
// The slot is cut 0.3 mm past the floor plane inside the block only; the back plate's face is the slot floor, as in the
// reference (no faces shared between the block and the plate)
module ums_socket() difference() {
    union() {
        x_extrude(ums_block_pts(), X_c - ums_w / 2, X_c + ums_w / 2, 0, 0);
        for (s = [-1, 1]) intersection() {          // fillets between the block sides and the back plate
            translate([X_c + s * ums_w / 2, 0, 0]) linear_extrude(H - 1)     // stops 1 mm under the top chamfers
                difference() { translate([s > 0 ? -0.5 : -ums_fr, y_sf - ums_fr]) square([ums_fr + 0.5, ums_fr + 0.5]);
                               translate([s * (ums_fr + 0.05), y_sf - ums_fr - 0.05]) circle(r = ums_fr, $fn = 32); }
            x_extrude(ums_block_pts(), X_c - ums_w / 2 - ums_fr - 1, X_c + ums_w / 2 + ums_fr + 1, 0, 0);
        }
    }
    // Dovetail slot: open at the bottom; its floor rises at 45 deg from 6 to 2 mm below the top
    hull() for (p = [[ums_sf / 2 + 0.3, y_sf + 0.3, H - ums_h - 2], [ums_sf / 2 + 0.3, y_sf + 0.3, H - ums_r0 - 0.3],
                     [ums_so / 2 - 1, -1, H - ums_h - 2], [ums_so / 2 - 1, -1, H - ums_r1 - 1], [ums_so / 2, 0, H - ums_r1]], s = [-1, 1])
        translate([X_c + s * p[0], p[1], p[2]]) cube(0.001, center = true);
}
module ums_dimple() translate([X_c, y_sf - (ums_dr - ums_dd), H - ums_dz]) sphere(r = ums_dr, $fn = 32);   // detent, into the plate

// ===== Holder (use position = print position: X along the hook, Y = 0 at the hook, Z = 0 underside) =====
// Plate across the full width, top corners rounded (the socket test piece uses it whole; the holder cuts it to shape)
module plate(y0, y1, h, r) intersection() {
    translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0)
        hull() { square([W, 1]); for (x = [r, W - r]) translate([x, h - r]) circle(r = r, $fn = 48); }
    translate([0, 0, 0]) chamfered_prism(h, cb, ct) translate([0, y0]) square([W, y1 - y0]);
}
// Back plate = rear flange of the reel (round the loops + 6 mm; bottom corners cut at 45 deg) and, in the middle, the
// wall of the UMS socket up to the top
module back_plate() intersection() {
    plate(y_sf, y_bp1, H, 10);
    translate([0, y_bp1 + 1, 0]) rotate([90, 0, 0]) linear_extrude(bp_t + 2) hull() {
        translate([x_b, 0]) square([W - 2 * x_b, 1]);   // bed contact; the bottom corners rise at 45 deg to the round ends
        for (x = [x_cl, x_cr]) translate([x, z_c]) circle(r = R_f, $fn = nt);
        for (s = [-1, 1]) translate([X_c + s * (ums_w / 2 + 6), H - 6]) circle(r = 6, $fn = 24);
    }
}
// Reel core: oval with round ends of core_r; at mid-channel its lower half is raised so the underside is 45 deg
function track(v) = let(al = max(0.5, asin(v / 2 / core_r)), m = nt / 2)
    concat([for (i = [0 : m]) let(a = -90 + (90 - al) * i / m) [x_cr + core_r * cos(a), z_c + v + core_r * sin(a)]],
           [for (i = [0 : m]) let(a = al + (90 - al) * i / m) [x_cr + core_r * cos(a), z_c + core_r * sin(a)]],
           [for (i = [0 : m]) let(a = 90 + (90 - al) * i / m) [x_cl + core_r * cos(a), z_c + core_r * sin(a)]],
           [for (i = [0 : m]) let(a = 180 + al + (90 - al) * i / m) [x_cl + core_r * cos(a), z_c + v + core_r * sin(a)]]);
module core() loft([xz_ring(track(0), y_bp1 - 1), xz_ring(track(0), y_bp1), xz_ring(track(ch_w / 2), y_bp1 + ch_w / 2),
                    xz_ring(track(0), y_fp0), xz_ring(track(0), y_fp0 + 1)]);
// Front plate: its round top edge is the clamp rail
function fp_pts() = concat([[y_fp0 + cb, 0], [y_fp1 - cb, 0], [y_fp1, cb]], arc([(y_fp0 + y_fp1) / 2, H - rail_t / 2], rail_t / 2, 0, 180, 12), [[y_fp0, cb]]);
module front_plate() x_extrude(fp_pts(), 0.5, W - 0.5, cb, cb);   // ends inside the stoppers
// Stoppers at both ends of the rail: blocks with 45 deg undersides, rounded tops
function stop_pts() = let(zb = H - stop_d, zt = H + stop_h, r = 3)
    rpts([[[y_fp0 + 0.5, zb], 0], [[y_fp1 - 0.5, zb], 0], [[y_fp1 + stop_o, zb + stop_o + 0.5], 0], [[y_fp1 + stop_o, zt], r],
          [[y_fp0 - stop_o, zt], r], [[y_fp0 - stop_o, zb + stop_o + 0.5], 0]]);
module stoppers() { x_extrude(stop_pts(), 0, stop_w, 0.8, 0.8); x_extrude(stop_pts(), W - stop_w, W, 0.8, 0.8); }
// Bulb tray: floor on the bed, walls high enough to keep the bulbs in; the front plate is its back wall. Inside: a rounded
// tub (floor fillets r_floor, corners rounded) with a flat floor, running flush into the front plate (no step to clean).
// Drain slots run front to back between the bulb lanes (IPC: no closed floor, no sharp inside corner)
module drain_slot(l, z0, cbot = 0.6, ctop = 0.6) let(dd = drain_d + hole_clr)
    for (c = [[-EPS, z0 + 1, dd, dd], [-EPS, cbot + EPS, dd + 2 * cbot, dd], [z0 - ctop, ctop + 1, dd, dd + 2 * (ctop + 1)]])
        hull() for (s = [-1, 1]) translate([s * (l - dd) / 2, 0, c[0]]) cylinder(h = c[1], d1 = c[2], d2 = c[3], $fn = 24);
module tray() difference() {
    loft([rrect_ring(0, W, y_fp1 - 1 - corner_r, y_tr1, corner_r, cb, 0), rrect_ring(0, W, y_fp1 - 1 - corner_r, y_tr1, corner_r, 0, cb),
          rrect_ring(0, W, y_fp1 - 1 - corner_r, y_tr1, corner_r, 0, tray_h - ct), rrect_ring(0, W, y_fp1 - 1 - corner_r, y_tr1, corner_r, ct, tray_h)]);
    let(x0 = wall, x1 = W - wall, r = corner_r - wall)
        loft(concat([for (i = [0 : 6]) let(a = 90 * i / 6) rrect_ring(x0, x1, y_t0, y_f, r, r_floor * (1 - sin(a)), base_t + r_floor * (1 - cos(a)))],
                    [rrect_ring(x0, x1, y_t0, y_f, r, 0, tray_h + 1)]));
    translate([-1, -1, -1]) cube([W + 2, y_fp1, tray_h + 2]);                      // keep it in front of y_fp1 - 1 (inside the plate)
    if (drain_d > 0) for (k = [1 : n_lane - 1])
        translate([wall + (W - 2 * wall) * k / n_lane, (y_t0 + y_f) / 2, 0]) rotate(90) drain_slot(dr_l, base_t);
}
// Print connectors: strips 0.4 mm high on the bed joining the back plate to the front plate, so the back plate stays
// firmly on the bed while it prints (the reel core joins the plates only from z ~18). Cut them out after printing.
module ties() for (x = [x_b + 10, X_c, W - x_b - 10]) translate([x - tie_w / 2, y_bp1 - 1, 0]) cube([tie_w, ch_w + 2, tie_h]);
module holder_use() difference() {
    union() { back_plate(); ums_socket(); core(); front_plate(); stoppers(); tray(); ties(); }
    ums_dimple();
}

// ===== Test pieces =====
// Socket test: the socket on a piece of back plate, as on the holder
module socket_test() let(w = ums_w + 16, h = ums_h + 10)
    translate([-X_c, -y_sf, -(H - h)]) difference() {
        intersection() {
            union() { ums_socket(); plate(y_sf, y_bp1, H, 6); }
            translate([X_c - w / 2, -1, H - h]) cube([w, 20, h + 1]);
        }
        ums_dimple();
    }
// a foot so the thin test plate stands firmly while printing (not on the holder)
module socket_test_print() { socket_test(); translate([-(ums_w + 16) / 2, -1, 0]) chamfered_prism(2, cb, 0.6) square([ums_w + 16, 26]); }
// Grip test: three short rails with stoppers, 4, 5 and 6 mm thick, numbered on the foot
module grip_rail(t) let(l = 34, h = 30) difference() {
    union() {
        translate([-l / 2 - 10, -12, 0]) chamfered_prism(2, cb, 0.6) square([l + 20, 24]);
        translate([-l / 2, 0, 0]) x_extrude(concat([[-t / 2 + cb, 1], [t / 2 - cb, 1], [t / 2, 1 + cb]], arc([0, h - t / 2], t / 2, 0, 180, 10), [[-t / 2, 1 + cb]]), 0, l, 0, 0);   // both ends inside the posts
        for (s = [-1, 1]) translate([s * (l / 2 + 3.5), 0, 1]) chamfered_prism(h + 7, 0, 1.5) square([8, t + 8], center = true);
    }
    translate([0, -8, 1.4]) linear_extrude(1) text(str(t), size = 6.5, font = font, halign = "center", valign = "center");
}
module grip_test() for (i = [0 : 2]) translate([0, (i - 1) * 32, 0]) grip_rail([4, 5, 6][i]);
// All parts on one print plate (189 x 171 mm, MK4S bed 250 x 210): the holder; behind it the grip test (turned) and the socket test
module all_plate() {
    translate([-W / 2, -y_tr1 / 2 + 30, 0]) holder_use();
    translate([-50, -58.5, 0]) rotate(90) grip_test();
    translate([50, -81.5, 0]) socket_test_print();
}

// ===== Ghosts (preview only): UMS hook, bulbs, clamps, cable =====
function ecg_dims() = [W, y_tr1, H, X_c, z_c, y_fp1];
// UMS V1 single hook from the UMS repository, moved from its frame (slot centre x 46, floor y 52, top z 120) to ours
module hook_ghost() color("lightsteelblue") multmatrix([[1, 0, 0, X_c - 46], [0, -1, 0, 56], [0, 0, 1, H - 120], [0, 0, 0, 1]])
    import("ref/ums_single_hook.stl");
module set_ghost() {
    for (i = [0 : n_lane - 1]) color("royalblue") translate([wall + (W - 2 * wall) * (i + 0.5) / n_lane, (y_t0 + y_f) / 2, base_t + 13]) sphere(d = 26, $fn = 16);
    for (k = [0 : 3]) color(["tomato", "gold", "seagreen", "dimgray"][k])           // clamps standing on the rail
        translate([stop_w + 6 + k * (W - 2 * stop_w - 12) / 4, (y_fp0 + y_fp1) / 2 - 11, H - 22]) cube([28, 22, 130]);
}
module coil_ghost() color("dimgray") for (j = [0 : reel_n - 1], k = [0 : n_l - 1])     // trunk loops round the core
    translate([0, y_bp1 + 1 + trunk_d / 2 + j * trunk_d, 0]) rotate([90, 0, 0])
        linear_extrude(trunk_d * 0.9, center = true) difference() {
            offset(r = (k + 1) * trunk_d) hull() for (x = [x_cl, x_cr]) translate([x, z_c]) circle(r = core_r, $fn = 48);
            offset(r = k * trunk_d + 0.2) hull() for (x = [x_cl, x_cr]) translate([x, z_c]) circle(r = core_r, $fn = 48);
        }
module ghosts() { hook_ghost(); set_ghost(); coil_ghost(); }

// ===== Build (print position: Z = 0 is the bed) =====
if (part == "holder") { echo("CHECK expect_bodies=1"); translate([-W / 2, -y_tr1 / 2, 0]) holder_use();
                        if ($preview && show_ghosts) %translate([-W / 2, -y_tr1 / 2, 0]) { set_ghost(); coil_ghost(); } }
else if (part == "socket_test") { echo("CHECK expect_bodies=1"); socket_test_print(); }
else if (part == "grip_test") { echo("CHECK expect_bodies=3"); grip_test(); }
else if (part == "all") { echo("CHECK expect_bodies=5"); all_plate(); }
else if (part == "assembly") { echo("CHECK view_only expect_bodies=1"); color("white") holder_use(); if ($preview && show_ghosts) %ghosts(); }
else assert(false, str("unknown part: ", part));
