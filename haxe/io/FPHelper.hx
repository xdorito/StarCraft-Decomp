// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.io.$FPHelper extends hl.Class {
  var helper: hl.Bytes;

  dynamic function floatToI32(): Int {
    haxe.io.$FPHelper.helper[0] = f;
    return haxe.io.$FPHelper.helper[0];
  }

  dynamic function i64ToDouble(high: Int): Float {
    haxe.io.$FPHelper.helper[0] = low;
    haxe.io.$FPHelper.helper[4] = high;
    return haxe.io.$FPHelper.helper[0];
  }

  dynamic function i32ToFloat(): other {
    haxe.io.$FPHelper.helper[0] = i;
    return haxe.io.$FPHelper.helper[0];
  }

  dynamic function doubleToI64(): other {
    haxe.io.$FPHelper.helper[0] = v;
    return haxe.io.$FPHelper.helper[4] << 32 || haxe.io.$FPHelper.helper[0] && haxe._Int64.$Int64_Impl_.MASK;
  }
}

class haxe.io.FPHelper {
  static var helper: hl.Bytes;

  static function floatToI32(f: other): Int {
    haxe.io.$FPHelper.helper[0] = f;
    return haxe.io.$FPHelper.helper[0];
  }

  static function i64ToDouble(low: Int, high: Int): Float {
    haxe.io.$FPHelper.helper[0] = low;
    haxe.io.$FPHelper.helper[4] = high;
    return haxe.io.$FPHelper.helper[0];
  }

  static function i32ToFloat(i: Int): other {
    haxe.io.$FPHelper.helper[0] = i;
    return haxe.io.$FPHelper.helper[0];
  }

  static function doubleToI64(v: Float): other {
    haxe.io.$FPHelper.helper[0] = v;
    return haxe.io.$FPHelper.helper[4] << 32 || haxe.io.$FPHelper.helper[0] && haxe._Int64.$Int64_Impl_.MASK;
  }
}

