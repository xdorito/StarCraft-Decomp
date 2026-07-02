// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.WorldElement {
  var model: h3d.scene.WorldModel;
  var transform: h3d.MatrixImpl;
  var optimized: Bool;

  static function __constructor__(model: h3d.scene.WorldElement, mat: h3d.scene.WorldModel, optimized: h3d.MatrixImpl, _: Bool) {
    this.model = model;
    this.transform = mat;
    this.optimized = optimized;
  }
}

