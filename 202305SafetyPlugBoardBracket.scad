// created by AkytharPandaaa
// encoding utf-8

use <Parts/Screw.scad>

MODEL_TOLERANCE = 0.15;
MATERIAL_TICKNESS = 4.5;
CHAMFER = .75;
$fn = $preview? 25 : 125;

module BoardMount_SafetyPlug() {
  // REFERENCE: Goobay 3m Safety Plug Extension Cable
  SCHUKO_SOCKET_WIDTH = 23;
  SCHUKO_SOCKET_DEPTH = 38;
  BOARD_THICKNESS = 20.5;
  CABLE_OD = 9;

  FULLWIDTH = MATERIAL_TICKNESS * 4 + MODEL_TOLERANCE + SCHUKO_SOCKET_WIDTH;
  FULLDEPTH = MATERIAL_TICKNESS * 4 + MODEL_TOLERANCE * 2 + BOARD_THICKNESS + SCHUKO_SOCKET_DEPTH;
  FULLHEIGHT = 30;

  difference() {
    intersection() {
      rotate([90, 0, 90])
        linear_extrude(FULLWIDTH) {
          polygon([
              [0, CHAMFER],
              [CHAMFER, 0],
              [MATERIAL_TICKNESS - CHAMFER, 0],
              [MATERIAL_TICKNESS, CHAMFER],
              [MATERIAL_TICKNESS, FULLHEIGHT - MATERIAL_TICKNESS],
              [MATERIAL_TICKNESS + MODEL_TOLERANCE + BOARD_THICKNESS, FULLHEIGHT - MATERIAL_TICKNESS],
              [MATERIAL_TICKNESS + MODEL_TOLERANCE + BOARD_THICKNESS, CHAMFER],
              [MATERIAL_TICKNESS + MODEL_TOLERANCE + BOARD_THICKNESS + CHAMFER, 0],
              [FULLDEPTH - CHAMFER, 0],
              [FULLDEPTH, CHAMFER],
              [FULLDEPTH, FULLHEIGHT - CHAMFER],
              [FULLDEPTH - CHAMFER, FULLHEIGHT],
              [CHAMFER, FULLHEIGHT],
              [0, FULLHEIGHT - CHAMFER],
            ]);
        }
      linear_extrude(FULLHEIGHT) {
        polygon([
            [0, CHAMFER],
            [CHAMFER, 0],
            [FULLWIDTH - CHAMFER, 0],
            [FULLWIDTH, CHAMFER],
            [FULLWIDTH, FULLDEPTH - CHAMFER],
            [FULLWIDTH - CHAMFER, FULLDEPTH],
            [FULLWIDTH - (MATERIAL_TICKNESS * 2 + MODEL_TOLERANCE + SCHUKO_SOCKET_WIDTH / 2 - CABLE_OD / 2) +
            CHAMFER, FULLDEPTH],
            [FULLWIDTH - MATERIAL_TICKNESS * 2 - MODEL_TOLERANCE - SCHUKO_SOCKET_WIDTH / 2 + CABLE_OD / 2,
              FULLDEPTH - CHAMFER],
            [FULLWIDTH - MATERIAL_TICKNESS * 2 - MODEL_TOLERANCE - SCHUKO_SOCKET_WIDTH / 2 + CABLE_OD / 2,
              FULLDEPTH - MATERIAL_TICKNESS * 2],
            [FULLWIDTH - MATERIAL_TICKNESS * 2, FULLDEPTH - MATERIAL_TICKNESS * 2],
            [FULLWIDTH - MATERIAL_TICKNESS * 2, FULLDEPTH - MATERIAL_TICKNESS * 2 - SCHUKO_SOCKET_DEPTH -
            MODEL_TOLERANCE],
            [MATERIAL_TICKNESS * 2, FULLDEPTH - MATERIAL_TICKNESS * 2 - SCHUKO_SOCKET_DEPTH - MODEL_TOLERANCE],
            [MATERIAL_TICKNESS * 2, FULLDEPTH - MATERIAL_TICKNESS * 2],
            [MATERIAL_TICKNESS * 2 + MODEL_TOLERANCE + SCHUKO_SOCKET_WIDTH / 2 - CABLE_OD / 2, FULLDEPTH -
              MATERIAL_TICKNESS * 2],
            [MATERIAL_TICKNESS * 2 + MODEL_TOLERANCE + SCHUKO_SOCKET_WIDTH / 2 - CABLE_OD / 2, FULLDEPTH -
            CHAMFER],
            [MATERIAL_TICKNESS * 2 + MODEL_TOLERANCE + SCHUKO_SOCKET_WIDTH / 2 - CABLE_OD / 2 - CHAMFER,
            FULLDEPTH],
            [CHAMFER, FULLDEPTH],
            [0, FULLDEPTH - CHAMFER],
          ]);
      }
      rotate([-90, 0, 0]) translate([0, -FULLHEIGHT, 0])
        linear_extrude(FULLDEPTH) {
          polygon([
              [0, CHAMFER],
              [CHAMFER, 0],
              [FULLWIDTH - CHAMFER, 0],
              [FULLWIDTH, CHAMFER],
              [FULLWIDTH, FULLHEIGHT - CHAMFER],
              [FULLWIDTH - CHAMFER, FULLHEIGHT],
              [CHAMFER, FULLHEIGHT],
              [0, FULLHEIGHT - CHAMFER],
            ]);
        }
    }
    translate([(FULLWIDTH - (5 * 2 + MODEL_TOLERANCE + SCHUKO_SOCKET_WIDTH)) / 2, FULLDEPTH -
        MATERIAL_TICKNESS * 2, FULLHEIGHT - 2.5]) rotate([90, 0, 0])
      linear_extrude(SCHUKO_SOCKET_DEPTH + MODEL_TOLERANCE) {
        polygon([
            [0, 2.5],
            [5, 0],
            [5 + MODEL_TOLERANCE + SCHUKO_SOCKET_WIDTH, 0],
            [5 * 2 + MODEL_TOLERANCE + SCHUKO_SOCKET_WIDTH, 2.5],
          ]);
      }

    translate(v = [-.1, (BOARD_THICKNESS + MATERIAL_TICKNESS * 2), -.1]) cube(size = [FULLWIDTH + .2, FULLDEPTH, FULLHEIGHT - 16 + .1], center = false);

    translate(v = [FULLWIDTH - 4.5, MATERIAL_TICKNESS + BOARD_THICKNESS, FULLHEIGHT-16/2]) rotate([90, 0, 0])  screw_with_nut_metric(16, diameter=3, square_channel = true, tolerance = .1);
    translate(v = [4.5, MATERIAL_TICKNESS + BOARD_THICKNESS, FULLHEIGHT-16/2]) rotate([90, 180, 0])  screw_with_nut_metric(16, diameter=3, square_channel = true, tolerance = .1);

    translate(v = [0, (BOARD_THICKNESS + MATERIAL_TICKNESS + 2), 14 -.1]) cube(size = [FULLWIDTH + .2, MATERIAL_TICKNESS, .1], center = false);
    translate(v = [0, (BOARD_THICKNESS + MATERIAL_TICKNESS + 2), 14 -.1]) cube(size = [FULLWIDTH + .2, .1, 16.5], center = false);
  }
}

BoardMount_SafetyPlug();
