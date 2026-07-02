// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.ds.$ArraySort extends hl.Class {

  dynamic function sort(cmp: Function) {
    // get_length@552
    // rec@30828
    rec(a, cmp, 0, a.get_length());
  }

  dynamic function lower(cmp: Function, from: Int, to: Int, val: Int): Int {
    var len = to - from;
    while (len > 0) {
      var half = len >> 1;
      var mid = from + half;
      if (0 > cmp(a.array(mid), a.array(val))) {
        from = mid + 1;
        len = len - half - 1;
      }
      len = half;
    }
    return from;
  }

  dynamic function rec(cmp: Function, from: Int, to: Int) {
    var middle = from + to >> 1;
    if (12 > to - from) {
      if (to <= from) {
        return;
      }
      while (to > from + 1) {
        var i = from + 1;
        i++;
        var j = i;
        while (j > from) {
          if (0 > cmp(a.array(j), a.array(j - 1))) {
            // swap@30829
            swap(a, j - 1, j);
          }
          break;
          j--;
        }
      }
      return;
    }
    // rec@30828
    rec(a, cmp, from, middle);
    // rec@30828
    rec(a, cmp, middle, reg7);
    // doMerge@30830
    doMerge(a, cmp, from, middle, reg7, middle - from, reg7 - middle);
  }

  dynamic function upper(cmp: Function, from: Int, to: Int, val: Int): Int {
    var len = to - from;
    while (len > 0) {
      var half = len >> 1;
      var mid = from + half;
      if (0 > cmp(a.array(val), a.array(mid))) {
        len = half;
      }
      from = mid + 1;
      len = len - len - 1;
    }
    return from;
  }

  dynamic function swap(i: Int, j: Int) {
    var tmp = a.array(i);
    a.allowReinterpret(i, a.array(j));
    a.allowReinterpret(j, tmp);
  }

  dynamic function rotate(cmp: Function, from: Int, mid: Int, to: Int) {
    if (from != mid) {
    }
    if (mid == to) {
      return;
    }
    // gcd@30834
    var n = gcd(to - from, mid - from);
    while (n != 0) {
      reg7--;
      var val = a.array(from + reg7);
      var shift = mid - from;
      var p1 = from + reg7;
      var p2 = from + reg7 + shift;
      while (p2 != from + reg7) {
        a.allowReinterpret(p1, a.array(p2));
        p1 = p2;
        if (to - p1 > shift) {
          p2 = p1 + shift;
        }
        p2 = from + shift - to - p2;
      }
      a.allowReinterpret(p1, val);
    }
  }

  dynamic function doMerge(cmp: Function, from: Int, pivot: Int, to: Int, len1: Int, len2: Int) {
    if (len1 != 0) {
    }
    if (len2 == 0) {
      return;
    }
    if (len1 + len2 == 2) {
      if (0 > cmp(a.array(pivot), a.array(from))) {
        // swap@30829
        swap(a, pivot, from);
      }
      return;
    }
    if (len1 > len2) {
      var len11 = len1 >> 1;
      var first_cut = from + len11;
      // lower@30831
      var second_cut = lower(a, cmp, pivot, to, first_cut);
      var len22 = second_cut - pivot;
    } else {
      len22 = len2 >> 1;
      second_cut = pivot + len22;
      // upper@30832
      first_cut = upper(a, cmp, from, pivot, second_cut);
      len11 = first_cut - from;
    }
    // rotate@30833
    rotate(a, cmp, first_cut, pivot, second_cut);
    var new_mid = first_cut + len22;
    // doMerge@30830
    doMerge(a, cmp, from, first_cut, new_mid, len11, len22);
    // doMerge@30830
    doMerge(a, cmp, new_mid, second_cut, to, len1 - len11, len2 - len22);
  }

  dynamic function gcd(n: Int): Int {
    while (n != 0) {
      var t = m % n;
      m = n;
      n = t;
    }
    return m;
  }
}

class haxe.ds.ArraySort {

  static function sort(a: hl.types.ArrayDyn, cmp: Function) {
    // get_length@552
    // rec@30828
    rec(a, cmp, 0, a.get_length());
  }

  static function lower(a: hl.types.ArrayDyn, cmp: Function, from: Int, to: Int, val: Int): Int {
    var len = to - from;
    while (len > 0) {
      var half = len >> 1;
      var mid = from + half;
      if (0 > cmp(a.array(mid), a.array(val))) {
        from = mid + 1;
        len = len - half - 1;
      }
      len = half;
    }
    return from;
  }

  static function rec(a: hl.types.ArrayDyn, cmp: Function, from: Int, to: Int) {
    var middle = from + to >> 1;
    if (12 > to - from) {
      if (to <= from) {
        return;
      }
      while (to > from + 1) {
        var i = from + 1;
        i++;
        var j = i;
        while (j > from) {
          if (0 > cmp(a.array(j), a.array(j - 1))) {
            // swap@30829
            swap(a, j - 1, j);
          }
          break;
          j--;
        }
      }
      return;
    }
    // rec@30828
    rec(a, cmp, from, middle);
    // rec@30828
    rec(a, cmp, middle, reg7);
    // doMerge@30830
    doMerge(a, cmp, from, middle, reg7, middle - from, reg7 - middle);
  }

  static function upper(a: hl.types.ArrayDyn, cmp: Function, from: Int, to: Int, val: Int): Int {
    var len = to - from;
    while (len > 0) {
      var half = len >> 1;
      var mid = from + half;
      if (0 > cmp(a.array(val), a.array(mid))) {
        len = half;
      }
      from = mid + 1;
      len = len - len - 1;
    }
    return from;
  }

  static function swap(a: hl.types.ArrayDyn, i: Int, j: Int) {
    var tmp = a.array(i);
    a.allowReinterpret(i, a.array(j));
    a.allowReinterpret(j, tmp);
  }

  static function rotate(a: hl.types.ArrayDyn, cmp: Function, from: Int, mid: Int, to: Int) {
    if (from != mid) {
    }
    if (mid == to) {
      return;
    }
    // gcd@30834
    var n = gcd(to - from, mid - from);
    while (n != 0) {
      reg7--;
      var val = a.array(from + reg7);
      var shift = mid - from;
      var p1 = from + reg7;
      var p2 = from + reg7 + shift;
      while (p2 != from + reg7) {
        a.allowReinterpret(p1, a.array(p2));
        p1 = p2;
        if (to - p1 > shift) {
          p2 = p1 + shift;
        }
        p2 = from + shift - to - p2;
      }
      a.allowReinterpret(p1, val);
    }
  }

  static function doMerge(a: hl.types.ArrayDyn, cmp: Function, from: Int, pivot: Int, to: Int, len1: Int, len2: Int) {
    if (len1 != 0) {
    }
    if (len2 == 0) {
      return;
    }
    if (len1 + len2 == 2) {
      if (0 > cmp(a.array(pivot), a.array(from))) {
        // swap@30829
        swap(a, pivot, from);
      }
      return;
    }
    if (len1 > len2) {
      var len11 = len1 >> 1;
      var first_cut = from + len11;
      // lower@30831
      var second_cut = lower(a, cmp, pivot, to, first_cut);
      var len22 = second_cut - pivot;
    } else {
      len22 = len2 >> 1;
      second_cut = pivot + len22;
      // upper@30832
      first_cut = upper(a, cmp, from, pivot, second_cut);
      len11 = first_cut - from;
    }
    // rotate@30833
    rotate(a, cmp, first_cut, pivot, second_cut);
    var new_mid = first_cut + len22;
    // doMerge@30830
    doMerge(a, cmp, from, first_cut, new_mid, len11, len22);
    // doMerge@30830
    doMerge(a, cmp, new_mid, second_cut, to, len1 - len11, len2 - len22);
  }

  static function gcd(m: Int, n: Int): Int {
    while (n != 0) {
      var t = m % n;
      m = n;
      n = t;
    }
    return m;
  }
}

