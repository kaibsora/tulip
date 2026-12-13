// Tulip 2.1 | 16T hub marking gauge | kaibsora
// All dimensions are mm. Use only to mark or measure a stationary pulley.
// Remove before cutting. Never let a wheel bear on the gauge.
// The engraving describes each step measured from the internal seat.

rough_step   = 2.4;
finish_step  = 1.6;
seat_height  = 2.4;
tooth_slot   = 10.6;  // Full width of the lower U
hub_slot     = 13.6;  // Full width of the upper U
engrave      = 0.4;
arc_steps    = 64;

assert(rough_step > finish_step && finish_step > engrave);
assert(tooth_slot < hub_slot && hub_slot < 15);
assert(tooth_slot >= 9 && seat_height > 0);

function arc(r) = [for (i = [0:arc_steps])
    [20 - r*sin(i*180/arc_steps), -r*cos(i*180/arc_steps)]];

module fork_profile(r) {
    polygon(concat(
        [[0,-8.6],[11.6,-8.6],[14.6,-11.6],[27.4,-11.6],[29,-10],
         [29,-r-0.7],[28.3,-r]],
        arc(r),
        [[28.3,r],[29,r+0.7],[29,10],[27.4,11.6],[14.6,11.6],
         [11.6,8.6],[0,8.6]]
    ));
}

module arm(side, step) {
    scale([side,1,1]) {
        linear_extrude(height=seat_height) fork_profile(tooth_slot/2);
        translate([0,0,seat_height])
            linear_extrude(height=step) fork_profile(hub_slot/2);
    }
}

// Reproduce the STL glyphs without a font dependency. A custom offset
// switches to text so the printed value follows the selected dimension.
module face_label(side, step) {
    custom = side < 0 ? step != 2.4 : step != 1.6;
    if (custom) {
        translate([side*6.6,1.6]) resize([10,5])
            text(str(step), size=5, halign="center", valign="center");
    } else if (side < 0) {
        polygon([[-11.85,4.35],[-8.55,4.35],[-8.15,3.95],[-8.15,1.65],[-8.55,1.25],[-10.85,1.25],[-10.85,0],[-8.15,0],[-8.15,-0.95],[-11.85,-0.95],[-11.85,1.8],[-11.45,2.2],[-9.15,2.2],[-9.15,3.4],[-11.85,3.4]]);
        polygon([[-7.25,-0.95],[-6.15,-0.95],[-6.15,0.15],[-7.25,0.15]]);
        polygon([[-5.25,4.35],[-4.25,4.35],[-4.25,1.25],[-2.7,1.25],[-2.7,3.25],[-1.7,3.25],[-1.7,1.25],[-1.25,1.25],[-1.25,0.3],[-1.7,0.3],[-1.7,-0.95],[-2.7,-0.95],[-2.7,0.3],[-5.25,0.3]]);
    } else {
        polygon([[1.7,3.05],[3,4.35],[3.9,4.35],[3.9,-0.05],[4.9,-0.05],[4.9,-0.95],[1.75,-0.95],[1.75,-0.05],[2.9,-0.05],[2.9,3],[2.35,2.45]]);
        polygon([[5.95,-0.95],[7.05,-0.95],[7.05,0.15],[5.95,0.15]]);
        difference() {
            polygon([[11.55,4.35],[8.5,4.35],[7.95,3.8],[7.95,-0.4],[8.5,-0.95],[11.1,-0.95],[11.65,-0.4],[11.65,1.7],[11.15,2.2],[8.95,2.2],[8.95,3.4],[11.55,3.4]]);
            polygon([[8.95,0],[10.65,0],[10.65,1.25],[8.95,1.25]]);
        }
    }
    scale([side,1])
        polygon([[2.75,-3.6],[8.3,-3.6],[8.3,-2.5],[11.5,-4.25],
                 [8.3,-6],[8.3,-4.9],[2.75,-4.9]]);
}

difference() {
    union() {
        arm(-1,rough_step);
        arm(1,finish_step);
    }
    for (side = [-1,1]) {
        step = side < 0 ? rough_step : finish_step;
        translate([0,0,seat_height+step-engrave])
            linear_extrude(height=engrave+0.05) face_label(side,step);
    }
}
