// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.SwarmElement {
  var x: Float;
  var y: Float;
  var z: Float;
  var vx: Float;
  var vy: Float;
  var vz: Float;
  var prev_x: Float;
  var prev_y: Float;
  var prev_z: Float;
  var prev_vx: Float;
  var prev_vy: Float;
  var prev_vz: Float;

  static function __constructor__(_: hrt.prefab.fx.SwarmElement) {
    this.prev_vz = 0;
    this.prev_vy = 0;
    this.prev_vx = 0;
    this.prev_z = 0;
    this.prev_y = 0;
    this.prev_x = 0;
    this.vz = 0;
    this.vy = 0;
    this.vx = 0;
    this.z = 0;
    this.y = 0;
    this.x = 0;
  }
}

