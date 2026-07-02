// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.SubPart {
  var indexStart: Int;
  var indexCount: Int;
  var lodIndexStart: hl.types.ArrayBytes_Int;
  var lodIndexCount: hl.types.ArrayBytes_Int;
  var matIndex: Int;

  static function __constructor__(_: h3d.scene.SubPart) {
    this.matIndex = 0;
  }
}

