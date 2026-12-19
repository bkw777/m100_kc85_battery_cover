// Battery Door for TRS-80 Model 100 and Kyotronic KC-85
// 20261217 bkw

plate_width = 66.7;    // 0.1
plate_depth = 77.6;    // 0.1
plate_height = 3;      // 0.1

tab_thickness = 1.6;   // 0.1

tab_width = 3;         // 0.1
tab_depth = 4.7;       // 0.1
tab_ext = 2.2;         // 0.1
tab_x = 27.4;          // 0.1

hook_ext_depth = 9;    // 0.1
hook_int_depth = 3;    // 0.1
hook_int_height = 2.1; // 0.1
hook_y = 26;           // 0.1

latch_width = 5.2;     // 0.1
latch_depth = 5.8;     // 0.1
latch_ext =   3.5;     // 0.1

pad_width = 3;         // 0.1
pad_depth = 4.9;       // 0.1
pad_height = 0.2;      // 0.1
pad_x = 12;            // 0.1
pad_y = 3.2;           // 0.1

grip_width = 20;       // 0.1
grip_height = 0.5;     // 0.1

e = 0.01;
$fn = 12;

module mirror_copy (v) {
 children();
 mirror(v) children();
}

module hook () {
  th = hook_int_height + tab_thickness;
  xa = hook_ext_depth - tab_thickness/2 - th;

  difference() {

    union() {
      // tip
      translate([tab_thickness/2,tab_thickness/2+hook_int_height,0])
        cylinder(h=tab_thickness,d=tab_thickness);
      hull() {
      // front
      translate([tab_thickness/2,0,0])
        cube([xa,th,tab_thickness]);
      // rear
      translate([hook_ext_depth-e,0,0])
        cube([e,e,tab_thickness]);
      }
    }

    translate([0,0,-e])
    hull() {
      translate([hook_int_depth,hook_int_height/2,0])
        cylinder(h=tab_thickness+2*e,d=hook_int_height);
      translate([0,-e,0])
        cube([hook_int_depth,hook_int_height+e,tab_thickness+2*e]);
    }

  }

}

// anti-rattle / tensioner bump
module pad () {
  r = pad_width/2;
  hull()
    mirror_copy([0,1,0])
      translate([0,pad_depth/2-r,0])
        cylinder(h=pad_height+e,r=r);
}

module latch () {
  top_depth = latch_ext + tab_thickness;
  translate([0,latch_depth-top_depth,tab_thickness])
    cube([latch_width,top_depth,tab_thickness]);
  hull(){
    // bottom
    cube([latch_width,latch_depth-latch_ext,e]);
    // top-rear
    translate([0,latch_depth-top_depth,tab_thickness*2-e])
      cube([latch_width,tab_thickness,e]);
  }
  r = (latch_ext-hook_int_height)/2;
  translate([0,latch_depth-r,r])
    rotate([0,90,0])
      cylinder(h=latch_width,r=r);
  translate([0,latch_depth-r*2,r])
    cube([latch_width,r*2,tab_thickness*2-r]);
}

difference () {

  union () {

    // plate
    cube([plate_width,plate_depth,plate_height]);

    // hooks
    translate([plate_width/2,hook_y,plate_height-e])
      mirror_copy([1,0,0])
        translate([plate_width/2,0,0])
          rotate([90,0,-90])
            hook();

    // tabs
    translate([plate_width/2,plate_depth-tab_depth+tab_ext,plate_height-e])
      mirror_copy([1,0,0])
        translate([tab_x-tab_width/2,0,0])
          cube([tab_width,tab_depth,tab_thickness]);

    // latch
    translate([plate_width/2-latch_width/2,plate_depth-latch_depth+latch_ext,plate_height-e])
      latch();

    // pads
    translate([plate_width/2,plate_depth-pad_y,plate_height-e])
      mirror_copy([1,0,0])
        translate([pad_x,0,0])
          pad();

  }

  // finger grip & direction indicator
  translate([plate_width/2,plate_depth-grip_width/2,-e])
    rotate([0,0,-90])
      cylinder(h=grip_height+e,d=grip_width,$fn=3);

}