// Tulip 16T donor flange | removable alignment fork, all dimensions mm
// Hand alignment only. Remove before applying force. No load on plastic.
// Print as modeled, with the wider flange pocket facing up. Flip for use.
// Set punch to 6.00 (one notch) or 6.35 (two notches). F6, export as STL.
punch = 6.00;
flange = 13.00;
diametral_clearance = 0.40;
guide = 4.0;
lip = 0.60;
segments = 64;
notches = (punch > 6.2) ? 2 : 1;
function slot(d) = let(r = (d + diametral_clearance)/2)
    concat([[9.5,-r-0.8],[8.7,-r]],
           [for(i=[0:segments]) [-r*sin(i*180/segments), -r*cos(i*180/segments)]],
           [[8.7,r],[9.5,r+0.8]]);
outline = concat([[9.5,9],[8,10.5],[-10,10.5],[-15,6],[-20,6],[-21.5,4.5],[-23,6]],
                 notches == 2 ? [[-25,6],[-26.5,4.5],[-28,6]] : [],
                 [[-42,6],[-45,3],[-45,-3],[-42,-6],[-15,-6],[-10,-10.5],[8,-10.5],[9.5,-9]]);
assert(punch >= 5 && punch <= 6.5);
assert(flange >= 12 && flange <= 13.5);
assert(guide > 0 && lip > 0 && lip < 1.0);
assert(diametral_clearance >= 0.2 && diametral_clearance <= 0.6);
module level(d,h) {
  linear_extrude(height=h,convexity=6) polygon(concat(slot(d),outline));
}
union() {
  level(punch,guide);
  translate([0,0,guide-0.01]) level(flange,lip+0.01);
}
