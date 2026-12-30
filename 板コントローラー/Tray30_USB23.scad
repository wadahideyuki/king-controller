part="flat"; // flat, feet, lid, test
button_d=30; // clearance in enclosure only
button_x=109;
button_y=67;
foot_h=5;
foot_d=15;
module feet(){
 for(x=[7.5,167.5], y=[7.5,92.5])
 translate([x,y,0]) cylinder(h=foot_h,d=foot_d);
}
gyro_width=2.5; // 2.5 or 3
pico_d=2.2;
lid_pilot=2.5;
usb_center=45;
usb_width=28;
usb_open_h=18;
H=50;
$fn=64;
module outline(inset,h){
 translate([5,5,0]) linear_extrude(height=h) offset(r=5-inset) square([130,80]);
}
module corners(){
 for(x=[5.5,134.5],y=[5.5,84.5]) translate([x,y,0]) children();
}
module pico(){
 for(x=[5.4,63.4],y=[19,71]) translate([x,y,0]) children();
}
// Rotate around the gyro board center, including both slots.
module gyro(){
 translate([109,13.5,0]) rotate([0,0,90]) translate([-109,-50,0]) for(y=[42.75,57.25]) translate([114.5,y,0]) children();
}
module body(){
 difference(){
  union(){
   difference(){
    outline(0,H);
    translate([0,0,3]) outline(2.5,H);
   }
   corners() cylinder(d=9,h=H);
   pico() cylinder(d=6,h=23);
   gyro() cylinder(d=7,h=18);
  }
  translate([button_x,86,H/2]) rotate([-90,0,0]) cylinder(h=5,d=button_d,$fn=192);
  translate([-1,usb_center-usb_width/2,-1]) cube([6,usb_width,usb_open_h+9]);
  corners() translate([0,0,H-15]) cylinder(d=lid_pilot,h=16);
  pico() translate([0,0,1]) cylinder(d=pico_d,h=23);
  gyro() hull() for(s=[-1,1])
   translate([0,s*(3.5-gyro_width)/2,1]) cylinder(d=gyro_width,h=18);
 }
}
module lid(){
 difference(){
  outline(0,3);
  corners() translate([0,0,-1]) cylinder(d=3.5,h=5);
 }
}


translate([0,140,0]) rotate([0,0,-90]){
 if(part=="flat") body();
 if(part=="lid") lid();
 if(part=="feet") for(x=[0,18],y=[0,18]) translate([x,y,0]) cylinder(h=foot_h,d=foot_d);
}
