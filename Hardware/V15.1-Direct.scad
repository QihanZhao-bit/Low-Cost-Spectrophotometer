// Direct comparison edition. V10 plain slot and V17-02 openings. Use use_lens=false.
// V15.1 direct, integral AS7343 shroud | drop-in optical cartridge for V12 base and covers.
// 01: one through-cut from the cuvette window through the PCB support.
// The original lamp clamp, LED mounting angles and PCB support datums are retained.
// Pair each cartridge and its own clamp. Keep white on axis.
// use_lens = false : two STL files, no lens.
// use_lens = true  : three STL files, plus 12 mm PCX, 4 mm CT, nominal f=17.
// Curved side towards cuvette. Load from back of loose carrier, slide down before lid.
// Nominal dimensions only. Confirm fit and readings on hardware before using for data.
// All dimensions mm. X is the light direction. Y is across the sample.
// All public print parts have a flat surface at Z=0. No reference hardware in the STLs.
part="section"; // [locator,locator_empty,fit_gauge,assembly,closed,section,lens_insert,cartridge,retainer,base,optical_lid,electronics_lid,sample_cap,detail,exploded,gauge,connectors]
use_lens=false;
duct=7.90;
pitch=6.30;
tilt=use_lens?7.40:13.15;
show_pcb=true;
show_lid_screws=true; // illustrative pan heads in closed preview only
$fn=48; eps=0.02;
cell=11.90; cell_height=44.5; cell_play=0.25; slot=cell+2*cell_play;
cx=96; cy=100; floor_t=3; well_floor=4; bottom=floor_t+well_floor;
well_x=slot+5; well_y=well_x; well_top=47;
L=184; W=128; wall=3; H=42; div_y=72; seam=div_y+wall/2;
upper_clearance=H-floor_t-10; electronics_roof_rise=0; // both roofs at z=45
lid_t=3; play=0.32; wire_x=[50,145]; wire_w=11;
led_heights=[21-pitch,21,21+pitch]; // led850, white, led740. Heights above the cuvette seat.
white=1; led740=2;
axis=bottom+led_heights[1]; tip=cx-cell/2-0.90; lamp_rear=74;
entry=cx-well_x/2; exit_x=cx+well_x/2; mask=exit_x+duct;
pcb_x=mask+7.8; chip_x=pcb_x-1;
window_w=use_lens?10:10.80; win_low=bottom+10; win_high=bottom+33.4;
frame=1.25; deck_z=6.6; rail_play=0.30;
ax=[80,147]; ay=[85,115];
assert(duct>=5.3 && duct<=25.3);
assert(well_x<=17.4+eps && win_high+frame<H);
assert(win_low>=bottom+10 && win_high<=bottom+40);
assert(window_w<slot && mask+10<ax[1]-4.65);
echo("Duct / cuvette outer surface to package / tray screw pitch",duct,chip_x-cx-cell/2,[ax[1]-ax[0],ay[1]-ay[0]]);
module blk(x,y,z,a,b,c){translate([x,y,z]) cube([a,b,c]);}
module ring(x,y,z,a,b,h,t){
    difference(){blk(x,y,z,a,b,h);blk(x+t,y+t,z-eps,a-2*t,b-2*t,h+2*eps);}
}
module rod(x,y,z,len,dia){translate([x,y,z]) rotate([0,90,0]) cylinder(d=dia,h=len);}
module bolts(){for(x=ax,y=ay) translate([x,y,0]) children();}
// Lid fixings, in base coordinates. Four per cover, tightened from the top.
// Same nominal pilot as the V9 PCB mounting posts. No modelled thread or nut.
lid_pilot=2.25; lid_clear=3.05; pilot_depth=7; screw_len=8;
boss_r=3; boss_gap=.40; edge_x=3.5; edge_y=5.5;
elec_y=[wall+edge_y,div_y-edge_y];
optic_y=[div_y+wall+edge_y,W-wall-edge_y];
assert(screw_len>lid_t && screw_len-lid_t<pilot_depth);
assert(edge_x+boss_r<8 && edge_x>boss_r && boss_r-lid_pilot/2>1.5);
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
module screw_example(){
    translate([0,0,H+lid_t]){
        translate([0,0,-screw_len]) cylinder(d=2.5,h=screw_len+.1);
        difference(){
            union(){
                cylinder(d=5,h=1.15);
                translate([0,0,1.14])cylinder(d1=5,d2=3.8,h=.56);
            }
            for(a=[0,90])rotate([0,0,a])blk(-1.52,-.36,.81,3.04,.72,1.15);
        }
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
// Horizontal test coupon uses the narrow, rectangular part of the path.
// Keep the V11 straight connector test unchanged, independent of lamp order.
module gauge(){
    difference(){
        blk(71,cy-6,axis-5,13.7,12,10);
        blk(70.95,cy-plug_w/2,axis-plug_h/2,13.95,plug_w,plug_h);
        hull(){
            blk(70.97,cy-plug_w/2-.42,axis-plug_h/2-.42,.03,plug_w+.84,plug_h+.84);
            blk(71.43,cy-plug_w/2,axis-plug_h/2,.02,plug_w,plug_h);
        }
    }
}
// Both 1x1 socket housings are modelled side by side. Nominal shells only.
// Connector depth is illustrative, not a claim about the user's contact geometry.
module connector_pair(i,depth=0,wide=5.08,thick=2.54,len=14.0){
    lamp_axis(i) for(side=[-1,1])
        translate([-thick/2,side*wide/4-wide/4+.015,-rear(i)-depth-len])
            cube([thick,wide/2-.03,len]);
}
module sockets(){
    for(i=[0:2]) connector_pair(i,i==white?18.8:7.5);
}
// Rounded rectangular clear windows on BOTH faces, measured at the well wall.
module window(x,len,extra=0){
    rr=2.25;
    hull() for(u=[-1,1],z=[win_low+rr,win_high-rr])
        rod(x,cy+u*(window_w/2-rr),z,len,2*(rr+extra));
}
// V10 straight 12.40 mm well. Keep the insertion chamfer and finger cut-out.
module source_and_well(trial=false){rigid_well(trial);}
module fit_gauge(){
    // Same well, window openings and nominal Z orientation as the module.
    union(){
        blk(entry,cy-12,4.5,well_x,21,2.35);
        source_and_well(true);
    }
}
module transverse_cut(with_cell=false){
    module crop(){
        intersection(){children();blk(entry-1,cy-13,0,cx+3.30-entry+1,24,56);}
    }
    color("#2C6469") crop() rigid_well(true);
    if(with_cell) color("LightBlue",.48) crop() difference(){
        cuvette(); blk(cx-5,cy-5,bottom+1.8,10,10,cell_height);
    }
}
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
        window(entry-.10,use_lens?well_x+.25:3.15);
        if(!use_lens) exit_port();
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
if(!use_lens)echo("Taper length, outlet diameter, chip clearance",nose_x-exit_x,throat_d,chip_x-nose_x);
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
if(!use_lens)echo("Hood depth past optical stop / overlap / PCB clearance",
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
// Component envelopes for V15.1 dry-fit checking only. Geometry is derived from
// the SparkFun AS7343 Qwiic PCB. Include solder pad span and nominal heights.
module direct_board_detail(){
    for(pos=[[-3.175,-4.7625],[3.175,-4.7625],[-3.175,1.27],
              [-5.08,1.27],[5.08,-4.7625],[-5.08,-4.7625]])
        blk(pcb_x-1.1,cy+pos[0]-.475,axis+pos[1]-1.225,1.10,.950,2.45);
    for(z=[3.80,-2.2225])
        blk(pcb_x-.85,cy-4.1275-1.48,axis+z-.51,.85,2.96,1.02);
    blk(pcb_x-1.5,cy-2.10,axis-6.35,1.50,4.2,3.25);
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
            if(use_lens){
                translate([mask+3-eps,cy,axis]) rotate([0,90,0]) cylinder(d1=8.0,d2=6.6,h=3.4+eps);
                rod(mask+6.36,cy,axis,.94,6.6);
            }
            if(use_lens){
                // Retain the original lens plate geometry.
                blk(mask+2.94,cy+7.55,20.98,3.21,5.22,3.20);
                for(u=[7.55,11.93]) blk(mask+6.08,cy+u,20.98,1.02,.84,3.20);
            } else {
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
        if(use_lens){
            translate([mask-.03,cy,axis]) rotate([0,90,0]) cylinder(d1=6.42,d2=3.79,h=6.46);
            // Keep the central bore 0.40 mm off the nominal 1 mm package.
            // Ring projects another 0.90 mm, wrapping the sides without loading the chip.
            hull() for(u=[-1.1,1.1],v=[-.80,.80])
                rod(mask+6.40,cy+u,axis+v,2.0,2.4);
            // U1 regulator under U2. Maintain a flat lower lip above its courtyard.
            blk(mask+5.85,cy-4,axis-5,2.4,8,2.27);
            // D2 white LED courtyard is only 2.286 mm from the optical axis.
            blk(mask+6.12,cy-5,axis-3.65,2.0,3.0,7.3);
        }
    }
}

// Reference: xout is the outer face of a seated cuvette. All lens positions are physical distances.
xout=cx+cell/2;
carrier_x=xout+3.05;
stop_x=xout+9.55;
seat_x=xout+7.08;
lens_x=xout+5.40;
lip_d=10.20;
pocket_d=12.40;
insert_t=6.25;
insert_w=16.00;
insert_h=21.0;
comm=axis-8;
lens_r=17*(1.474-1);
echo("pitch / inclination / lens version",pitch,tilt,use_lens);
assert(abs(mask-stop_x-1.10)<.001);
assert(seat_x<lens_x+lens_r-sqrt(lens_r*lens_r-pow(lip_d/2,2)));
module drop_frame(){
    // 0.30 mm front, 0.25 back and 0.30/side sliding clearances.
    difference(){
        blk(carrier_x,cy-insert_w/2,comm,insert_t,insert_w,insert_h);
        // Place flared entrance on build plate. Recess with the larger bore opens upward.
        translate([carrier_x-.05,cy,axis]) rotate([0,90,0])
            cylinder(d1=12.45,d2=lip_d,h=seat_x-carrier_x-.90);
        rod(seat_x-1.00,cy,axis,1.1,lip_d);
        rod(seat_x,cy,axis,3,pocket_d);
        // Gripping hole: closed off by the surrounding walls after insertion.
        rod(carrier_x-.1,cy,axis+10.1,insert_t+.2,3.00);
    }
}
module slide_duct(){
    // Top open. The original opaque outer lid closes above the carrier.
    difference(){
        blk(exit_x-.12,cy-10.05,deck_z-.10,duct+.24,20.10,39.8-deck_z+.10);
        blk(exit_x-.25,cy-8.30,comm,stop_x-exit_x+.25,16.60,25.00);
        translate([stop_x-.02,cy,axis]) rotate([0,90,0])
            cylinder(d1=8.95,d2=6.70,h=mask-stop_x+.21);
    }
}
module pcx_preview(){
    // Ball/plane intersection, illustrative model only.
    intersection(){
        translate([lens_x+lens_r,cy,axis]) sphere(r=lens_r,$fn=112);
        rod(lens_x,cy,axis,4,12);
    }
}
module tunnel(){if(use_lens) slide_duct(); else direct_tunnel();}
module cartridge(){
    if(use_lens){
        union(){deck();source_and_well();tunnel();detector();}
    }else{
        difference(){
            union(){deck();source_and_well();tunnel();detector();}
            direct_loft(true);
        }
    }
}
module optical_lid(){
    difference(){
        union(){
            blk(0,seam,H,L,W-seam,lid_t);
            locating_lip(div_y+wall+play,W-div_y-2*(wall+play),optic_y);
        }
        lid_clearance(optic_y);
        blk(cx-well_x/2-0.45,cy-well_y/2-0.45,H-5,well_x+0.9,well_y+0.9,10);
        for(x=wire_x) blk(x-1,div_y-1,H-5,wire_w+2,8,5);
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
module sample_cap(){
    a=well_x+0.9; b=well_y+0.9;
    difference(){
        blk(-a/2-2.5,-b/2-2.5,0,a+5,b+5,21);
        blk(-a/2,-b/2,-eps,a,b,18.5+eps);
    }
}
// Simplified hardware proxies are only used for preview and nominal checks.
module board(){
    difference(){
        blk(pcb_x,cy-12.70,axis-12.70,1.6,25.4,25.4);
        for(u=[-10.16,10.16], dz=[-10.16,10.16]) rod(pcb_x-.1,cy+u,axis+dz,2,3.1);
    }
}
module package(){d=use_lens?1:1.185;blk(pcb_x-d,cy-1.55,axis-1,d,3.1,2);}
module red(){d=use_lens?.90:1.185;blk(pcb_x-d,cy+9.36,axis-4.845,d,1.60,.80);}
module components(){pcb_frame() front_components(); if(!use_lens)direct_board_detail();}
module front_components(){
    package(); red();
    blk(pcb_x-1.1,cy-3.175-.89,axis-2.16,1.1,1.78,4.32);
    blk(pcb_x-.90,cy+8.68,axis-7.08,.90,2.96,1.46);
    for(u=[-13.1,6.94]) {
        if(use_lens) blk(pcb_x-3.8,cy+u,axis-3.4,3.8,6.16,6.8);
        else {
            // Qwiic housing is 6.00 mm tall. Additional space for solder pads at PCB.
            blk(pcb_x-3.8,cy+u,axis-3,3.8,6.16,6.0);
            blk(pcb_x-.30,cy+u,axis-3.4,.30,6.16,6.8);
        }
    }
    blk(pcb_x-1.5,cy-1.65,axis-6.35,1.5,3.3,3.25);
}
module cuvette(){blk(cx-cell/2,cy-cell/2,bottom,cell,cell,cell_height);}
module model_led(i){
    lamp_axis(i){
        translate([0,0,-rear(i)]) cylinder(d=[5.8,5.85,5.40][i],h=flange[i]);
        d=[5,5,4.7][i]; r=i==led740?.75:2.5;
        translate([0,0,-front[i]]) cylinder(d=d,h=front[i]-r);
        translate([0,0,-r]) sphere(r=r);
        if(i==led740) rotate([0,0,135]) translate([-.5,2.0,-4.3]) cube([1,2.0,.4]);
        lead=[14,25.7,13.5][i];
        for(u=[-1.27,1.27]) translate([0,u,-rear(i)-lead]) cylinder(d=i==led740?.45:.5,h=lead);
    }
}
module hardware(){
    if(use_lens){
        color("LightSteelBlue") drop_frame();
        color("Turquoise",.62) pcx_preview();
    }
    color("#333942") sockets();
    color("FireBrick") board();
    color("Gray") components();
    color("PaleTurquoise",.4) cuvette();
    for(i=[0:2]) color(["MidnightBlue","White","Silver"][i]) model_led(i);
}
module layout(lids=false,spread=false){
    color("SlateGray") base();
    translate([0,0,spread?30:0]){
        color("Teal") cartridge();
        color("Goldenrod") translate([spread?-20:0,0,0]) retainer();
        if(show_pcb) hardware();
    }
    if(lids){
        if(show_lid_screws) color("Goldenrod") lid_points(concat(elec_y,optic_y)) screw_example();
        color("LightSlateGray") optical_lid();
        color("DarkSlateGray") electronics_lid();
        color("Teal") translate([cx,cy,H+lid_t]) sample_cap();
    }
}
if(part=="assembly") layout();
if(part=="closed") layout(true);
if(part=="exploded") layout(false,true);
if(part=="detail") {cartridge(); retainer(); if(show_pcb) hardware();}
if(part=="section") difference(){
    union(){cartridge();retainer();if(show_pcb) hardware();}
    blk(0,0,-1,L,cy,90);
}
if(part=="cartridge") translate([-73,-80,-3]) cartridge();
if(part=="retainer") translate([41.35,-87.1,-71]) rotate([0,-90,0]) retainer();
if(part=="base") base();
if(part=="optical_lid") translate([0,W,H+lid_t]) rotate([180,0,0]) optical_lid();
if(part=="electronics_lid") translate([0,seam-.25,H+electronics_roof_rise+lid_t]) rotate([180,0,0]) electronics_lid();
if(part=="sample_cap") translate([0,0,21]) rotate([180,0,0]) sample_cap();
if(part=="gauge") translate([-71,-94,-23]) gauge();
if(part=="connectors") { color("Teal")cartridge(); color("Gold") retainer(); color("DimGray")sockets(); }

if(part=="fit_gauge") translate([-entry,12-cy,-4.5]) fit_gauge();
if(part=="locator") translate([-cx,-cy,-bottom]) transverse_cut(true);
if(part=="locator_empty") translate([-cx,-cy,-bottom]) transverse_cut();

if(part=="lens_insert") translate([axis+13,insert_w/2-cy,-carrier_x]) rotate([0,-90,0]) drop_frame();
