// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.ArrayFloatExtensions {

  static function findMax(a: hl.types.ArrayBytes_Float): Float {
    var max = if (a.length <= 0) {
      0;
    } else {
      a.bytes[0 << 3];
    };
    while (a.length > 1) {
      var i = 1;
      i++;
      if (a.length <= i) {
        var v = 0;
      }
      v = a.bytes[i << 3];
      max = v;
    }
    return max;
  }

  static function findMin(a: hl.types.ArrayBytes_Float): Float {
    var min = if (a.length <= 0) {
      0;
    } else {
      a.bytes[0 << 3];
    };
    while (a.length > 1) {
      var i = 1;
      i++;
      if (a.length <= i) {
        var v = 0;
      }
      v = a.bytes[i << 3];
      min = v;
    }
    return min;
  }

  static function sum(a: hl.types.ArrayBytes_Float): Float {
    var tot = 0;
    while (a.length > 0) {
      if (a.length <= 0) {
        var v = 0;
      }
      v = a.bytes[0 << 3];
      0++;
      tot = tot + v;
    }
    return tot;
  }
}

