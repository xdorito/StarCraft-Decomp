// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.WorldModelGeometry {
  var m: h3d.scene.WorldMaterial;
  var startVertex: Int;
  var startIndex: Int;
  var vertexCount: Int;
  var indexCount: Int;

  static function __constructor__(m: h3d.scene.WorldModelGeometry, _: h3d.scene.WorldMaterial) {
    this.m = m;
  }
}

