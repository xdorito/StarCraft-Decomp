// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.hmd._Library.FormatMap {
  var size: Int;
  var offset: Int;
  var precision: Int;
  var def: h3d.Vector4Impl;

  static function __constructor__(size: hxd.fmt.hmd._Library.FormatMap, offset: Int, def: Int, prec: h3d.Vector4Impl, _: Int) {
    this.size = size;
    this.offset = offset;
    this.precision = prec;
    this.def = def;
  }
}

