# Tulip 2.1 · 16T pulley tools

**[New donor flange hand-fit seat](Flange-seat.md)** · [Printable STL](STLs/Tulip_16T_Flange_Seat.stl) · [Bench setup](images/flange-seat.svg)

A thin donor ring was removed and reported to sit flat and slip over the tested stub by hand. Check that fit dry before considering retention. The new seat is only a hand-alignment aid.

**[Donor flange alignment fork and bench fit check](Flange-alignment.md)** · [6 mm STL](STLs/Tulip_16T_Alignment_Fork_6mm.stl) · [¼ inch STL](STLs/Tulip_16T_Alignment_Fork_1-4in.stl)

> [!WARNING]
> The hub and flange of the tested 13 mm set-screw pulley separated before the hacksaw cut was complete. Only 1.2 mm of uninterrupted stub was measured beside the teeth. The old cut plan assumes 1.6 mm of solid material there. **Do not use the cutting or 9.5 mm finishing instructions below for this pulley.** The separated flange and the new alignment gauge do not establish that a replacement ring will stay attached.

## Earlier prototype notes

[Hand hacksaw vise inserts](#hold-the-pulley-in-a-bench-vise) · [13 mm setting jigs for the 9.5 mm pulley](#set-the-pulley-on-the-3-mm-pin)

## Marking gauge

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
3. Remove the printed gauge. For a hand hacksaw, follow the [vise insert instructions](#hold-the-pulley-in-a-bench-vise). For a rotary tool, use separate metal workholding. Secure the metal part in a suitable vise or fixture without damaging the teeth or flanges. If you cannot hold it securely and keep the wheel clear of the fixture, stop. Use eye protection and a cut-off wheel rated for the material. Keep the entire wheel on the scrap side so the line remains. Follow the rotary tool manual. Never side-grind with a cut-off wheel.
4. After the metal cools, deburr and clean it. Finish by hand, checking frequently with the **1.6** fork. When the metal rim is level with the top of that jaw, measure the overall width at several points around the rim. Check that the 3 mm bore remains clear.
5. Dry-fit the first pulley on a straight pin without retaining compound. Check for wobble, free rotation and clearance to the joint, both belts and adjacent bearing stack. The original left and right assembly jigs have smaller pulley pockets. Do not force the 13 mm flange into them.

## Hold the pulley in a bench vise

[Print both vise inserts](STLs/Tulip_16T_Vise_Jaws_Pair.stl) · [Edit in OpenSCAD](CAD/Tulip_16T_Vise_Jaws.scad) · [Open the setup diagram](images/vise-setup.svg)

**Prototype for a hand hacksaw only.** These soft jaws rely on a bench vise to grip the pulley. Keep the saw clear of both the printed inserts and the metal vise. A powered cut-off wheel can catch the plastic or soften it with heat. Use separate, suitable metal workholding for a Dremel.

![Top section with the thin flange recessed on the left and the hub exposed at the right edge of the vise. The end section shows three shallow keys per half.](images/vise-setup.svg)

### Print the pair

- One STL contains two identical solids. Print at 100% in the supplied orientation with the **smaller opening on the bed**. Use a 0.4 mm nozzle, 0.20 mm layers, 5 perimeters, 5 top and bottom layers and 60% infill. No supports. Use sound, stiff material such as ASA or PLA for this room-temperature hand operation.
- Each insert measures **26 × 11 × 14 mm**. The 6.2 mm gripping section fits between the flanges. The 14.8 mm opening at the back clears the thin 13 mm flange. The nominal tooth-tip diameter is 9.68 mm for a 16T, 2 mm pitch pulley. Measure the actual part over opposite tooth tips. Check that each insert has three distinct, intact ribs and a flat outer face. Remove any first-layer flare that prevents seating.
- The split leaves about 2 mm between the two inserts. That space lets the vise apply pressure to the pulley. Never tighten until the halves meet. If your dimensions differ, edit the source and verify the fit again.

### Fit and cut one pulley

1. Remove the set screws and any shaft. Check the hub and the full depth of the tapped holes as described above. Mark the rough line with the **2.4 mm** fork, then take the gauge off. For the measured pulley, the line is **10.3 mm from the outside of the thin flange**. The inserts allow 0.7 mm of total movement along the pulley before clamping. Use the mark on the metal as the reference.
2. Bring the inserts together around the toothed section, wide recesses around the thin flange. Rotate the pulley slightly by hand so all three ribs on each side settle into tooth grooves. The thin flange should clear the pocket wall. Ensure neither flange is pinched.
3. Hold the assembly horizontally, with the pulley axis parallel to the length of the steel vise jaws. Support both flat backs fully in the vise. Set both printed front faces even with the **side end** of the steel jaws. The wide hub projects out of that end. Check for clear space below and beyond it for the blade and frame throughout the stroke.
4. Snug the vise gently. With the saw set aside, try to twist, rock and slide the pulley by hand. Check that the inserts stay square. **Stop if anything moves, the split closes, a rib rides on a tooth, either flange flexes, or the print cracks.** Correct the fit before proceeding. Extra vise pressure can damage the pulley.
5. Wear safety glasses. Use a fine metal-cutting hand hacksaw blade suitable for aluminum, such as 32 TPI. Start slowly and use light, straight strokes with the kerf entirely on the waste side toward the set-screw end. Keep hands out of the cut path and let the offcut fall clear. Stop if you see movement or the blade approaches the fixture. Never run a blade along the printed edge.
6. Leave the rough line visible. File and finish the cut face to the **9.5 mm prototype target**, checking around the rim with calipers. Clean out the bore, inspect for damage, and dry-fit one pulley before cutting more. See the [setting instructions](#set-the-pulley-on-the-3-mm-pin) below.

The STL was checked for two closed, consistently oriented solids and the nominal fit was checked against a [reference 2GT profile](https://github.com/IanSC/openscad.pulley-generator/blob/master/pulley-generator.scad). The actual pulley, print accuracy and grip under sawing loads still need a physical test. See also [vise setup](https://www.ccohs.ca/oshanswers/safety_haz/hand_tools/vises.html) and [hand saw guidance](https://www.ccohs.ca/oshanswers/safety_haz/hand_tools/handsaw.html).

## Set the pulley on the 3 mm pin

[Print the 9.5 mm pair together](STLs/Setting_Jigs/Tulip_13mm_Live_Jigs_9p5mm_Pair.stl) or print just the [left](STLs/Setting_Jigs/Individual/Left_13mm_9p5mm.stl) or [right](STLs/Setting_Jigs/Individual/Right_13mm_9p5mm.stl) jig. Both have a 13.6 mm pocket for the 13 mm flange, a 3.5 mm through-hole for the pin and an 18 mm outer diameter. The side letters follow Tulip’s left and right joints.

Print flat as supplied, pocket up, at 100% with no supports. For the 9.5 mm pair use a **0.20 mm first layer and 0.15 mm subsequent layers** without adaptive layer heights. Check on a flat surface with calipers before use.

| Setting jig | Printed height | Pin end to seat | Pin end to belt center |
| --- | ---: | ---: | ---: |
| Left | 8.00 mm | 6.35 mm | 10.80 mm |
| Right | 7.40 mm | 5.75 mm | 10.20 mm |

![Section through both jigs with the thin factory flange down and the pin against a flat surface](images/setting-jigs.svg)

The stock setting heights are nominally 5.8 mm and 5.2 mm. The stock pulley in the [Tulip manual, pages 13–16](../../../documentation/Manuals/Tulip%202.1%20Live%20Idlers%20Maunal%20v1.1.pdf) is modeled here as a symmetric 10 mm part, placing the belt center 5 mm from either end. On this prototype the belt center is 1.0 + 6.9/2 = 4.45 mm from the thin factory face. Both seats therefore rise by 0.55 mm. The face you filed stays on top, away from the seat.

### Dry fit before bonding

1. Check that the 13 mm flange sits flat and the pin slides through the jig. The 1 mm factory flange goes **down**, directly on the seat. Leave out the bearings, shims and spacer while setting the pulley. The bottom of the pin must touch the same flat work surface as the jig.
2. With the pin still unbonded, confirm the short end projects 6.35 mm on the left or 5.75 mm on the right. Transfer the assembly carefully to the joint for a dry fit. Confirm the pulley spins true, the belt tracks on center and both belts clear the printed parts throughout travel.
3. The nominal 9.5 mm pulley leaves 0.5 mm more axial space than the reference pulley. For the **installed stack only**, trial one extra 0.5 mm M3 shim on the thin-flange side if the measured end play calls for it. Keep the original spacer on the cut side. Check for binding and flange rub with the joint fastened. Confirm the shim count on the assembled joint before bonding.
4. After confirming fit, remove the bearings and all stack hardware. For a close metal-on-metal slip fit, clean and dry both surfaces. Use a small film of [LOCTITE 648](https://datasheets.tdx.henkel.com/LOCTITE-648-en_GL.pdf) on the mating area of the pin and inside the pulley bore. Twist together and seat promptly. Keep excess away from the printed jig and both bearing seats. Leave undisturbed on a flat surface for at least 24 hours at room temperature. Cure depends on the metals, clearance and temperature. Follow Henkel’s data sheet before loading.

### Original setting heights

[13 mm flange pair at stock setting heights](STLs/Setting_Jigs/Stock_Heights/Tulip_13mm_Stock_Height_Pair.stl) · Use this alternative only for a pulley whose belt center is 5.0 mm from the seated face. The printed heights are 7.4 mm left and 6.8 mm right, with 5.8 and 5.2 mm seats. Print this version at 0.20 mm throughout. Keep the two sets separate.

The jigs adapt Tulip’s [Left Live Jig](../../../STLs/LIVE%20TULIP/Tools%20%28optional%29/Left%20Live%20Jig.stl) and [Right Live Jig](../../../STLs/LIVE%20TULIP/Tools%20%28optional%29/Right%20Live%20Jig.stl). All fits in this mod are model checks pending a physical test. The FYSETC beam joint changes are independent.

Designed for kaibsora's build. Released under the [repository license](../../../LICENSE).
