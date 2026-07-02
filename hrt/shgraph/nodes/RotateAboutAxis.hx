// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$RotateAboutAxis extends hl.Class {
  var SRC: <none>;
  var _variablesInfos: haxe.ds.IntMap;

  dynamic function __constructor__() {
    this.unit = "Radian";
    // __constructor__@35741
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.RotateAboutAxis extends hrt.shgraph.Operation {
  var unit: <none>;
  static var SRC: <none>;
  static var _variablesInfos: haxe.ds.IntMap;

  static function __constructor__(_: hrt.shgraph.nodes.RotateAboutAxis) {
    this.unit = "Radian";
    // __constructor__@35741
    __constructor__(this);
  }

  function getConstValue(_: <none>): other {
    if (name == "unit") {
      if (this.unit == "Radian") {
        return 0;
      }
      return 1;
    }
    return null;
  }
}

