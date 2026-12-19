// ST1 lensless spectrophotometer V15.1 | Enclosure base
// Drawing M-01 | Build plate 1 | Dimensions in mm
// 2026-12-18: Standalone part extracted from V15.1-Direct.scad.
// CERN-OHL-P-2.0 | See LICENSE-HARDWARE.txt in the project root.
// F5 previews the part. F6 renders it for STL export.

// Initial view only. The export remains in its print orientation.
$vpt = [92, 64, 21];
$vpr = [44, 0, 22];
$vpd = 570;

$fn=48; eps=0.02;
L=184; W=128; wall=3; H=42; div_y=72; seam=div_y+wall/2;
lid_t=3; play=0.32; wire_x=[50,145]; wire_w=11;
lid_pilot=2.25; lid_clear=3.05; pilot_depth=7; screw_len=8;
boss_r=3; boss_gap=.40; edge_x=3.5; edge_y=5.5;
floor_t=3;
rail_play=0.30;
ax=[80,147]; ay=[85,115];
elec_y=[wall+edge_y,div_y-edge_y];
optic_y=[div_y+wall+edge_y,W-wall-edge_y];
assert(screw_len>lid_t && screw_len-lid_t<pilot_depth);
assert(edge_x+boss_r<8 && edge_x>boss_r && boss_r-lid_pilot/2>1.5);

module blk(x,y,z,a,b,c){translate([x,y,z]) cube([a,b,c]);}
module ring(x,y,z,a,b,h,t){
    difference(){blk(x,y,z,a,b,h);blk(x+t,y+t,z-eps,a-2*t,b-2*t,h+2*eps);}
}
module bolts(){for(x=ax,y=ay) translate([x,y,0]) children();}
module lid_points(ys){
    for(x=[edge_x,L-edge_x],y=ys)translate([x,y,0])children();
}
module lid_bosses(){
    lid_points(concat(elec_y,optic_y))
        translate([0,0,floor_t-eps]) cylinder(r=boss_r,h=H-floor_t+eps);
}
module lid_pilots(){
    lid_points(concat(elec_y,optic_y)){
        translate([0,0,H-pilot_depth]) cylinder(d=lid_pilot,h=pilot_depth+eps);
        translate([0,0,H-.35]) cylinder(d1=lid_pilot,d2=lid_pilot+.70+2*eps,h=.35+eps);
    }
}
module base(){
    difference(){
        union(){
            cube([L,W,floor_t]);
            lid_bosses();
            ring(0,0,0,L,W,H,wall);
            blk(0,div_y,0,L,wall,H);
            for(x=wire_x){
                blk(x-3,div_y-7,floor_t-eps,wire_w+10,2,H-floor_t+eps);
                blk(x-3,div_y-6,floor_t-eps,2,7,H-floor_t+eps);
            }
            // Low, case-integrated datum rim. The screw heads sit underneath the box.
            ring(73-rail_play-1.8,80-rail_play-1.8,floor_t-eps,80+2*rail_play+3.6,40+2*rail_play+3.6,2.4+eps,1.8);
        }
        lid_pilots();
        for(x=wire_x) blk(x,div_y-eps,28,wire_w,wall+2*eps,H-28+eps);
        blk(-eps,14,10,wall+2*eps,32,H-10+eps);
        bolts(){
            translate([0,0,-eps]) cylinder(d=3.60,h=floor_t+2*eps);
            translate([0,0,-eps]) cylinder(d1=6.94,d2=3.60,h=1.67);
        }
    }
}

// Print orientation, with the bed at Z = 0.
base();
