# 16T donor flange alignment fork

**Use this removable gauge to check the position of a flat-ended metal pusher on the already damaged pulley.** It centers from the outer rim. The recess in the metal face is only about 0.1 mm deep, so the gauge has no printed step that needs to reproduce it.

| Measured metal tip | Print one | Identification | Through-slot |
| ---|---|---|---:|
| 6.00 mm | [Metric fork](STLs/Tulip_16T_Alignment_Fork_6mm.stl) | One edge notch | 6.40 mm |
| 6.35 mm (¼ in) | [Inch fork](STLs/Tulip_16T_Alignment_Fork_1-4in.stl) | Two edge notches | 6.75 mm |

[OpenSCAD source](CAD/Tulip_16T_Alignment_Fork.scad) · [Setup diagram](images/flange-fork.svg)

![Print and fit orientations of the removable fork](images/flange-fork.svg)

## Print and check

- Print at 100% as provided, with the shallow **wide pocket up**. Use 0.20 mm layers including the first layer, 0.4 mm nozzle, four walls and four solid layers on each face. No supports. PLA works for a room-temperature fit check.
- The printed envelope is 54.5 × 21 × 4.6 mm. The **13.4 mm** pocket has a **0.6 mm** lip. The 4 mm thick body guides a straight cylindrical tip. The slot sizes allow 0.2 mm nominal clearance per side. Confirm the two openings slide freely over the actual metal parts and that first-layer flare does not bind.
- Each STL was checked for one closed solid and side withdrawal with ideal, centered cylinders. The physical fit, method of flange attachment and feasibility of reusing the ring remain unverified.

## Bench fit check

1. Start with the damaged donor. Remove any shaft or set screws. Inspect the seam under magnification and angled light. A rolled edge, stake marks, burrs at the joint, cracking or an inseparable machined shoulder are reasons to stop. A smooth line alone cannot confirm a removable press fit.
2. With no load applied, flip the fork over. Slide the wide opening around the outside of the 13 mm thin flange. The pocket shoulder sits on the face of the rim. Check that the guide lies flat.
3. With the pulley supported independently, place the straight section of the matching metal pusher in the narrow slot. Seat the rim and pusher against their respective rounded stops. The flat end must reach the central metal around the 3 mm bore without touching the outer ring or entering the bore. Check from both sides. A tapered punch, loose stack of spacers or an unsupported pin will not provide reliable alignment.
4. Slide the fork straight back by its handle. **Remove the entire print before applying force.** If the metal parts cannot stay centered independently, stop. The fork does not align the support underneath the pulley or hold anything during a press operation.

## Limits of the experiment

The fork is a positioning gauge. It cannot act as a press die, receiver, support or reinstallation tool. Use only properly rated equipment with independent metal tooling and eye protection. Never press on the printed parts. Avoid using a bench vise as a press. If the flange construction or support is uncertain, have a machine shop inspect the donor before attempting removal.

The 2.4 mm radial rim width suggests a visible seam about 8.2 mm across. It does **not** establish the free bore of a removed ring. The 8.4 mm exposed stub is a separate measurement. Do not force a nominal 8.2 mm hole over an 8.4 mm stub. Verify flatness, bore, shoulder, concentricity and retention independently before considering reuse. The 1.2 mm of intact stub measured on the damaged core leaves only 0.2 mm beyond a 1.0 mm flange, assuming the flange seats where the teeth end.

Keep the other pulleys intact. The earlier 9.5 mm cutting target is withdrawn for this donor design. A replacement ring could change stack height and require a new dry fit. The [Tulip live-idler BOM](https://github.com/Amekyras/tulip#live-idler-xy-joint-bom) identifies the production alternative.

[Flange attachment methods](https://illinoispulleyandgear.com/pages/flanging-process) · [Arbor press safety](https://phys.washington.edu/sites/phys/files/documents/shops/arbor_press.pdf)
