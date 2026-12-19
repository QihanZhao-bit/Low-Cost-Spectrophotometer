// ST1 lensless spectrophotometer V15.1 | Cuvette cap
// Drawing M-01 | Build plate 2 | Dimensions in mm
// 2026-12-18: Standalone part extracted from V15.1-Direct.scad.
// CERN-OHL-P-2.0 | See LICENSE-HARDWARE.txt in the project root.
// F5 previews the part. F6 renders it for STL export.

// Initial view only. The export remains in its print orientation.
$vpt = [0, 0, 10.5];
$vpr = [47, 0, 22];
$vpd = 118;

$fn=48; eps=0.02;
cell=11.90;
cell_play=0.25;
slot=cell+2*cell_play;
well_x=slot+5;
well_y=well_x;

module blk(x,y,z,a,b,c){translate([x,y,z]) cube([a,b,c]);}
module sample_cap(){
    a=well_x+0.9; b=well_y+0.9;
    difference(){
        blk(-a/2-2.5,-b/2-2.5,0,a+5,b+5,21);
        blk(-a/2,-b/2,-eps,a,b,18.5+eps);
    }
}

// Print orientation, with the bed at Z = 0.
translate([0,0,21]) rotate([180,0,0]) sample_cap();
