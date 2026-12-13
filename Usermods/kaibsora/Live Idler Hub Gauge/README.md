# Tulip 2.1 · 16T pulley hub marking gauge

[Print the two-ended gauge](STLs/Tulip_16T_Hub_Gauge_2p4_1p6.stl) · [OpenSCAD source](CAD/Tulip_16T_Hub_Gauge.scad) · [Full-size diagram](images/hub-gauge.svg)

This gauge marks one prototype pulley for a live XY joint. The two forks reference the inside shoulder of the wide hub. The raised edges sit 2.4 mm and 1.6 mm above their seats. Both ends work on either pulley.

**Mark by hand with the tool off. Remove the gauge before cutting.** The printed part cannot hold the work, guide a running wheel or protect against fragments.

![Top view and section showing where to seat the fork and where to mark the hub](images/hub-gauge.svg)

## Check the pulley first

These offsets assume a 16-tooth 2GT pulley with a 3 mm bore, 13 mm outside diameter, 14 mm overall length, 6.9 mm between flange faces and a 1.0 mm thin flange. The hub must form a solid shoulder next to the teeth. Remove the set screws. Stop if the cut could loosen a pressed flange or leave any part of a tapped hole in the finished rim. Check the inner end of each hole as well as its opening.

| Gauge end | Rim from the shoulder | Overall from the thin flange | From the original hub end |
| --- | ---: | ---: | ---: |
| Rough mark | 2.4 mm | 10.3 mm | 3.7 mm |
| Finish check | 1.6 mm | 9.5 mm | 4.5 mm |

The shoulder is 1.0 + 6.9 = 7.9 mm from the outside of the thin flange. The 0.8 mm between marks is stock for filing. **9.5 mm is a prototype target.** The final spacer thickness, flange clearance and belt position still need a dry fit. The width alone does not establish the belt line.

## Print and check

- Print one at 100% with the flat side down and numbers up. Use a 0.4 mm nozzle, 0.2 mm first and subsequent layers, 4 walls, 4 top and bottom layers and 25% infill. No supports. PLA or ASA works for this room-temperature marking tool.
- Check that the flat face sits without rocking. The lower slot is 10.6 mm wide and the upper slot is 13.6 mm. The internal ledge is 2.4 mm above the bed at both ends. Outside jaw heights are 4.8 mm for rough and 4.0 mm for finish.
- Check the steps with calipers before use. If a fork binds, rocks or catches the teeth, correct the print before marking. Avoid scaling the whole part to adjust fit.

## Mark one pulley

1. Hold the pulley with the wide hub up. Slide the **2.4** fork sideways around the teeth, numbers up. Pull the ledge snug against the hub-side shoulder. The thin flange stays below the gauge.
2. Use a fine marker at the top edge of the jaw. Rotate the pulley by hand while maintaining contact with the ledge. The line should meet itself. Verify 10.3 mm from the outside of the thin flange. Mark the scrap side toward the set screws.
3. Remove the printed gauge. Secure the metal part in a suitable vise or fixture without damaging the teeth or flanges. If you cannot hold it securely and keep the wheel clear of the fixture, stop. Use eye protection and a cut-off wheel rated for the material. Keep the entire wheel on the scrap side so the line remains. Follow the rotary tool manual. Never side-grind with a cut-off wheel.
4. After the metal cools, deburr and clean it. Finish by hand, checking frequently with the **1.6** fork. When the metal rim is level with the top of that jaw, measure the overall width at several points around the rim. Check that the 3 mm bore remains clear.
5. Dry-fit the first pulley on a straight pin without retaining compound. Check for wobble, free rotation and clearance to the joint, both belts and adjacent bearing stack. The original left and right assembly jigs have smaller pulley pockets. Do not force the 13 mm flange into them.

This tool only establishes the marking and checking planes. See [Tulip's live idler manual, pages 13–16](../../../documentation/Manuals/Tulip%202.1%20Live%20Idlers%20Maunal%20v1.1.pdf) for the stock assembly. The gauge is separate from the FYSETC beam joint changes.

Designed for kaibsora's build. Released under the [repository license](../../../LICENSE).
