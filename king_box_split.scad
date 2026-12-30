// King Series two-piece enclosure, dimensions mm.
// Front y=0 (70 mm high), rear y=180 (120 mm high).
// Prints as separate body and inclined button panel.
$fn=72;
W=250; D=180; front_h=70; rear_h=120; wall=3; corner=5;
button_d=30; panel_t=3;
function roof(y)=front_h+(rear_h-front_h)*y/D;
module wedge(x0,x1,y0,y1,zbottom,offset){
 polyhedron(points=[
 [x0,y0,zbottom],[x1,y0,zbottom],[x1,y1,zbottom],[x0,y1,zbottom],
 [x0,y0,roof(y0)+offset],[x1,y0,roof(y0)+offset],
 [x1,y1,roof(y1)+offset],[x0,y1,roof(y1)+offset]],
 faces=[[0,3,2,1],[4,5,6,7],[0,1,5,4],[1,2,6,5],[2,3,7,6],[3,0,4,7]]);
}
module outline(){ hull() for(x=[corner,W-corner],y=[corner,D-corner]) translate([x,y]) circle(r=corner); }
module outer_clip(){ linear_extrude(height=130) outline(); }
mounts=[[9,9],[241,9],[9,171],[241,171]];
module body(){
 difference(){
  union(){
   // Continuous walls with fully open top and bottom.
   difference(){
    intersection(){ wedge(0,W,0,D,0,-panel_t); outer_clip(); }
    wedge(wall,W-wall,wall,D-wall,-1,6);
   }
   // Four solid corner pillars for M3 self-tapping pilot holes.
   for(p=mounts)
    intersection(){
     translate([p[0]-8,p[1]-8,0]) cube([16,16,130]);
     wedge(0,W,0,D,0,-panel_t);
     outer_clip();
    }
  }
  // Rear cable opening: 210mm wide, open at bottom, 30mm tall.
  translate([20,D-wall-1,-1]) cube([W-40,wall+3,31]);
  // Blind pilot holes, 2.5mm diameter, ~12mm deep.
  for(p=mounts)
   translate([p[0],p[1],roof(p[1])-panel_t-12]) cylinder(h=14,d=2.5);
 }
}
module panel(){
 difference(){
  intersection(){
   wedge(0,W,0,D,-1,0);
   outer_clip();
  }
  // Remove everything below the sloped panel underside.
  wedge(-1,W+1,-1,D+1,-2,-panel_t);
  // Button bores perpendicular to sloping top (30mm nominal diameter).
  for(p=[[45,125],[205,125],[125,45]])
   translate([p[0],p[1],roof(p[1])])
    rotate([-atan((rear_h-front_h)/D),0,0]) cylinder(h=25,d=button_d,center=true);
  // M3 clearance holes through panel, vertical to match posts.
  for(p=mounts)
   translate([p[0],p[1],roof(p[1])]) cylinder(h=20,d=3.3,center=true);
 }
}
part="body"; // "body" or "panel" or "assembly"
if(part=="body") body();
if(part=="panel") panel();
if(part=="assembly"){ color("silver") body(); color("orange") panel(); }
