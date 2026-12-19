// ST1 lensless spectrophotometer V15.1 | LED retainer
// Drawing M-03 | Build plate 3 | Dimensions in mm
// 2026-12-18: Standalone part extracted from V15.1-Direct.scad.
// CERN-OHL-P-2.0 | See LICENSE-HARDWARE.txt in the project root.
// F5 previews the part. F6 renders it for STL export.

// Initial view only. The export remains in its print orientation.
$vpt = [14.675, 12.9, 6.535];
$vpr = [43, 0, 22];
$vpd = 110;

pitch=6.30;   // Vertical spacing between adjacent LEDs
tilt=13.15;   // Inclination of the outer LEDs, degrees
$fn=48; eps=0.02;
cell=11.90; cell_height=44.5; cell_play=0.25; slot=cell+2*cell_play;
cx=96; cy=100; floor_t=3; well_floor=4; bottom=floor_t+well_floor;
led_heights=[21-pitch,21,21+pitch]; // led850, white, led740. Heights above the cuvette seat.
white=1; led740=2;
axis=bottom+led_heights[1]; tip=cx-cell/2-0.90; lamp_rear=74;
front=[7.70,7.65,3.90]; flange=[1.0,1.0,.4];

module blk(x,y,z,a,b,c){translate([x,y,z]) cube([a,b,c]);}
module rod(x,y,z,len,dia){translate([x,y,z]) rotate([0,90,0]) cylinder(d=dia,h=len);}
function lamp_angle(i)=(i-1)*tilt;
assert(led_heights[white]+bottom==axis && lamp_angle(white)==0);
module lamp_axis(i){
    a=lamp_angle(i);
    translate([tip,cy,bottom+led_heights[i]]) rotate([0,a,0]) rotate([0,90,0]) children();
}
// Local Z points from the terminals to the lens. Local Y is the 2-pin row.
// The prongs hold the flange, not the insulation. The bridge stays behind the lens.
plug_w=6.60; plug_h=3.90; // clear pair envelope in a section normal to each LED
tongue_t=1.08; tongue_w=3.10; stop_gap=.45;
function rear(i)=front[i]+flange[i];
function sides(i)=i==0?[-1]:(i==2?[1]:[-1,1]);
module entry_pass(i,openback=false){
    // The two tilted channels open towards the outside of the removable retainer.
    // This lets the single retainer slide parallel to X without snagging long pins.
    lo=-plug_h/2-((openback && i==2)?9:0);
    hi= plug_h/2+((openback && i==0)?9:0);
    lamp_axis(i) translate([lo,-plug_w/2,-34])
        cube([hi-lo,plug_w,34-rear(i)+.05]);
}
module keeper(i,side,play=0){
    distance=plug_h/2+.06;
    x0=(side==1?distance:-distance-tongue_t);
    lamp_axis(i) translate([x0-play,-tongue_w/2-play,-20])
        cube([tongue_t+2*play,tongue_w+2*play,20-rear(i)-stop_gap+play]);
}
module clamp_holes(x,len,dia){
    for(y=[cy-9.6,cy+9.6]) rod(x,y,axis,len,dia);
}
module retainer(){
    a=lamp_angle(led740);
    function throat(x)=bottom+led_heights[led740]+(tip-x)*tan(a)-plug_h/(2*cos(a));
    difference(){
        union(){
            blk(71,cy-12.9,12,3,25.8,29.35);
            intersection(){
                blk(73.92,cy-6,12,13,12,29.35);
                union() for(i=[0:2],sign=sides(i)) keeper(i,sign);
            }
        }
        for(i=[0:2]) entry_pass(i,true);
        // Move the twin socket lead-in to the sloping, open led740 slot.
        hull(){
            blk(70.97,cy-plug_w/2-.42,throat(70.97)-.42,.03,plug_w+.84,8);
            blk(71.43,cy-plug_w/2,throat(71.43),.02,plug_w,8);
        }
        clamp_holes(70,6,3.05);
    }
}

// Print orientation, with the bed at Z = 0.
translate([41.35,-87.1,-71]) rotate([0,-90,0]) retainer();
