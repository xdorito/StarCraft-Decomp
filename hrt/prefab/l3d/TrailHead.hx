// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.TrailHead {
  var firstPoint: other;
  var totalLength: Float;
  var numPoints: Int;
  var generation: Int;
  var nextTrail: other;
  var x: Float;
  var y: Float;
  var z: Float;
  var cooldown: Float;

  static function __constructor__(_: other) {
    this.cooldown = 0;
    this.z = 0;
    this.y = 0;
    this.x = 0;
    this.nextTrail = null;
    this.generation = 0;
    this.numPoints = 0;
    this.totalLength = 0;
    this.firstPoint = null;
  }
}

