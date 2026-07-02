// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hscript.$Tools extends hl.Class {

  dynamic function expr(): other {
    return e.e;
  }

  dynamic function getKeyIterator(callb: Function): Dynamic {
    var key = null;
    var value = null;
    var it = e;
    if (it.e.constructorIndex == 6) {
      if (it.e.0 == "in") {
        var ekv = it.e.1;
        var eiter = it.e.2;
        if (ekv.e.constructorIndex == 6) {
          if (ekv.e.0 == "=>") {
            var v1 = ekv.e.1;
            var v2 = ekv.e.2;
            if (v1.e.constructorIndex == 1) {
              if (v2.e.constructorIndex == 1) {
                v2 = v2.e.0;
                v1 = v1.e.0;
                key = v1;
                value = v2;
                it = eiter;
              }
            }
          }
        }
      }
    }
    return callb(key, value, it);
  }

  dynamic function map(f: Function): other {
    switch (reg5.constructorIndex) {
      case 0:
        var edef = e.e;
      case 1:
        edef = e.e;
      case 2:
        var n = reg5.0;
        var t = reg5.1;
        e = reg5.2;
        if (e != null) {
        }
        edef = EVar(n, t, null);
      case 3:
        e = reg5.0;
        edef = EParent(f(e));
      case 4:
        var el = reg5.0;
        // alloc_array@333
        // <none>@334
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          // push@64
        }
        edef = EBlock(<none>(alloc_array([missing expr], 0)));
      case 5:
        e = reg5.0;
        var fi = reg5.1;
        edef = EField(f(e), fi);
      case 6:
        var op = reg5.0;
        var e1 = reg5.1;
        var e2 = reg5.2;
        edef = EBinop(op, f(e1), f(e2));
      case 7:
        op = reg5.0;
        var pre = reg5.1;
        e = reg5.2;
        edef = EUnop(op, pre, f(e));
      case 8:
        e = reg5.0;
        var args = reg5.1;
        // alloc_array@333
        // <none>@334
        while (args.length > 0) {
          if (args.length <= 0) {
            var a = null;
          }
          a = args.array[0];
          0++;
          // push@64
        }
        edef = ECall(f(e), <none>(alloc_array([missing expr], 0)));
      case 9:
        var c = reg5.0;
        e1 = reg5.1;
        e2 = reg5.2;
        if (e2 != null) {
        }
        edef = EIf(f(c), f(e1), null);
      case 10:
        c = reg5.0;
        e = reg5.1;
        edef = EWhile(f(c), f(e));
      case 11:
        var v = reg5.0;
        var it = reg5.1;
        e = reg5.2;
        edef = EFor(v, f(it), f(e));
      case 12:
        edef = e.e;
      case 14:
        args = reg5.0;
        e = reg5.1;
        var name = reg5.2;
        t = reg5.3;
        edef = EFunction(args, f(e), name, t);
      case 15:
        e = reg5.0;
        if (e != null) {
        }
        edef = EReturn(null);
      case 16:
        e = reg5.0;
        var i = reg5.1;
        edef = EArray(f(e), f(i));
      case 17:
        el = reg5.0;
        // alloc_array@333
        // <none>@334
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          // push@64
        }
        edef = EArrayDecl(<none>(alloc_array([missing expr], 0)));
      case 18:
        var cl = reg5.0;
        el = reg5.1;
        // alloc_array@333
        // <none>@334
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          // push@64
        }
        edef = ENew(cl, <none>(alloc_array([missing expr], 0)), null);
      case 19:
        e = reg5.0;
        edef = EThrow(f(e));
      case 20:
        e = reg5.0;
        v = reg5.1;
        t = reg5.2;
        c = reg5.3;
        edef = ETry(f(e), v, t, f(c));
      case 21:
        var fl = reg5.0;
        // alloc_array@333
        // <none>@334
        while (fl.length > 0) {
          if (fl.length <= 0) {
            fi = null;
          }
          fi = fl.array[0];
          0++;
          // push@64
        }
        edef = EObject(<none>(alloc_array([missing expr], 0)));
      case 22:
        c = reg5.0;
        e1 = reg5.1;
        e2 = reg5.2;
        edef = ETernary(f(c), f(e1), f(e2));
      case 23:
        e = reg5.0;
        var cases = reg5.1;
        var def = reg5.2;
        // alloc_array@333
        // <none>@334
        while (cases.length > 0) {
          if (cases.length <= 0) {
            c = null;
          }
          c = cases.array[0];
          0++;
          // alloc_array@333
          // <none>@334
          while (c.values.length > 0) {
            if (c.values.length <= 0) {
              v = null;
            }
            v = c.values.array[0];
            0++;
            // push@64
          }
          // push@64
        }
        if (def == null) {
        }
        edef = ESwitch(f(e), <none>(alloc_array([missing expr], 0)), f(def));
      case 24:
        c = reg5.0;
        e = reg5.1;
        edef = EDoWhile(f(c), f(e));
      case 25:
        name = reg5.0;
        args = reg5.1;
        e = reg5.2;
        if (args == null) {
        } else {
          // alloc_array@333
          // <none>@334
          while (args.length > 0) {
            if (args.length <= 0) {
              a = null;
            }
            a = args.array[0];
            0++;
            // push@64
          }
        }
        edef = EMeta(name, <none>(alloc_array([missing expr], 0)), f(e));
      case 26:
        e = reg5.0;
        t = reg5.1;
        edef = ECheckType(f(e), t);
      case 27:
        it = reg5.0;
        e = reg5.1;
        edef = EForGen(f(it), f(e));
      case 28:
        e = reg5.0;
        t = reg5.1;
        edef = ECast(f(e), t);
    }
    return {e: edef, line: e.line, origin: e.origin, pmax: e.pmax, pmin: e.pmin};
  }

  dynamic function iter(f: Function) {
    switch (e.e.constructorIndex) {
      case 0:
      case 1:
      case 2:
        e = e.e.2;
        if (e != null) {
          f(e);
        }
      case 3:
        e = e.e.0;
        f(e);
      case 4:
        var el = e.e.0;
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          f(e);
        }
      case 5:
        e = e.e.0;
        f(e);
      case 6:
        var e1 = e.e.1;
        var e2 = e.e.2;
        f(e1);
        f(e2);
      case 7:
        e = e.e.2;
        f(e);
      case 8:
        e = e.e.0;
        var args = e.e.1;
        f(e);
        while (args.length > 0) {
          if (args.length <= 0) {
            var a = null;
          }
          a = args.array[0];
          0++;
          f(a);
        }
      case 9:
        var c = e.e.0;
        e1 = e.e.1;
        e2 = e.e.2;
        f(c);
        f(e1);
        if (e2 != null) {
          f(e2);
        }
      case 10:
        c = e.e.0;
        e = e.e.1;
        f(c);
        f(e);
      case 11:
        var it = e.e.1;
        e = e.e.2;
        f(it);
        f(e);
      case 12:
      case 14:
        e = e.e.1;
        f(e);
      case 15:
        e = e.e.0;
        if (e != null) {
          f(e);
        }
      case 16:
        e = e.e.0;
        var i = e.e.1;
        f(e);
        f(i);
      case 17:
        el = e.e.0;
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          f(e);
        }
      case 18:
        el = e.e.1;
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          f(e);
        }
      case 19:
        e = e.e.0;
        f(e);
      case 20:
        e = e.e.0;
        c = e.e.3;
        f(e);
        f(c);
      case 21:
        var fl = e.e.0;
        while (fl.length > 0) {
          if (fl.length <= 0) {
            var fi = null;
          }
          fi = fl.array[0];
          0++;
          f(fi.e);
        }
      case 22:
        c = e.e.0;
        e1 = e.e.1;
        e2 = e.e.2;
        f(c);
        f(e1);
        f(e2);
      case 23:
        e = e.e.0;
        var cases = e.e.1;
        var def = e.e.2;
        f(e);
        while (cases.length > 0) {
          if (cases.length <= 0) {
            c = null;
          }
          c = cases.array[0];
          0++;
          while (c.values.length > 0) {
            if (c.values.length <= 0) {
              var v = null;
            }
            v = c.values.array[0];
            0++;
            f(v);
          }
          f(c.expr);
        }
        if (def != null) {
          f(def);
        }
      case 24:
        c = e.e.0;
        e = e.e.1;
        f(c);
        f(e);
      case 25:
        var name = e.e.0;
        args = e.e.1;
        e = e.e.2;
        if (args != null) {
          while (args.length > 0) {
            if (args.length <= 0) {
              a = null;
            }
            a = args.array[0];
            0++;
            f(a);
          }
        }
        f(e);
      case 26:
        e = e.e.0;
        f(e);
      case 27:
        it = e.e.0;
        e = e.e.1;
        f(it);
        f(e);
      case 28:
        e = e.e.0;
        f(e);
    }
  }

  dynamic function mk(p: other): other {
    return {e: e, line: p.line, origin: p.origin, pmax: p.pmax, pmin: p.pmin};
  }
}

class hscript.Tools {

  static function expr(e: other): other {
    return e.e;
  }

  static function getKeyIterator(e: other, callb: Function): Dynamic {
    var key = null;
    var value = null;
    var it = e;
    if (it.e.constructorIndex == 6) {
      if (it.e.0 == "in") {
        var ekv = it.e.1;
        var eiter = it.e.2;
        if (ekv.e.constructorIndex == 6) {
          if (ekv.e.0 == "=>") {
            var v1 = ekv.e.1;
            var v2 = ekv.e.2;
            if (v1.e.constructorIndex == 1) {
              if (v2.e.constructorIndex == 1) {
                v2 = v2.e.0;
                v1 = v1.e.0;
                key = v1;
                value = v2;
                it = eiter;
              }
            }
          }
        }
      }
    }
    return callb(key, value, it);
  }

  static function map(e: other, f: Function): other {
    switch (reg5.constructorIndex) {
      case 0:
        var edef = e.e;
      case 1:
        edef = e.e;
      case 2:
        var n = reg5.0;
        var t = reg5.1;
        e = reg5.2;
        if (e != null) {
        }
        edef = EVar(n, t, null);
      case 3:
        e = reg5.0;
        edef = EParent(f(e));
      case 4:
        var el = reg5.0;
        // alloc_array@333
        // <none>@334
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          // push@64
        }
        edef = EBlock(<none>(alloc_array([missing expr], 0)));
      case 5:
        e = reg5.0;
        var fi = reg5.1;
        edef = EField(f(e), fi);
      case 6:
        var op = reg5.0;
        var e1 = reg5.1;
        var e2 = reg5.2;
        edef = EBinop(op, f(e1), f(e2));
      case 7:
        op = reg5.0;
        var pre = reg5.1;
        e = reg5.2;
        edef = EUnop(op, pre, f(e));
      case 8:
        e = reg5.0;
        var args = reg5.1;
        // alloc_array@333
        // <none>@334
        while (args.length > 0) {
          if (args.length <= 0) {
            var a = null;
          }
          a = args.array[0];
          0++;
          // push@64
        }
        edef = ECall(f(e), <none>(alloc_array([missing expr], 0)));
      case 9:
        var c = reg5.0;
        e1 = reg5.1;
        e2 = reg5.2;
        if (e2 != null) {
        }
        edef = EIf(f(c), f(e1), null);
      case 10:
        c = reg5.0;
        e = reg5.1;
        edef = EWhile(f(c), f(e));
      case 11:
        var v = reg5.0;
        var it = reg5.1;
        e = reg5.2;
        edef = EFor(v, f(it), f(e));
      case 12:
        edef = e.e;
      case 14:
        args = reg5.0;
        e = reg5.1;
        var name = reg5.2;
        t = reg5.3;
        edef = EFunction(args, f(e), name, t);
      case 15:
        e = reg5.0;
        if (e != null) {
        }
        edef = EReturn(null);
      case 16:
        e = reg5.0;
        var i = reg5.1;
        edef = EArray(f(e), f(i));
      case 17:
        el = reg5.0;
        // alloc_array@333
        // <none>@334
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          // push@64
        }
        edef = EArrayDecl(<none>(alloc_array([missing expr], 0)));
      case 18:
        var cl = reg5.0;
        el = reg5.1;
        // alloc_array@333
        // <none>@334
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          // push@64
        }
        edef = ENew(cl, <none>(alloc_array([missing expr], 0)), null);
      case 19:
        e = reg5.0;
        edef = EThrow(f(e));
      case 20:
        e = reg5.0;
        v = reg5.1;
        t = reg5.2;
        c = reg5.3;
        edef = ETry(f(e), v, t, f(c));
      case 21:
        var fl = reg5.0;
        // alloc_array@333
        // <none>@334
        while (fl.length > 0) {
          if (fl.length <= 0) {
            fi = null;
          }
          fi = fl.array[0];
          0++;
          // push@64
        }
        edef = EObject(<none>(alloc_array([missing expr], 0)));
      case 22:
        c = reg5.0;
        e1 = reg5.1;
        e2 = reg5.2;
        edef = ETernary(f(c), f(e1), f(e2));
      case 23:
        e = reg5.0;
        var cases = reg5.1;
        var def = reg5.2;
        // alloc_array@333
        // <none>@334
        while (cases.length > 0) {
          if (cases.length <= 0) {
            c = null;
          }
          c = cases.array[0];
          0++;
          // alloc_array@333
          // <none>@334
          while (c.values.length > 0) {
            if (c.values.length <= 0) {
              v = null;
            }
            v = c.values.array[0];
            0++;
            // push@64
          }
          // push@64
        }
        if (def == null) {
        }
        edef = ESwitch(f(e), <none>(alloc_array([missing expr], 0)), f(def));
      case 24:
        c = reg5.0;
        e = reg5.1;
        edef = EDoWhile(f(c), f(e));
      case 25:
        name = reg5.0;
        args = reg5.1;
        e = reg5.2;
        if (args == null) {
        } else {
          // alloc_array@333
          // <none>@334
          while (args.length > 0) {
            if (args.length <= 0) {
              a = null;
            }
            a = args.array[0];
            0++;
            // push@64
          }
        }
        edef = EMeta(name, <none>(alloc_array([missing expr], 0)), f(e));
      case 26:
        e = reg5.0;
        t = reg5.1;
        edef = ECheckType(f(e), t);
      case 27:
        it = reg5.0;
        e = reg5.1;
        edef = EForGen(f(it), f(e));
      case 28:
        e = reg5.0;
        t = reg5.1;
        edef = ECast(f(e), t);
    }
    return {e: edef, line: e.line, origin: e.origin, pmax: e.pmax, pmin: e.pmin};
  }

  static function iter(e: other, f: Function) {
    switch (e.e.constructorIndex) {
      case 0:
      case 1:
      case 2:
        e = e.e.2;
        if (e != null) {
          f(e);
        }
      case 3:
        e = e.e.0;
        f(e);
      case 4:
        var el = e.e.0;
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          f(e);
        }
      case 5:
        e = e.e.0;
        f(e);
      case 6:
        var e1 = e.e.1;
        var e2 = e.e.2;
        f(e1);
        f(e2);
      case 7:
        e = e.e.2;
        f(e);
      case 8:
        e = e.e.0;
        var args = e.e.1;
        f(e);
        while (args.length > 0) {
          if (args.length <= 0) {
            var a = null;
          }
          a = args.array[0];
          0++;
          f(a);
        }
      case 9:
        var c = e.e.0;
        e1 = e.e.1;
        e2 = e.e.2;
        f(c);
        f(e1);
        if (e2 != null) {
          f(e2);
        }
      case 10:
        c = e.e.0;
        e = e.e.1;
        f(c);
        f(e);
      case 11:
        var it = e.e.1;
        e = e.e.2;
        f(it);
        f(e);
      case 12:
      case 14:
        e = e.e.1;
        f(e);
      case 15:
        e = e.e.0;
        if (e != null) {
          f(e);
        }
      case 16:
        e = e.e.0;
        var i = e.e.1;
        f(e);
        f(i);
      case 17:
        el = e.e.0;
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          f(e);
        }
      case 18:
        el = e.e.1;
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          f(e);
        }
      case 19:
        e = e.e.0;
        f(e);
      case 20:
        e = e.e.0;
        c = e.e.3;
        f(e);
        f(c);
      case 21:
        var fl = e.e.0;
        while (fl.length > 0) {
          if (fl.length <= 0) {
            var fi = null;
          }
          fi = fl.array[0];
          0++;
          f(fi.e);
        }
      case 22:
        c = e.e.0;
        e1 = e.e.1;
        e2 = e.e.2;
        f(c);
        f(e1);
        f(e2);
      case 23:
        e = e.e.0;
        var cases = e.e.1;
        var def = e.e.2;
        f(e);
        while (cases.length > 0) {
          if (cases.length <= 0) {
            c = null;
          }
          c = cases.array[0];
          0++;
          while (c.values.length > 0) {
            if (c.values.length <= 0) {
              var v = null;
            }
            v = c.values.array[0];
            0++;
            f(v);
          }
          f(c.expr);
        }
        if (def != null) {
          f(def);
        }
      case 24:
        c = e.e.0;
        e = e.e.1;
        f(c);
        f(e);
      case 25:
        var name = e.e.0;
        args = e.e.1;
        e = e.e.2;
        if (args != null) {
          while (args.length > 0) {
            if (args.length <= 0) {
              a = null;
            }
            a = args.array[0];
            0++;
            f(a);
          }
        }
        f(e);
      case 26:
        e = e.e.0;
        f(e);
      case 27:
        it = e.e.0;
        e = e.e.1;
        f(it);
        f(e);
      case 28:
        e = e.e.0;
        f(e);
    }
  }

  static function mk(e: other, p: other): other {
    return {e: e, line: p.line, origin: p.origin, pmax: p.pmax, pmin: p.pmin};
  }
}

