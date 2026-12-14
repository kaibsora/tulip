// Tulip 2.1 | 16T 2GT pulley soft jaws for a bench vise and hand hacksaw
// Dimensions in mm. F6 then export STL. Use under the repository license.
// Printed face on Z=0 goes toward the wide hub. The opposite mouth clears
// the factory flange. Both parts are identical. No pin or hardware needed.
// Check this prototype by hand in the vise before using the saw.
pair = true;
tooth_od = 9.68;             // measured over opposite tooth tops
flange_od = 13.0;
track = 6.9;                 // distance between flange inner faces
land = 6.2;                  // 0.7 mm total axial play in the track
half_gap = 1;                // 2 mm between split faces in the STL
half_span = 13;              // 26 mm jaw height in use
back = 12;                   // flat contact face position from center
length_axial = 14;           // length along the vise jaws
radial_relief = 0.04;
pocket_clearance = 0.9;      // radial
rib_height = 0.40;
rib_half_base = 5.25;        // degrees either side of the valley center
rib_half_tip = 3;
pitch_angle = 360 / 16;

R = tooth_od/2 + radial_relief;
P = flange_od/2 + pocket_clearance;
A = acos(half_gap / P);
tangent_x = R * sqrt(2) - half_gap;
function pt(r, a) = [r*sin(a), r*cos(a)];
function arc(r, a, b, n) = [for(i=[0:n]) pt(r, a+(b-a)*i/n)];
function key(a) = [pt(R-rib_height, a-rib_half_tip),
                   pt(R-rib_height, a+rib_half_tip)];
outer = [[half_span-1,half_gap], [half_span,half_gap+1],
         [half_span,back-1], [half_span-1,back],
         [1-half_span,back], [-half_span,back-1],
         [-half_span,half_gap+1], [1-half_span,half_gap]];
grip = concat([[-tangent_x,half_gap]],
              arc(R,-45,-pitch_angle-rib_half_base,12),
              key(-pitch_angle),
              arc(R,-pitch_angle+rib_half_base,-rib_half_base,8),
              key(0),
              arc(R,rib_half_base,pitch_angle-rib_half_base,8),
              key(pitch_angle),
              arc(R,pitch_angle+rib_half_base,45,12),
              [[tangent_x,half_gap]]);
relief = arc(P,-A,A,110);
assert(land > 0 && land < track && length_axial > land+1);
assert(P > R && P < min(back-3,half_span-2));
assert(tangent_x < sqrt(P*P-half_gap*half_gap));
module jaw() {
    // Print the smaller opening down. The larger recess opens toward +Z.
    union() {
        linear_extrude(height=land) polygon(concat(grip,outer));
        translate([0,0,land-0.01])
            linear_extrude(height=length_axial-land+0.01)
                polygon(concat(relief,outer));
    }
}
jaw();
if (pair) rotate([0,0,180]) jaw();
