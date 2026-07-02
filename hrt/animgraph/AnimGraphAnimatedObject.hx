// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.animgraph.AnimGraphAnimatedObject extends h3d.anim.AnimatedObject {
  var id: Int;
  var matrix: h3d.MatrixImpl;

  static function __constructor__(name: hrt.animgraph.AnimGraphAnimatedObject, id: <none>, _: Int) {
    // __constructor__@4895
    __constructor__(this, name);
    this.id = id;
    this.matrix = new h3d.MatrixImpl@649();
  }
}

