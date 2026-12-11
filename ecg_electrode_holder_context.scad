// ecg_electrode_holder_context.scad — context-of-use renders for the ECG electrode holder v5.2 (preview only)
// Render: python3 tools/render_views.py ecg_electrode_holder.scad --out img --name ecg_electrode_holder
//         --context ecg_electrode_holder_context.scad --section-axis x
include <common.scad>
include <helpers.scad>
use <ecg_electrode_holder.scad>

/* [Scene] */
// Scene to render
scene = "installed"; // [installed:On a UMS hook with the set, exploded:Holder lifted off the UMS hook, section:Section through the middle]
// Lift of the holder above the hook in the lifted view, mm
ctx_explode = 60; // [0:5:150]
// Normal of the section plane
section_axis = "x"; // [x:X - cut across the holder, y:Y - cut along the holder]
// Position of the section plane along its normal, mm (-1 = through the middle)
ctx_section_at = -1; // [-1:1:200]

assert($preview, "context scenes are for preview renders only - export the part from its own file");
d = ecg_dims();   // [W, y_tr1, H, X_c, z_c, y_fp1]

// Installed and lifted scenes are turned half a turn so the front faces the standard camera
module scene_installed() rotate([0, 0, 180]) translate([-d[3], 0, 0]) { color("white") holder_use(); ghosts(); }
// The lifted view is seen from the back, so the hook and the socket show; the holder slides down onto the hook
module scene_exploded() translate([-d[3], 0, 0]) {
    hook_ghost();
    translate([0, 0, ctx_explode]) { color("white") holder_use(); set_ghost(); coil_ghost(); }
}
// Cut through the middle (socket, reel core, rail, tray); the hook is cut too
module scene_section() let(cut = ctx_section_at < 0 ? d[3] : ctx_section_at)
    difference() {
        union() { color("white") holder_use(); hook_ghost(); coil_ghost(); }
        translate([cut, -100, -100]) cube([d[0] + 100, d[1] + 200, d[2] + 300]);
    }

if (scene == "installed") scene_installed();
else if (scene == "exploded") scene_exploded();
else scene_section();
