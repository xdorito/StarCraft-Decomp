// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.TrailPoint {
  var x: Float;
  var y: Float;
  var z: Float;
  var w: Float;
  var tx: Float;
  var ty: Float;
  var tz: Float;
  var ux: Float;
  var uy: Float;
  var uz: Float;
  var color: Int;
  var speed: Float;
  var len: Float;
  var lifetime: Float;
  var sizeMultiplier: Float;
  var next: other;

  static function __constructor__(_: other) {
    this.next = null;
    this.sizeMultiplier = 1;
    this.lifetime = 0;
    this.len = 0;
    this.speed = 0;
    this.color = -1;
    this.uz = 0;
    this.uy = 0;
    this.ux = 0;
    this.tz = 0;
    this.ty = 0;
    this.tx = 0;
    this.w = 0;
    this.z = 0;
    this.y = 0;
    this.x = 0;
  }
}

