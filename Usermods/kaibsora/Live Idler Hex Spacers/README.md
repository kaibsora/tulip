# Hex spacers for the uncut 16T live XY idler

**Dry-fit prototype for Tulip 2.1.** This fits the trial stack on paper. The running clearance and donor flange retention still need physical verification.

Use one spacer at each modified **toothed XY idler**. Print two copies of the same STL per gantry if both pulleys measure the same. Each file contains one spacer. Keep the standard parts at the other positions.

| Spacer STL | Extra metal shim at the factory flange | First layer + remaining layers |
| --- | --- | --- |
| [4.45 mm](STLs/Tulip_16T_Hex_4p45mm.stl) | 0.55 mm total for nominal alignment | 0.25 mm + 21 × 0.20 mm |
| [4.50 mm](STLs/Tulip_16T_Hex_4p50mm.stl) | 0.50 mm total, moves the belt center 0.05 mm toward the factory end | 25 layers at 0.18 mm including the first |

Both versions keep the [stock 9 mm spacer](../../../STLs/LIVE%20TULIP/%5Ba%5D_Spacer_Hex_x6.stl) end profiles, 3.2 mm bore and 7.69 mm maximum rotating diameter. Only the straight middle is shorter. Print upright as supplied, at 100% scale with supports off. Check the final Z in the slicer and measure the cooled print across its flat ends.

![Order of the additional shim, uncut pulley and short spacer](images/stack.svg)

## Fit one side before printing the rest

1. Confirm the pulley has a 3 mm bore, two thin 13 mm flanges, a 6.9 mm belt channel and an exposed hub about 8.05 mm in diameter. Measure the full length from the outside of the factory flange to the end of the bare hub. The table assumes 14.00 mm.
2. Follow the [live-idler manual](../../../documentation/Manuals/Tulip%202.1%20Live%20Idlers%20Maunal%20v1.1.pdf) for the original bearings, pin and end shims. Keep the stock shims. Put the **extra** shim against the original thin flange and the short hex spacer against the end of the exposed hub. Mirror the stack with the joint. Leave the grub screws out.
3. Check the stack unbonded with power off. Stop if the joint needs force to close, the idler binds, a flange wobbles or the belt runs against a flange. Check axial play and belt alignment on both sides.
4. With both belts tensioned, slowly move the gantry through its full travel and rotate the idler through a full turn. Check the passing belt teeth against the bare hub and the edge of the threaded hole. Stop if there is contact. Keep power off until the flange and pulley are securely retained and clearance is verified.

**Very little belt clearance.** With a nominal 1.38 mm belt the estimated gap is only 10.451 − 5.000 − 1.380 − 8.05/2 ≈ **0.046 mm**. A thicker belt, runout or assembly tolerances could consume the entire gap. Changing the spacer length cannot increase this radial clearance.

## Sizing and source

The original pulley and spacer occupy 10 + 9 = 19 mm between the stock end shims. The belt center sits 1 + 6.9/2 = 4.45 mm from the original thin flange. The 0.55 mm extra shim brings this to the stock 5 mm offset. For a different measured length, use **spacer length = 19 mm − actual pulley length − extra shim thickness**. Recheck the belt center if the flange or channel dimensions change.

Run `node shorten.mjs` in [CAD](CAD/shorten.mjs) with Node.js 18 or newer to rebuild both STLs from a checkout of this repository. Supply one length in millimeters, for example `node shorten.mjs 4.40`, to generate a different size. The script checks the original mesh identity and preserves the first and last 1.37 mm.

Adapted from Amekyras/tulip for kaibsora under the [repository license](../../../LICENSE).
