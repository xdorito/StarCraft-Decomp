// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.ArrayExtensions {

  static function has(a: hl.types.ArrayDyn, elt: Dynamic): Bool {
    // indexOf@571
    if (0 <= a.indexOf(elt, null)) {
    }
    return false;
  }

  static function pushUnique(a: hl.types.ArrayDyn, elt: Dynamic) {
    // indexOf@571
    if (0 > a.indexOf(elt, null)) {
      // push@559
    }
  }

  static function removeIf(a: hl.types.ArrayDyn, f: Function) {
    // get_length@552
    var i = a.get_length();
    while (i > 0) {
      reg4--;
      var v = a.array(reg4);
      if (f(v)) {
        // remove@570
      }
    }
  }

  static function shuffle(a: hl.types.ArrayDyn, rnd: hxd.Rand) {
    // get_length@552
    var len = a.get_length();
    while (len > 0) {
      var i = 0;
      i++;
      if (rnd != null) {
        rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
        rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
        var y = rnd.seed << 16 + rnd.seed2 && 1073741823 % reg5;
      }
      // random@386
      y = random(reg5);
      var tmp = a.array(i);
      a.allowReinterpret(i, a.array(y));
      a.allowReinterpret(y, tmp);
    }
  }

  static function sortDesc(array: hl.types.ArrayDyn, field: Function) {
    while (true) {
      // get_length@552
      while (array.get_length() - 1 > 0) {
        reg7++;
        array.allowReinterpret(0, array.array(0 + 1));
        array.allowReinterpret(0 + 1, array.array(0));
      }
    }
  }

  static function exists(a: hl.types.ArrayDyn, f: Function): Bool {
    var ret = false;
    while (a.get_length() > 0) {
      // get_length@552
      var v = a.array(0);
      0++;
      if (f(v)) {
        ret = true;
        break;
      }
    }
    return ret;
  }

  static function append(a: hl.types.ArrayDyn, b: hl.types.ArrayDyn) {
    while (b.get_length() > 0) {
      // get_length@552
      var v = b.array(0);
      0++;
      // push@559
    }
  }

  static function findMax(a: hl.types.ArrayDyn, f: Function, filter: Function): Dynamic {
    var maxVal = $Math.NEGATIVE_INFINITY;
    var maxItem = null;
    while (a.get_length() > 0) {
      // get_length@552
      var item = a.array(0);
      0++;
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

  static function clear(a: hl.types.ArrayDyn) {
    // resize@561
    a.resize(0);
  }

  static function sum(a: hl.types.ArrayDyn, f: Function): Dynamic {
    var tot = 0;
    while (a.get_length() > 0) {
      // get_length@552
      var v = a.array(0);
      0++;
      // __add__@391
      tot = tot + f(v);
    }
    return tot;
  }

  static function bubbleSort(a: hl.types.ArrayDyn, greater: Function) {
    var swapped = false;
    while (swapped) {
      swapped = false;
      // get_length@552
      while (a.get_length() - 1 > 0) {
        var i = 0;
        i++;
        if (greater(a.array(i), a.array(i + 1))) {
          var tmp = a.array(i);
          a.allowReinterpret(i, a.array(i + 1));
          a.allowReinterpret(i + 1, tmp);
          swapped = true;
        }
      }
    }
  }

  static function findMin(a: hl.types.ArrayDyn, f: Function, filter: Function): Dynamic {
    var minVal = $Math.POSITIVE_INFINITY;
    var minItem = null;
    while (a.get_length() > 0) {
      // get_length@552
      var item = a.array(0);
      0++;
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

  static function find(a: hl.types.ArrayDyn, f: Function): Dynamic {
    var ret = null;
    while (a.get_length() > 0) {
      // get_length@552
      var v = a.array(0);
      0++;
      if (f(v)) {
        ret = v;
        break;
      }
    }
    return ret;
  }

  static function count(a: hl.types.ArrayDyn, f: Function): Int {
    var cnt = 0;
    while (a.get_length() > 0) {
      // get_length@552
      var v = a.array(0);
      0++;
      if (f(v)) {
        cnt++;
      }
    }
    return cnt;
  }

  static function sortAsc(array: hl.types.ArrayDyn, field: Function) {
    while (true) {
      // get_length@552
      while (array.get_length() - 1 > 0) {
        reg7++;
        array.allowReinterpret(0, array.array(0 + 1));
        array.allowReinterpret(0 + 1, array.array(0));
      }
    }
  }

  static function last(a: hl.types.ArrayDyn): Dynamic {
    // get_length@552
    return a.array(a.get_length() - 1);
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

  static function isEmpty(a: hl.types.ArrayDyn): Bool {
    // get_length@552
    if (a.get_length() == 0) {
    }
    return false;
  }
}

