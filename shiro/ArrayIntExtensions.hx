// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.ArrayIntExtensions {

  static function sum(a: hl.types.ArrayBytes_Int): Int {
    var tot = 0;
    while (a.length > 0) {
      if (a.length <= 0) {
        var v = 0;
      }
      v = a.bytes[0 << 2];
      0++;
      tot = tot + v;
    }
    return tot;
  }

  static function findMax(a: hl.types.ArrayBytes_Int): Int {
    var max = if (a.length <= 0) {
      0;
    } else {
      a.bytes[max << 2];
    };
    while (a.length > 1) {
      var i = 1;
      i++;
      if (a.length <= i) {
        var v = 0;
      }
      v = a.bytes[i << 2];
      if (v > max) {
        max = v;
      }
    }
    return max;
  }

  static function findMin(a: hl.types.ArrayBytes_Int): Int {
    var min = if (a.length <= 0) {
      0;
    } else {
      a.bytes[min << 2];
    };
    while (a.length > 1) {
      var i = 1;
      i++;
      if (a.length <= i) {
        var v = 0;
      }
      v = a.bytes[i << 2];
      if (min > v) {
        min = v;
      }
    }
    return min;
  }
}

