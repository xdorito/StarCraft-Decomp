// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.PassObjects {
  var name: <none>;
  var passes: h3d.pass.PassList;
  var rendered: Bool;

  static function __constructor__(_: h3d.scene.PassObjects) {
    this.passes = new h3d.pass.PassList@908(null);
  }
}

