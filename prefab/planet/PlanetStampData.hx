// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.PlanetStampData {
  var col: h3d.col.Sphere;
  var invMat: h3d.MatrixImpl;
  var height: hxd.Pixels;
  var mask: hxd.Pixels;
  var resmask: hxd.Pixels;

  static function __constructor__(s: prefab.planet.PlanetStampData, radius: other, _: Float) {
    var phi = s.longitude * 3.141592653589793 * 2;
    var theta = s.latitude * 3.141592653589793;
    var dir = new h3d.VectorImpl@664(3.141592653589793 * [missing expr], [missing expr] * [missing expr], [missing expr]);
    // lookAtX@28084
    // getInverse@4173
    this.invMat = lookAtX(dir, null, null).getInverse(null);
    this.col = new h3d.col.Sphere@953(null, null, null, null);
  }
}

