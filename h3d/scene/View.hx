// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.View {
  var idx: Int;
  var frustum: h3d.col.Frustum;

  static function __constructor__(idx: h3d.scene.View, _: Int) {
    this.idx = idx;
  }
}

