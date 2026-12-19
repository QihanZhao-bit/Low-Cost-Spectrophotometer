// ST1 lensless spectrophotometer V15.1 | Integrated optical mount
// Drawing M-03 | Build plate 3 | Dimensions in mm
// 2026-12-18: Standalone part extracted from V15.1-Direct.scad.
// CERN-OHL-P-2.0 | See LICENSE-HARDWARE.txt in the project root.
// F5 previews the part. F6 renders it for STL export.

// Initial view only. The export remains in its print orientation.
$vpt = [40, 20, 23.5];
$vpr = [55, 0, 22];
$vpd = 265;

duct=7.90;
pitch=6.30;   // Vertical spacing between adjacent LEDs
tilt=13.15;   // Inclination of the outer LEDs, degrees
$fn=48; eps=0.02;
cell=11.90; cell_height=44.5; cell_play=0.25; slot=cell+2*cell_play;
cx=96; cy=100; floor_t=3; well_floor=4; bottom=floor_t+well_floor;
well_x=slot+5; well_y=well_x; well_top=47;
L=184; W=128; wall=3; H=42; div_y=72; seam=div_y+wall/2;
led_heights=[21-pitch,21,21+pitch]; // led850, white, led740. Heights above the cuvette seat.
white=1; led740=2;
axis=bottom+led_heights[1]; tip=cx-cell/2-0.90; lamp_rear=74;
entry=cx-well_x/2; exit_x=cx+well_x/2; mask=exit_x+duct;
pcb_x=mask+7.8; chip_x=pcb_x-1;
window_w=10.80; win_low=bottom+10; win_high=bottom+33.4;
frame=1.25; deck_z=6.6; rail_play=0.30;
ax=[80,147]; ay=[85,115];
assert(duct>=5.3 && duct<=25.3);
assert(well_x<=17.4+eps && win_high+frame<H);
assert(win_low>=bottom+10 && win_high<=bottom+40);
assert(window_w<slot && mask+10<ax[1]-4.65);
echo("Duct / cuvette outer surface to package / tray screw pitch",duct,chip_x-cx-cell/2,[ax[1]-ax[0],ay[1]-ay[0]]);

module blk(x,y,z,a,b,c){translate([x,y,z]) cube([a,b,c]);}
module rod(x,y,z,len,dia){translate([x,y,z]) rotate([0,90,0]) cylinder(d=dia,h=len);}
module bolts(){for(x=ax,y=ay) translate([x,y,0]) children();}
module deck(){
    difference(){
        union(){
            blk(73,80,3,80,40,deck_z-3);
            bolts() translate([0,0,deck_z-eps]) cylinder(d=9.3,h=9.4-deck_z+eps);
        }
        bolts(){
            translate([0,0,3-eps]) cylinder(d=3.60,h=7);
            translate([0,0,6.7]) cylinder($fn=6,d=5.90/cos(30),h=3.0);
            translate([0,0,9.08]) cylinder($fn=6,d1=5.90/cos(30),d2=6.56/cos(30),h=.33);
        }
        // Tactile identification. One, two or three recesses for the three lengths.
        for(j=[0:round((duct-5.3)/10)]) translate([92+4*j,85,deck_z-.75]) cylinder(d=2.55,h=1);
    }
}
// Compact symmetric spacing measured at lens tips. Angled axes separate backwards.
nose=[5.55,5.55,5.15]; relief=[6.40,6.45,6.10];
front=[7.70,7.65,3.90]; flange=[1.0,1.0,.4];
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
module lamp_void(i){
    lamp_axis(i){
        translate([0,0,-26]) cylinder(d=relief[i],h=26-front[i]);
        translate([0,0,-front[i]-eps]) cylinder(d=nose[i],h=front[i]+1.2);
        // TO-18 indexing ear is 45 degrees from the lead row, not inline.
        // Mirrored keyways let either presentation be checked with pins horizontal.
    }
    // Limit only the far corner of the keyway under the roof at the rear face.
    if(i==led740) intersection(){
        lamp_axis(i) for(a=[45,135]) rotate([0,0,a])
            translate([-.85,1.95,-26]) cube([1.70,2.48,26-front[i]]);
        blk(60,cy-7,0,32,14,41.70-.62);
    }
    entry_pass(i);
    // Clearance over the FULL translation, including the approach of angled stops.
    for(sign=sides(i)) hull(){
        keeper(i,sign,.28);
        translate([-15,0,0]) keeper(i,sign,.28);
    }
}
module clamp_holes(x,len,dia){
    for(y=[cy-9.6,cy+9.6]) rod(x,y,axis,len,dia);
}
// Rounded rectangular clear windows on BOTH faces, measured at the well wall.
module window(x,len,extra=0){
    rr=2.25;
    hull() for(u=[-1,1],z=[win_low+rr,win_high-rr])
        rod(x,cy+u*(window_w/2-rr),z,len,2*(rr+extra));
}
// V10 straight 12.40 mm well. Keep the insertion chamfer and finger cut-out.
module source_and_well(trial=false){rigid_well(trial);}
module rigid_well(trial=false){
    difference(){
        union(){
            blk(entry,cy-well_y/2,deck_z-.1,well_x,well_y,3+well_top-deck_z+.1);
            if(!trial){
                blk(lamp_rear,cy-7,deck_z-.1,entry-lamp_rear+.3,14,41.70-deck_z+.1);
                blk(lamp_rear,cy-12.9,23.4,10,25.8,9.2);
                // Sloping ribs grow from the existing lamp body under the screw ears.
                hull(){
                    blk(74,cy-6.9,17.3,10,13.8,.1);
                    blk(74,cy-12.9,23.4,10,25.8,.1);
                }
            }
        }
        blk(cx-slot/2,cy-slot/2,bottom,slot,slot,well_top);
        hull(){
            blk(cx-slot/2,cy-slot/2,3+well_top-1,slot,slot,eps);
            blk(cx-slot/2-.8,cy-slot/2-.8,3+well_top,slot+1.6,slot+1.6,eps);
        }
        translate([cx,cy-well_y/2-1,3+well_top+.5]) rotate([-90,0,0]) cylinder(h=well_y+2,r=7.8);
        if(!trial){
            for(i=[0:2]) lamp_void(i);
            clamp_holes(73,10,2.15);
        }
        window(entry-.10,3.15);
        exit_port();
    }
}
// The V14 optical stop ends 0.45 mm before the U1 component envelope.
// The connector and the PCB support are cut as a single solid so the former
// 6.42 mm mask bore cannot leave a ridge at the mounting plane.
throat_d=7.21;
nose_x=mask+5.85;  // chip_x - 0.95
skin_wide=1.25;
skin_end=1.40;
assert(throat_d>0 && throat_d<window_w);
assert(nose_x<=pcb_x-1.50-.44);
assert(win_high+skin_wide<H);
assert(throat_d/2+skin_end<6.94-.40);
echo("Taper length, outlet diameter, chip clearance",nose_x-exit_x,throat_d,chip_x-nose_x);
// Match the exact V17-02 aperture at the inside surface of the cuvette slot.
// V17 interpolates R1.50 .. R2.30 over x = 102.14 .. 103.00.
port_r = 1.50+.80*(cell_play-.19)/(1.05-.19);
port_end = exit_x-1.0;
function port_y(u)=cy+3.90*u;
module exit_port(){
    hull() for(u=[-1,1],z=[15.5,39.5])
        rod(cx+slot/2-.10,port_y(u),z,port_end-(cx+slot/2)+.10,2*port_r);
}
module direct_loft(clear=false){
    if(clear){
        // Single inside taper to the original stop plane. The cylindrical
        // portion of the board hood is cut on the same axis, with the same facets.
        hull(){
            for(u=[-1,1],z=[15.5,39.5])
                rod(port_end-.02,port_y(u),z,.02,2*port_r);
            rod(nose_x-.012,cy,axis,.012,throat_d,$fn=120);
        }
    }else{
        // Keep the original roof height at the V12 lid. Allow for the
        // lower corners of the enlarged opening and the wider throat.
        frac=(exit_x-port_end)/(nose_x-port_end);
        wall_r=41.65-(39.5*(1-frac)+axis*frac);
        hull(){
            for(u=[-1,1],z=[15.5,39.5])
                rod(exit_x-.12,cy+3.90*u*(1-frac),z*(1-frac)+axis*frac,.12,2*wall_r);
            rod(nose_x-.012,cy,axis,.012,throat_d+2*skin_end,$fn=120);
        }
    }
}
// V15.1 | Opaque collar integral to the direct part, modelled in case coordinates.
// Distances are nominal. The last 0.35 mm belongs to the PCB, not a hard stop.
// Both Qwiic connectors stay outside the collar. All component recesses are
// blind from the sides, and accessible from the board side for axial assembly.
hood_gap=0.35;
hood_x=pcb_x-hood_gap;
hood_y=6.62;
pocket_y=5.88;
hood_top=7.30; // 1.20 mm rim beyond the larger C4 recess
hood_bottom=8.05;
assert(hood_gap>=.28 && hood_x>chip_x);
assert(hood_y-pocket_y>.72 && 6.94-hood_y>.31);
assert(pocket_y>5.08+.475+.30);
echo("Hood depth past optical stop / overlap / PCB clearance",
    hood_x-nose_x,hood_x-chip_x,hood_gap);
module board_pocket(clearance,y0,y1,z0,z1){
    blk(pcb_x-clearance,cy+y0,axis+z0,clearance+eps,y1-y0,z1-z0);
}
module direct_hood(){
    // A 45-degree underside ties the hood into the original detector support.
    // No overhanging flange below the ring and no loose printed adapter.
    back=mask+2.94;
    difference(){
        hull(){
            blk(back,cy-hood_y,axis-hood_bottom-(hood_x-back),.04,2*hood_y,
                hood_top+hood_bottom+(hood_x-back));
            blk(hood_x-.04,cy-hood_y,axis-hood_bottom,.04,2*hood_y,hood_top+hood_bottom);
        }
        // The V14 taper is subtracted once from the complete assembly.
        // Carry its final clear diameter all the way through the baffle.
        rod(nose_x-.02,cy,axis,hood_x-nose_x+.15,throat_d,$fn=120);
        // U1 below the die, R1/R2 and C1/C3/C4/C6 on the -Y side.
        board_pocket(1.95,-2.52,2.52,-6.85,-1.45);
        // C4 centres on the SparkFun STEP and PCB are at two different heights.
        board_pocket(1.48,-pocket_y,-1.99,-6.52,6.10);
        // D2 and C2/C5 on the +Y side. No side window toward the Qwiic plugs.
        board_pocket(1.55,1.90,4.55,-3.10,2.64);
        board_pocket(1.48,1.99,pocket_y,-6.52,-2.60);
    }
}
module direct_tunnel(){
    // Solid envelope with the original lower stabilising rib.
    direct_loft();
    direct_hood();
    blk(exit_x-.08,cy-3.05,deck_z-.12,duct+.16,6.1,axis-deck_z+.12);
}
// PCB coordinates are read from the component side, looking in the +X direction.
// Board right is -Y in the enclosure when the six-hole header row is at the bottom.
module pcb_frame(){translate([0,2*cy,0]) mirror([0,1,0]) children();}
module detector(){pcb_frame() detector_front();}
// AS7343 plastic mounting pilots. The lower row faces the base, below the optical axis.
pcb_pilot_lower=2.15;
pcb_pilot_upper=2.15;
module detector_front(){
    // Face the chip towards -X. The board header edge is down.
    // Standoffs and through pilot holes reproduce the bare V2 mounting pattern.
    difference(){
        union(){
            blk(mask,cy-18,deck_z-.10,3,36,39.8-deck_z+.10);
            blk(mask,cy-18,deck_z-.10,10,36,12-deck_z+.10);
            for(u=[-10.16,10.16], dz=[-10.16,10.16])
                rod(mask+3-eps,cy+u,axis+dz,4.8+eps,5.4);
            {
                // Red PWR D1 and R3 share a blind recess with a continuous perimeter.
                // The upper lip stops short of the Qwiic solder pads.
                difference(){
                    blk(mask+2.94,cy+7.55,19.80,7.80-hood_gap-2.94,5.36,4.90);
                    blk(pcb_x-1.80,cy+8.34,20.72,2.4,3.74,3.58);
                    blk(pcb_x-.65,cy+7.49,24.25,1.1,5.55,1.0);
                }
            }
        }
        for(u=[-10.16,10.16], dz=[-10.16,10.16])
            rod(mask-.1,cy+u,axis+dz,8.1,dz<0 ? pcb_pilot_lower : pcb_pilot_upper);
    }
}

module cartridge(){
    difference(){
        union(){deck(); source_and_well(); direct_tunnel(); detector();}
        direct_loft(true);
    }
}

// Print orientation, with the bed at Z = 0.
translate([-73,-80,-3]) cartridge();
