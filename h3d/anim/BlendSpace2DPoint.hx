// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.anim.BlendSpace2DPoint {
  var x: Float;
  var y: Float;
  var animation: h3d.anim.Animation;
  var keepSync: Bool;
  var objects: hl.types.ArrayObj;

  static function __constructor__(x: h3d.anim.BlendSpace2DPoint, y: Float, animation: Float, keepSync: h3d.anim.Animation, _: other) {
    keepSync = if (keepSync == null) {
      true;
    } else {
      keepSync;
    };
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    this.x = x;
    this.y = y;
    this.animation = animation;
    this.keepSync = keepSync;
  }
}

