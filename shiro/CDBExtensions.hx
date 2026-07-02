// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.CDBExtensions {

  static function isEmpty(a: hl.types.ArrayDyn): Bool {
    // get_length@552
    if (a.get_length() == 0) {
    }
    return false;
  }

  static function last(a: hl.types.ArrayDyn): Dynamic {
    // get_length@552
    return a.array(a.get_length() - 1);
  }

  static function find(a: hl.types.ArrayDyn, f: Function): Dynamic {
    var ret = null;
    while (a.get_length() > 0) {
      // get_length@552
      reg5++;
      var v = a.array(0);
      if (f(v)) {
        ret = v;
        break;
      }
    }
    return ret;
  }

  static function exists(a: hl.types.ArrayDyn, f: Function): Bool {
    var ret = false;
    while (a.get_length() > 0) {
      // get_length@552
      reg5++;
      var v = a.array(0);
      if (f(v)) {
        ret = true;
        break;
      }
    }
    return ret;
  }

  static function findMax(a: hl.types.ArrayDyn, f: Function, filter: Function): Dynamic {
    var maxVal = $Math.NEGATIVE_INFINITY;
    var maxItem = null;
    while (a.get_length() > 0) {
      // get_length@552
      reg8++;
      var item = a.array(0);
      if (filter != null) {
        if (!filter(item)) {
          continue;
        }
      }
      var v = f(item);
      maxVal = v;
      maxItem = item;
    }
    return maxItem;
  }

  static function findMin(a: hl.types.ArrayDyn, f: Function, filter: Function): Dynamic {
    var minVal = $Math.POSITIVE_INFINITY;
    var minItem = null;
    while (a.get_length() > 0) {
      // get_length@552
      reg8++;
      var item = a.array(0);
      if (filter != null) {
        if (!filter(item)) {
          continue;
        }
      }
      var v = f(item);
      minVal = v;
      minItem = item;
    }
    return minItem;
  }

  static function findIndex(a: hl.types.ArrayDyn, f: Function): Int {
    var ret = -1;
    while (a.get_length() > 0) {
      // get_length@552
      var v = a.array(0);
      var i = 0;
      i++;
      if (f(v)) {
        ret = i;
        break;
      }
    }
    return ret;
  }

  static function has(a: hl.types.ArrayDyn, elt: Dynamic): Bool {
    // indexOf@571
    if (0 <= a.indexOf(elt, null)) {
    }
    return false;
  }

  static function sum(a: hl.types.ArrayDyn, f: Function): Dynamic {
    var tot = 0;
    while (a.get_length() > 0) {
      // get_length@552
      reg5++;
      var v = a.array(0);
      // __add__@391
      tot = tot + f(v);
    }
    return tot;
  }

  static function count(a: hl.types.ArrayDyn, f: Function): Int {
    var cnt = 0;
    while (a.get_length() > 0) {
      // get_length@552
      reg5++;
      var v = a.array(0);
      if (f(v)) {
        cnt++;
      }
    }
    return cnt;
  }

  static function random(a: hl.types.ArrayDyn, rnd: hxd.Rand): Dynamic {
    if (rnd == null) {
      // get_length@552
      // random@386
    } else {
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      // get_length@552
    }
    return a.array(rnd.seed << 16 + rnd.seed2 && 1073741823 % a.get_length());
  }
}

