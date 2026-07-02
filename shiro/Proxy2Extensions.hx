// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.Proxy2Extensions {

  static function removeIf(a: hxbit.ArrayProxyData, f: Function) {
    // get_length@552
    var i = a.array.get_length();
    while (i > 0) {
      reg5--;
      var v = a.array.array(reg5);
      if (f(v)) {
        // remove@570
        if (a.array.remove(v)) {
          if (v != null) {
            v["unbindHost"]();
          }
          if (a.obj != null) {
          }
        }
      }
    }
  }

  static function pushUnique(a: hxbit.ArrayProxyData, elt: Dynamic) {
    // indexOf@571
    if (0 > a.array.indexOf(elt, null)) {
      if (elt != null) {
        if (a == null) {
        } else {
          if (a. == null) {
            a. = a;
          }
        }
        elt["bindHost"](a, 0);
      }
      // push@559
      if (a.obj != null) {
      }
    }
  }

  static function find(a: hxbit.ArrayProxyData, f: Function): Dynamic {
    var ret = null;
    if (a == null) {
    }
    while (a.array.get_length() > 0) {
      // get_length@552
      reg5++;
      var v = a.array.array(0);
      if (f(v)) {
        ret = v;
        break;
      }
    }
    return ret;
  }

  static function isEmpty(a: hxbit.ArrayProxyData): Bool {
    // get_length@552
    if (a.array.get_length() == 0) {
    }
    return false;
  }

  static function count(a: hxbit.ArrayProxyData, f: Function): Int {
    var cnt = 0;
    if (a == null) {
    }
    while (a.array.get_length() > 0) {
      // get_length@552
      reg5++;
      var v = a.array.array(0);
      if (f(v)) {
        cnt++;
      }
    }
    return cnt;
  }

  static function sum(a: hxbit.ArrayProxyData, f: Function): Dynamic {
    var tot = 0;
    if (a == null) {
    }
    while (a.array.get_length() > 0) {
      // get_length@552
      reg5++;
      var v = a.array.array(0);
      // __add__@391
      tot = tot + f(v);
    }
    return tot;
  }

  static function findIndex(a: hxbit.ArrayProxyData, f: Function): Int {
    var ret = -1;
    if (a == null) {
    }
    while (a.array.get_length() > 0) {
      // get_length@552
      var v = a.array.array(0);
      var i = 0;
      i++;
      if (f(v)) {
        ret = i;
        break;
      }
    }
    return ret;
  }

  static function random(a: hxbit.ArrayProxyData, rnd: hxd.Rand): Dynamic {
    if (rnd == null) {
      // get_length@552
      // random@386
    } else {
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      // get_length@552
    }
    return a.array.array(rnd.seed << 16 + rnd.seed2 && 1073741823 % a.array.get_length());
  }

  static function findMax(a: hxbit.ArrayProxyData, f: Function, filter: Function): Dynamic {
    var maxVal = $Math.NEGATIVE_INFINITY;
    var maxItem = null;
    if (a == null) {
    }
    while (a.array.get_length() > 0) {
      // get_length@552
      reg8++;
      var item = a.array.array(0);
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

  static function clear(a: hxbit.ArrayProxyData) {
    if (a == null) {
    }
    // resize@561
    a.array.resize(0);
    // mark@21203
    mark(a);
  }

  static function findMin(a: hxbit.ArrayProxyData, f: Function, filter: Function): Dynamic {
    var minVal = $Math.POSITIVE_INFINITY;
    var minItem = null;
    if (a == null) {
    }
    while (a.array.get_length() > 0) {
      // get_length@552
      reg8++;
      var item = a.array.array(0);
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

  static function exists(a: hxbit.ArrayProxyData, f: Function): Bool {
    var ret = false;
    if (a == null) {
    }
    while (a.array.get_length() > 0) {
      // get_length@552
      reg5++;
      var v = a.array.array(0);
      if (f(v)) {
        ret = true;
        break;
      }
    }
    return ret;
  }

  static function last(a: hxbit.ArrayProxyData): Dynamic {
    // get_length@552
    return a.array.array(a.array.get_length() - 1);
  }

  static function append(a: hxbit.ArrayProxyData, b: hl.types.ArrayDyn) {
    while (b.get_length() > 0) {
      // get_length@552
      var v = b.array(0);
      0++;
      if (v != null) {
        if (a == null) {
        }
        if (a. == null) {
          a. = a;
        }
        v["bindHost"](a, 0);
      }
      // push@559
      if (a.obj != null) {
      }
    }
  }

  static function has(a: hxbit.ArrayProxyData, elt: Dynamic): Bool {
    // indexOf@571
    if (0 <= a.array.indexOf(elt, null)) {
    }
    return false;
  }
}

