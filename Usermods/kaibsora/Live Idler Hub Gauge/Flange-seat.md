# Hand-fit seat for the 16T donor flange

[Print the seat](STLs/Tulip_16T_Flange_Seat.stl) · [Setup diagram](images/flange-seat.svg) · [Edit in OpenSCAD](CAD/Tulip_16T_Flange_Seat.scad)

The recovered ring was reported flat, with a surface scratch, and slipped onto the tested stub by hand. This seat holds the ring flat while a loose pin guides the pulley. The fit on a second core, the clearance between the two mating surfaces and the strength of any eventual joint are still unverified.

**For dry hand fitting only.** Keep the other pulleys intact while checking the donor. Use a free-sliding pin and clean, burr-free parts. Keep adhesive, clamps and press loads off this print. The old 9.5 mm cut plan does not apply to this design.

![Two sections of the bench fixture showing the thin ring in orange. A smooth 3 mm pin rests on the bench and the bare stub enters the clearance well.](images/flange-seat.svg)

## Print one seat

- Print as supplied with the wide foot down. Use 100% scale, a 0.4 mm nozzle, 0.20 mm layers including the first, four walls, five solid top and bottom layers and 35% infill. No supports. PLA or ASA is suitable for a cool bench.
- Verify the foot sits flat and the annular shelf is free of strings, seams and high spots. The pin must slide freely through the print and pulley separately. The ring should sit level and lift out freely. If any part binds, correct the print or stop to check the metal fit.
- The model measures 28 mm across the base and 16.6 mm tall. The 13.4 mm pocket is 0.6 mm deep, exposing 0.4 mm of a 1.0 mm ring. The center guide is 3.3 mm in diameter. A 9.4 mm diameter well extends 6.4 mm below the ring seat. Verify the actual projection fits before seating the ring.

## Check the donor first

1. Put the seat on a flat bench. Slide a clean, straight **3 × 30 mm smooth pin** through the middle until its lower end rests on the bench. Use a spare slip-fit pin if the final shaft is tight. Keep the pin and the inside of the bore free of chips.
2. Place the 13 mm ring in the pocket with its original belt-facing surface upward. Check by sight that the entire outside face is supported evenly on the annular shelf.
3. Start with the damaged donor core only if the stub has a smooth continuous path for the ring. Never drag the ring over a jagged cut or an exposed thread. Lower the bare end down the pin. Let the metal parts seat with light finger guidance. Stop if the ring catches, tips or needs pressure. The core must reach its shoulder before the end of its stub touches the bottom of the well.
4. Look all the way around for daylight between the ring and shoulder. Check for side play with the pin and fixture removed, holding the parts together by hand. The printed clearances can mask a loose or tilted fit. Do not spin a loose assembly under power.
5. Only a complete two-flange prototype can establish belt clearance. With the opposite flange present, measure the **inside gap** in at least four places around the pulley. The target is the original uniform 6.9 mm. Reject any tilt or wobble. The original metal hub, a projecting shaft stub or the donor with its other flange missing can make an overall-width reading misleading.

## What the test establishes

Two nominal 1.0 mm flanges plus a 6.9 mm gap give an **8.9 mm outside-face span**. A protruding stub adds to the overall hardware envelope. The original belt center would be 4.45 mm from either outer flange face if the two rings are equal. The 16 mm shelf height is arbitrary and must never be used as a pin-setting dimension.

The hand slip fit on this sample is inconsistent with treating the earlier 8.2 mm and 8.4 mm estimates as an exact 0.2 mm interference on these mating surfaces. Verify the free ring bore and the actual cylindrical seat independently before selecting any retention method. Caliper readings alone do not establish a precise small-bore fit.

The ring needs independent retention. This fixture cannot verify an adhesive joint or the remaining material near the set-screw hole. The measured 1.2 mm of uninterrupted stub leaves just 0.2 mm beyond the ring if the original shoulder coincides with the end of the teeth. Leave the assembly unbonded and the remaining pulleys uncut until those details are resolved. For a working machine, the [Tulip live-idler BOM](https://github.com/Amekyras/tulip#live-idler-xy-joint-bom) lists purpose-built solid pulleys.

The exported STL was checked digitally for a single closed solid, outward-facing triangles and nominal clearance. Physical jig fit and operation under belt load have not been tested.
