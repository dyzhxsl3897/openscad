$fa = 1;
$fs = 0.4;

radius = 3;

module line(size, radius) {
  minkowski() {
    cube(
      [
        size[0] - 2 * radius,
        size[1] - 2 * radius,
        size[2] - 2 * radius,
      ]
    );

    sphere(r=radius);
  }
}

module hanger(radius) {
  translate([118, 170, 0])
    rotate([0, 0, 135])
      minkowski() {
        cube(
          [
            55 - 2 * radius,
            76 - 2 * radius,
            10 - 2 * radius,
          ]
        );

        sphere(r=radius);
      }

  translate([34, 155, 0])
    rotate([0, -90, -45])
      minkowski() {
        cube(
          [
            98 - 2 * radius,
            76 - 2 * radius,
            10 - 2 * radius,
          ]
        );

        sphere(r=radius);
      }

  translate([118, 170, 88])
    rotate([0, 0, 135])
      minkowski() {
        cube(
          [
            55 - 2 * radius,
            76 - 2 * radius,
            10 - 2 * radius,
          ]
        );

        sphere(r=radius);
      }
}

union() {
  rotate([0, 0, 60])
    line([180, 10, 10], radius);

  translate([86, 150, 0])
    rotate([0, 0, 30])
      line([180, 10, 10], radius);

  translate([0, 0, 0])
    rotate([0, 0, 45])
      line([342, 10, 10], radius);

  hanger(radius);
}
