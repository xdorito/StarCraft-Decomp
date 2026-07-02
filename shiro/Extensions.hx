// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro._Extensions.$AnyArray_Impl_ extends hl.Class {

  dynamic function fromProxy(): hl.types.ArrayDyn {
    if (a == null) {
    }
    // _hx_new@41083
    return _hx_new(a.array);
  }

  dynamic function _hx_new(): hl.types.ArrayDyn {
    return arr;
  }

  dynamic function fromProxy2(): hl.types.ArrayDyn {
    if (a == null) {
    }
    // _hx_new@41083
    return _hx_new(a.array);
  }
}

class shiro.$ArrayExtensions extends hl.Class {

  dynamic function has(elt: Dynamic): Bool {
    // indexOf@571
    if (0 <= a.indexOf(elt, null)) {
    }
    return false;
  }

  dynamic function pushUnique(elt: Dynamic) {
    // indexOf@571
    if (0 > a.indexOf(elt, null)) {
      // push@559
    }
  }

  dynamic function removeIf(f: Function) {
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

  dynamic function shuffle(rnd: hxd.Rand) {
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

  dynamic function sortDesc(field: Function) {
    while (true) {
      // get_length@552
      while (array.get_length() - 1 > 0) {
        reg7++;
        array.allowReinterpret(0, array.array(0 + 1));
        array.allowReinterpret(0 + 1, array.array(0));
      }
    }
  }

  dynamic function exists(f: Function): Bool {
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

  dynamic function append(b: hl.types.ArrayDyn) {
    while (b.get_length() > 0) {
      // get_length@552
      var v = b.array(0);
      0++;
      // push@559
    }
  }

  dynamic function findMax(f: Function, filter: Function): Dynamic {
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

  dynamic function clear() {
    // resize@561
    a.resize(0);
  }

  dynamic function sum(f: Function): Dynamic {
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

  dynamic function bubbleSort(greater: Function) {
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

  dynamic function findMin(f: Function, filter: Function): Dynamic {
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

  dynamic function find(f: Function): Dynamic {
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

  dynamic function count(f: Function): Int {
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

  dynamic function sortAsc(field: Function) {
    while (true) {
      // get_length@552
      while (array.get_length() - 1 > 0) {
        reg7++;
        array.allowReinterpret(0, array.array(0 + 1));
        array.allowReinterpret(0 + 1, array.array(0));
      }
    }
  }

  dynamic function last(): Dynamic {
    // get_length@552
    return a.array(a.get_length() - 1);
  }

  dynamic function random(rnd: hxd.Rand): Dynamic {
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

  dynamic function findIndex(f: Function): Int {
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

  dynamic function isEmpty(): Bool {
    // get_length@552
    if (a.get_length() == 0) {
    }
    return false;
  }
}

class shiro.$CDBExtensions extends hl.Class {

  dynamic function isEmpty(): Bool {
    // get_length@552
    if (a.get_length() == 0) {
    }
    return false;
  }

  dynamic function last(): Dynamic {
    // get_length@552
    return a.array(a.get_length() - 1);
  }

  dynamic function find(f: Function): Dynamic {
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

  dynamic function exists(f: Function): Bool {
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

  dynamic function findMax(f: Function, filter: Function): Dynamic {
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

  dynamic function findMin(f: Function, filter: Function): Dynamic {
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

  dynamic function findIndex(f: Function): Int {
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

  dynamic function has(elt: Dynamic): Bool {
    // indexOf@571
    if (0 <= a.indexOf(elt, null)) {
    }
    return false;
  }

  dynamic function sum(f: Function): Dynamic {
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

  dynamic function count(f: Function): Int {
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

  dynamic function random(rnd: hxd.Rand): Dynamic {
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

class shiro.$ProxyExtensions extends hl.Class {

  dynamic function count(f: Function): Int {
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

  dynamic function random(rnd: hxd.Rand): Dynamic {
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

  dynamic function removeIf(f: Function) {
    // get_length@552
    var i = a.array.get_length();
    while (i > 0) {
      reg5--;
      var v = a.array.array(reg5);
      if (f(v)) {
        // remove@570
        if (a.array.remove(v)) {
          if (a.obj != null) {
          }
        }
      }
    }
  }

  dynamic function sum(f: Function): Dynamic {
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

  dynamic function findMin(f: Function, filter: Function): Dynamic {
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

  dynamic function findIndex(f: Function): Int {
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

  dynamic function append(b: hl.types.ArrayDyn) {
    while (b.get_length() > 0) {
      // get_length@552
      var v = b.array(0);
      0++;
      // push@559
      if (a.obj != null) {
      }
    }
  }

  dynamic function has(elt: Dynamic): Bool {
    // indexOf@571
    if (0 <= a.array.indexOf(elt, null)) {
    }
    return false;
  }

  dynamic function isEmpty(): Bool {
    // get_length@552
    if (a.array.get_length() == 0) {
    }
    return false;
  }

  dynamic function find(f: Function): Dynamic {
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

  dynamic function last(): Dynamic {
    // get_length@552
    return a.array.array(a.array.get_length() - 1);
  }

  dynamic function pushUnique(elt: Dynamic) {
    // indexOf@571
    if (0 > a.array.indexOf(elt, null)) {
      // push@559
      if (a.obj != null) {
      }
    }
  }

  dynamic function exists(f: Function): Bool {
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

  dynamic function findMax(f: Function, filter: Function): Dynamic {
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

  dynamic function clear() {
    if (a == null) {
    }
    // resize@561
    a.array.resize(0);
    // mark@36019
    mark(a);
  }
}

class shiro.$Proxy2Extensions extends hl.Class {

  dynamic function removeIf(f: Function) {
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

  dynamic function pushUnique(elt: Dynamic) {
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

  dynamic function find(f: Function): Dynamic {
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

  dynamic function isEmpty(): Bool {
    // get_length@552
    if (a.array.get_length() == 0) {
    }
    return false;
  }

  dynamic function count(f: Function): Int {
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

  dynamic function sum(f: Function): Dynamic {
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

  dynamic function findIndex(f: Function): Int {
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

  dynamic function random(rnd: hxd.Rand): Dynamic {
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

  dynamic function findMax(f: Function, filter: Function): Dynamic {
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

  dynamic function clear() {
    if (a == null) {
    }
    // resize@561
    a.array.resize(0);
    // mark@21203
    mark(a);
  }

  dynamic function findMin(f: Function, filter: Function): Dynamic {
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

  dynamic function exists(f: Function): Bool {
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

  dynamic function last(): Dynamic {
    // get_length@552
    return a.array.array(a.array.get_length() - 1);
  }

  dynamic function append(b: hl.types.ArrayDyn) {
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

  dynamic function has(elt: Dynamic): Bool {
    // indexOf@571
    if (0 <= a.array.indexOf(elt, null)) {
    }
    return false;
  }
}

class shiro.$ReadOnlyArrayExtensions extends hl.Class {

  dynamic function find(f: Function): Dynamic {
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

  dynamic function random(rnd: hxd.Rand): Dynamic {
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

  dynamic function count(f: Function): Int {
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

  dynamic function sum(f: Function): Dynamic {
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

  dynamic function has(elt: Dynamic): Bool {
    // indexOf@571
    if (0 <= a.indexOf(elt, null)) {
    }
    return false;
  }

  dynamic function isEmpty(): Bool {
    // get_length@552
    if (a.get_length() == 0) {
    }
    return false;
  }

  dynamic function findMin(f: Function, filter: Function): Dynamic {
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

  dynamic function exists(f: Function): Bool {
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

  dynamic function findIndex(f: Function): Int {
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

  dynamic function last(): Dynamic {
    // get_length@552
    return a.array(a.get_length() - 1);
  }

  dynamic function findMax(f: Function, filter: Function): Dynamic {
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
}

class shiro.$ArrayFloatExtensions extends hl.Class {

  dynamic function findMax(): Float {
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

  dynamic function findMin(): Float {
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

  dynamic function sum(): Float {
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

class shiro.$ArrayIntExtensions extends hl.Class {

  dynamic function sum(): Int {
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

  dynamic function findMax(): Int {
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

  dynamic function findMin(): Int {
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

