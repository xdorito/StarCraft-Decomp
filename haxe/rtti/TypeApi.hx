// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.rtti.TypeApi {

  static function fieldEq(f1: other, f2: other): Bool {
    if (f1.name != f2.name) {
      return false;
    }
    // typeEq@30965
    if (!typeEq(f1.type, f2.type)) {
      return false;
    }
    if (f1.isPublic != f2.isPublic) {
      return false;
    }
    if (f1.doc != f2.doc) {
      return false;
    }
    // rightsEq@30964
    if (!rightsEq(f1.get, f2.get)) {
      return false;
    }
    // rightsEq@30964
    if (!rightsEq(f1.set, f2.set)) {
      return false;
    }
    if (f1.params == null) {
    }
    if (f2.params == null) {
    }
    if (false != false) {
      return false;
    }
    if (f1.params != null) {
      // join@61
      // join@61
      if (f1.params.join(":") != f2.params.join(":")) {
        return false;
      }
    }
    return true;
  }

  static function rightsEq(r1: other, r2: other): Bool {
    if (r1 == r2) {
      return true;
    }
    if (r1.constructorIndex == 2) {
      var m1 = r1.0;
      if (r2.constructorIndex == 2) {
        var m2 = r2.0;
        if (m1 == m2) {
        }
        return false;
      }
    }
    return false;
  }

  static function leq(f: Function, l1: hl.types.ArrayDyn, l2: hl.types.ArrayDyn): Bool {
    var it = new haxe.iterators.ArrayIterator@8845(l2);
    while (l1.get_length() > 0) {
      // get_length@552
      var e1 = l1.array(0);
      0++;
      if (!it.array()) {
        return false;
      }
      var e2 = it.current();
      if (!f(e1, e2)) {
        return false;
      }
    }
    if (it.array()) {
      return false;
    }
    return true;
  }

  static function typeInfos(t: other): other {
    switch (t.constructorIndex) {
      case 0:
        // thrown@23
        throw thrown("Unexpected Package")
        var c = t.0;
        var inf = c;
      case 2:
        var e = t.0;
        inf = e;
      case 3:
        t = t.0;
        inf = t;
      case 4:
        var a = t.0;
        inf = a;
    }
    return inf;
  }

  static function typeEq(t1: other, t2: other): Bool {
    switch (t1.constructorIndex) {
      case 0:
        if (t2 == [unknown enum variant]) {
        }
        return false;
        var name = t1.0;
        var params = t1.1;
        if (t2.constructorIndex == 1) {
          var name2 = t2.0;
          var params2 = t2.1;
          if (name == name2) {
            // closure : typeEq@30965
            if ((t1: other, t2: other) -> {
              // recursive closure typeEq@30965 elided
            } == null) {
            } else {
              // closure : <none>@30966
            }
            // leq@30963
          }
          if (leq((t1: other, t2: other) -> {
            // recursive closure typeEq@30965 elided
          }.<none>, params, params2)) {
          }
          return false;
        }
      case 2:
        name = t1.0;
        params = t1.1;
        if (t2.constructorIndex == 2) {
          name2 = t2.0;
          params2 = t2.1;
          if (name == name2) {
            // closure : typeEq@30965
            if ((t1: other, t2: other) -> {
              // recursive closure typeEq@30965 elided
            } == null) {
            } else {
              // closure : <none>@30966
            }
            // leq@30963
          }
          if (leq((t1: other, t2: other) -> {
            // recursive closure typeEq@30965 elided
          }.<none>, params, params2)) {
          }
          return false;
        }
      case 3:
        name = t1.0;
        params = t1.1;
        if (t2.constructorIndex == 3) {
          name2 = t2.0;
          params2 = t2.1;
          if (name == name2) {
            // closure : typeEq@30965
            if ((t1: other, t2: other) -> {
              // recursive closure typeEq@30965 elided
            } == null) {
            } else {
              // closure : <none>@30966
            }
            // leq@30963
          }
          if (leq((t1: other, t2: other) -> {
            // recursive closure typeEq@30965 elided
          }.<none>, params, params2)) {
          }
          return false;
        }
      case 4:
        var args = t1.0;
        var ret = t1.1;
        if (t2.constructorIndex == 4) {
          var args2 = t2.0;
          var ret2 = t2.1;
          // closure : <none>@30967
          if ((a: other, b: other) -> {
            if (a.name == b.name) {
              if (a.opt == b.opt) {
                // typeEq@30965
              }
            }
            if (typeEq(a.t, b.t)) {
            }
            return false;
          } == null) {
          } else {
            // closure : <none>@30968
          }
          // leq@30963
          if (leq((a: other, b: other) -> {
            if (a.name == b.name) {
              if (a.opt == b.opt) {
                // typeEq@30965
              }
            }
            if (typeEq(a.t, b.t)) {
            }
            return false;
          }.<none>, args, args2)) {
            // typeEq@30965
          }
          if (typeEq(ret, ret2)) {
          }
          return false;
        }
      case 5:
        var fields = t1.0;
        if (t2.constructorIndex == 5) {
          var fields2 = t2.0;
          // closure : <none>@30969
          if ((a: other, b: other) -> {
            // fieldEq@30970
            return fieldEq(a, b);
          } == null) {
          } else {
            // closure : <none>@30971
          }
          // leq@30963
          return leq((a: other, b: other) -> {
            // fieldEq@30970
            return fieldEq(a, b);
          }.<none>, fields, fields2);
        }
      case 6:
        var t = t1.0;
        if (t2.constructorIndex == 6) {
          t2 = t2.0;
          if (t == null) {
          }
          if (t2 == null) {
          }
          if (false != false) {
            return false;
          }
          if (t != null) {
            // typeEq@30965
          }
          if (!typeEq(t, t2)) {
          }
          return true;
        }
      case 7:
        name = t1.0;
        params = t1.1;
        if (t2.constructorIndex == 7) {
          name2 = t2.0;
          params2 = t2.1;
          if (name == name2) {
            // closure : typeEq@30965
            if ((t1: other, t2: other) -> {
              // recursive closure typeEq@30965 elided
            } == null) {
            } else {
              // closure : <none>@30966
            }
            // leq@30963
          }
          if (leq((t1: other, t2: other) -> {
            // recursive closure typeEq@30965 elided
          }.<none>, params, params2)) {
          }
          return false;
        }
    }
    return false;
  }

  static function constructorEq(c1: other, c2: other): Bool {
    if (c1.name != c2.name) {
      return false;
    }
    if (c1.doc != c2.doc) {
      return false;
    }
    if (c1.args == null) {
    }
    if (c2.args == null) {
    }
    if (false != false) {
      return false;
    }
    if (c1.args != null) {
      // closure : <none>@30973
      if ((a: other, b: other) -> {
        if (a.name == b.name) {
          if (a.opt == b.opt) {
            // typeEq@30965
          }
        }
        if (typeEq(a.t, b.t)) {
        }
        return false;
      } == null) {
      } else {
        // closure : <none>@30974
      }
      // leq@30963
      if (!leq((a: other, b: other) -> {
        if (a.name == b.name) {
          if (a.opt == b.opt) {
            // typeEq@30965
          }
        }
        if (typeEq(a.t, b.t)) {
        }
        return false;
      }.<none>, c1.args, c2.args)) {
        return false;
      }
    }
    return true;
  }
}

