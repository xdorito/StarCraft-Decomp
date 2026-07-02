// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.anim.SmoothedObject extends h3d.anim.AnimatedObject {
  var tmpMatrix: h3d.MatrixImpl;
  var outMatrix: h3d.MatrixImpl;
  var isAnim1: Bool;
  var isAnim2: Bool;
  var def: h3d.MatrixImpl;

  static function __constructor__(name: h3d.anim.SmoothedObject, _: <none>) {
    // __constructor__@4895
    __constructor__(this, name);
    this.outMatrix = I();
  }
}

