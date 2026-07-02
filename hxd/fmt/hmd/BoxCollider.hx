// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.hmd.BoxCollider extends hxd.fmt.hmd.Collider {
  var position: h3d.VectorImpl;
  var halfExtent: h3d.VectorImpl;
  var rotation: h3d.VectorImpl;

  static function __constructor__(_: hxd.fmt.hmd.BoxCollider) {
    this.type = 4;
  }
}

