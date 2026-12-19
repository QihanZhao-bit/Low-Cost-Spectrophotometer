// ST1 lensless spectrophotometer V15.1 | Electronics lid
// Drawing M-02 | Build plate 2 | Dimensions in mm
// 2026-12-18: Standalone part extracted from V15.1-Direct.scad.
// CERN-OHL-P-2.0 | See LICENSE-HARDWARE.txt in the project root.
// F5 previews the part. F6 renders it for STL export.

// Initial view only. The export remains in its print orientation.
$vpt = [92, 36.625, 3.5];
$vpr = [38, 0, 22];
$vpd = 440;

$fn=48; eps=0.02;
L=184; W=128; wall=3; H=42; div_y=72; seam=div_y+wall/2;
lid_t=3; play=0.32; wire_x=[50,145]; wire_w=11;
lid_pilot=2.25; lid_clear=3.05; pilot_depth=7; screw_len=8;
boss_r=3; boss_gap=.40; edge_x=3.5; edge_y=5.5;
elec_y=[wall+edge_y,div_y-edge_y];
electronics_roof_rise=0;

module blk(x,y,z,a,b,c){translate([x,y,z]) cube([a,b,c]);}
module ring(x,y,z,a,b,h,t){
    difference(){blk(x,y,z,a,b,h);blk(x+t,y+t,z-eps,a-2*t,b-2*t,h+2*eps);}
}
module lid_points(ys){
    for(x=[edge_x,L-edge_x],y=ys)translate([x,y,0])children();
}
module lid_clearance(ys){
    lid_points(ys) translate([0,0,H-eps]) cylinder(d=lid_clear,h=lid_t+2*eps);
}
// Bypass each post with a continuous light baffle, inside the original lip boundary.
module locating_lip(y0,span,ys){
    u=wall+play;
    difference(){
        union(){
            ring(u,y0,H-4,L-2*u,span,4+eps,1.6);
            intersection(){
                blk(u,y0,H-4,L-2*u,span,4+eps);
                lid_points(ys)translate([0,0,H-4]) cylinder(r=boss_r+boss_gap+1.40,h=4+eps);
            }
        }
        lid_points(ys)translate([0,0,H-4-eps]) cylinder(r=boss_r+boss_gap,h=4+3*eps);
    }
}
module electronics_lid(){
    difference(){
        union(){
            blk(0,0,H,L,seam-.25,lid_t);
            locating_lip(wall+play,div_y-2*play-wall,elec_y);
        }
        lid_clearance(elec_y);
        blk(-eps,13,H-5,7,34,5);
        for(x=wire_x) blk(x-4,div_y-9,H-5,wire_w+13,12,5);
    }
}

// Print orientation, with the bed at Z = 0.
translate([0,seam-.25,H+electronics_roof_rise+lid_t]) rotate([180,0,0]) electronics_lid();
