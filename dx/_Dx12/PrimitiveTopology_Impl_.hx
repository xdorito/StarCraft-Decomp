// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx._Dx12.PrimitiveTopology_Impl_ {
  static var UNDEFINED: Int;
  static var POINTLIST: Int;
  static var LINELIST: Int;
  static var LINESTRIP: Int;
  static var TRIANGLELIST: Int;
  static var TRIANGLESTRIP: Int;
  static var LINELIST_ADJ: Int;
  static var LINESTRIP_ADJ: Int;
  static var TRIANGLELIST_ADJ: Int;
  static var TRIANGLESTRIP_ADJ: Int;

  static function controlPointPatchList(count: Int): Int {
    return 32 + count;
  }
}

