// ST1 spectrophotometer V15.1 | Six printed parts
// 2026-12-18: Added a six-part preview using the standalone CAD files.
// CERN-OHL-P-2.0 | Dimensions in mm. For fabrication use CAD/ or STL/.
// Keep this file beside CAD/. Select a view here or in the Customizer.
view_mode="exploded"; // [exploded,open,closed]

use <CAD/base.scad>
use <CAD/electronics_lid.scad>
use <CAD/optical_lid.scad>
use <CAD/cuvette_cap.scad>
use <CAD/optical_mount.scad>
use <CAD/retainer.scad>

$fn=48;
spread = view_mode=="exploded";
$vpr = [53,0,18];
$vpt = spread ? [198,94,63] : [92,64,25];
$vpd = spread ? 635 : 550;

// The mount lifts from the base. The retainer slides off towards the LED leads.
color("#59768A") base();
translate([0,0,spread ? 92 : 0]){
    color("#168587") cartridge();
    color("#DE8A16") translate([spread ? -42 : 0,0,0]) retainer();
}

// Offset the lids to the right to leave the optical mount in full view.
if(view_mode!="open"){
    translate(spread ? [211,55,3] : [0,0,0]){
        color("#466689") electronics_lid();
        translate([0,spread ? 18 : 0,0]){
            color("#4B999E") optical_lid();
            color("#D36C3E") translate([96,100,spread ? 102 : 45]) sample_cap();
        }
    }
}
