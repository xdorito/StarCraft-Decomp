// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $Lambda extends hl.Class {

  dynamic function count(pred: Function): Int {
    var n = 0;
    if (pred == null) {
      var _ = it.iterator();
      while (_.hasNext()) {
        _ = _.next();
        n++;
      }
    } else {
      var x = it.iterator();
      while (x.hasNext()) {
        x = x.next();
        if (pred(x)) {
          n++;
        }
      }
    }
    return n;
  }

  dynamic function find(f: Function): Dynamic {
    var v = it.iterator();
    while (v.hasNext()) {
      v = v.next();
      if (f(v)) {
        return v;
      }
    }
    return null;
  }

  dynamic function array(): hl.types.ArrayDyn {
    var a = new hl.types.ArrayDyn@122();
    var i = it.iterator();
    while (i.hasNext()) {
      i = i.next();
      // push@559
    }
    return a;
  }

  dynamic function fold(f: Function, first: Dynamic): Dynamic {
    var x = it.iterator();
    while (x.hasNext()) {
      x = x.next();
      first = f(x, first);
    }
    return first;
  }

  dynamic function has(elt: Dynamic): Bool {
    var x = it.iterator();
    while (x.hasNext()) {
      x = x.next();
      if (x == elt) {
        return true;
      }
    }
    return false;
  }

  dynamic function indexOf(v: Dynamic): Int {
    var i = 0;
    var v2 = it.iterator();
    while (v2.hasNext()) {
      v2 = v2.next();
      if (v == v2) {
        return i;
      }
      i++;
    }
    return -1;
  }

  dynamic function exists(f: Function): Bool {
    var x = it.iterator();
    while (x.hasNext()) {
      x = x.next();
      if (f(x)) {
        return true;
      }
    }
    return false;
  }
}

class Lambda {

  static function count(it: other, pred: Function): Int {
    var n = 0;
    if (pred == null) {
      var _ = it.iterator();
      while (_.hasNext()) {
        _ = _.next();
        n++;
      }
    } else {
      var x = it.iterator();
      while (x.hasNext()) {
        x = x.next();
        if (pred(x)) {
          n++;
        }
      }
    }
    return n;
  }

  static function find(it: other, f: Function): Dynamic {
    var v = it.iterator();
    while (v.hasNext()) {
      v = v.next();
      if (f(v)) {
        return v;
      }
    }
    return null;
  }

  static function array(it: other): hl.types.ArrayDyn {
    var a = new hl.types.ArrayDyn@122();
    var i = it.iterator();
    while (i.hasNext()) {
      i = i.next();
      // push@559
    }
    return a;
  }

  static function fold(it: other, f: Function, first: Dynamic): Dynamic {
    var x = it.iterator();
    while (x.hasNext()) {
      x = x.next();
      first = f(x, first);
    }
    return first;
  }

  static function has(it: other, elt: Dynamic): Bool {
    var x = it.iterator();
    while (x.hasNext()) {
      x = x.next();
      if (x == elt) {
        return true;
      }
    }
    return false;
  }

  static function indexOf(it: other, v: Dynamic): Int {
    var i = 0;
    var v2 = it.iterator();
    while (v2.hasNext()) {
      v2 = v2.next();
      if (v == v2) {
        return i;
      }
      i++;
    }
    return -1;
  }

  static function exists(it: other, f: Function): Bool {
    var x = it.iterator();
    while (x.hasNext()) {
      x = x.next();
      if (f(x)) {
        return true;
      }
    }
    return false;
  }
}

