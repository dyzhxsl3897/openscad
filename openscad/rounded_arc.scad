$fa = 1;
$fs = 0.4;

module rounded_arc(x, y, r, arc_angle, width, height, depth, steps, radius) {
  minkowski() {
    for (i = [0:steps - 1]) {
      a1 = i * arc_angle / steps;
      a2 = (i + 1) * arc_angle / steps;

      hull() {
        translate(
          [
            r * cos(a1),
            r * sin(a1),
            0,
          ]
        )
          rotate([0, 0, a1 + 90])
            cube([width, height, depth], center=true);

        translate(
          [
            r * cos(a2),
            r * sin(a2),
            0,
          ]
        )
          rotate([0, 0, a2 + 90])
            cube([width, height, depth], center=true);
      }
    }

    sphere(r=radius);
  }
}

rounded_arc(0, 0, 100, 90, 10, 10, 10, 50, 3);
