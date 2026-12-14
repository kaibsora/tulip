// Tulip 2.1, 16T hand-fit nest for a removable donor flange
// All dimensions in mm. Print as modeled, wide base on bed.
// Keep this gauge dry. Only use parts that slide together by hand.
// No clamping force, press, adhesive or powered motion in this fixture.
// Repository license applies.
flange_od = 13.00;
flange_thickness = 1.00;
flange_clearance = 0.40;     // diametral allowance for a free bench fit
pin_od = 3.00;
pin_clearance = 0.30;        // diametral allowance in the print
relief_od = 9.40;
relief_depth = 6.40;         // below the ring's outside face
seat_height = 16.00;         // from the bench, unrelated to live idler jig heights
pocket_depth = 0.60;         // leaves 0.4 mm of the ring visible
base_od = 28.00;
$fn = 128;
pin = (pin_od + pin_clearance)/2;
well = relief_od/2;
rim = (flange_od + flange_clearance)/2;
base = base_od/2;
seat = seat_height;
top = seat + pocket_depth;
floor_z = seat - relief_depth;
assert(pocket_depth >= 0.4 && pocket_depth < flange_thickness);
assert(floor_z > 5 && pin + 0.6 < well);
assert(well + 1.2 < flange_od/2 && rim + 2 < base - 0.8);
assert(relief_depth > 0.8 && seat > 8);
profile = [
  [pin + 0.4, 0],
  [base - 0.6, 0],
  [base, 0.6],
  [base, 3.4],
  [base - 0.8, 4.2],
  [base - 0.8, seat - 5.0],
  [rim + 2.0, seat - 0.6],
  [rim + 2.0, top],
  [rim + 0.2, top],
  [rim, top - 0.2],
  [rim, seat],
  [well, seat],
  [well, floor_z],
  [pin + 0.6, floor_z],
  [pin, floor_z - 0.6],
  [pin, 0.4]
];
rotate_extrude(convexity=8) polygon(points=profile);
