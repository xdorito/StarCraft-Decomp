// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.$Clone extends hl.Class {

  dynamic function shaderData(): other {
    // shader@36908
    return new hxsl.Clone@31421().shader(s);
  }

  dynamic function __constructor__() {
    this.varMap = new haxe.ds.IntMap@344();
  }
}

class hxsl.Clone {
  var varMap: haxe.ds.IntMap;

  static function shaderData(s: other): other {
    // shader@36908
    return new hxsl.Clone@31421().shader(s);
  }

  static function __constructor__(_: hxsl.Clone) {
    this.varMap = new haxe.ds.IntMap@344();
  }

  function tvar(_: hxsl.TVar): hxsl.TVar {
    // get@2580
    var v2 = this.varMap.get(v.id);
    if (v2 != null) {
      return v2;
    }
    v2 = new hxsl.TVar@438(allocVarId(), v.name, v.type, v.kind, null, null);
    if (v.parent != null) {
    }
    if (v.qualifiers != null) {
    }
    return v2;
  }

  function tfun(_: other): other {
    // ttype@36911
    // tvar@36909
    // alloc_array@333
    // <none>@334
    while (f.args.length > 0) {
      if (f.args.length <= 0) {
        var a = null;
      }
      a = f.args.array[0];
      0++;
      // tvar@36909
      // push@64
    }
    // texpr@36912
    return {args: <none>(alloc_array([missing expr], 0)), expr: this.texpr(f.expr), kind: f.kind, ref: this.tvar(f.ref), ret: this.ttype(f.ret)};
  }

  function ttype(_: other): other {
    switch (t.constructorIndex) {
      default:
        return t;
        var vl = t.0;
        // alloc_array@333
        // <none>@334
        while (vl.length > 0) {
          if (vl.length <= 0) {
            var v = null;
          }
          v = vl.array[0];
          0++;
          // tvar@36909
          // push@64
        }
        return TStruct(<none>(alloc_array([missing expr], 0)));
        var vars = t.0;
        return TFun(vars);
        t = t.0;
        var size = t.1;
        // ttype@36911
        switch (reg16.constructorIndex) {
          case 0:
          case 1:
            v = reg16.0;
            // tvar@36909
        }
        return TArray(this.ttype(t), SVar(this.tvar(v)));
    }
  }

  function texpr(_: hxsl.TExpr): hxsl.TExpr {
    // closure : texpr@36912
    switch (reg7.constructorIndex) {
      case 0:
      case 1:
      case 2:
      case 3:
      case 4:
        // alloc_array@333
        // <none>@334
        while (reg7.0.length > 0) {
          if (reg7.0.length <= 0) {
          }
          0++;
          // push@64
        }
      case 5:
      case 6:
      case 7:
        if (reg7.1 != null) {
        }
      case 8:
        // alloc_array@333
        // <none>@334
        while (reg7.1.length > 0) {
          if (reg7.1.length <= 0) {
          }
          0++;
          // push@64
        }
      case 9:
      case 10:
        if (reg7.2 != null) {
        }
      case 12:
        if (reg7.0 != null) {
        }
      case 13:
      case 11:
      case 16:
      case 17:
        // alloc_array@333
        // <none>@334
        while (reg7.0.length > 0) {
          if (reg7.0.length <= 0) {
          }
          0++;
          // push@64
        }
      case 18:
        // alloc_array@333
        // <none>@334
        while (reg7.1.length > 0) {
          if (reg7.1.length <= 0) {
          }
          0++;
          // alloc_array@333
          // <none>@334
          while (reg7.1.array[0].values.length > 0) {
            if (reg7.1.array[0].values.length <= 0) {
            }
            0++;
            // push@64
          }
          // push@64
        }
        if (reg7.2 == null) {
        }
      case 19:
      case 20:
      case 21:
      case 22:
        // alloc_array@333
        // <none>@334
        while (reg7.2.length > 0) {
          if (reg7.2.length <= 0) {
          }
          0++;
          // push@64
        }
    }
    var e2 = new hxsl.TExpr@506(TSyntax(reg7.0, reg7.1, <none>(alloc_array([missing expr], 0))), e.t, e.p);
    // ttype@36911
    e2.t = this.ttype(e.t);
    switch (e2.e.constructorIndex) {
      case 1:
        var v = e2.e.0;
        // tvar@36909
      case 7:
        v = e2.e.0;
        var init = e2.e.1;
        // tvar@36909
      case 13:
        v = e2.e.0;
        var it = e2.e.1;
        var loop = e2.e.2;
        // tvar@36909
    }
    e2.e = TFor(this.tvar(v), it, loop);
    return e2;
  }

  function shader(_: other): other {
    // alloc_array@333
    // <none>@334
    while (s.vars.length > 0) {
      if (s.vars.length <= 0) {
        var v = null;
      }
      v = s.vars.array[0];
      0++;
      // tvar@36909
      // push@64
    }
    // alloc_array@333
    // <none>@334
    while (s.funs.length > 0) {
      if (s.funs.length <= 0) {
        var f = null;
      }
      f = s.funs.array[0];
      0++;
      // tfun@36910
      // push@64
    }
    return {funs: <none>(alloc_array([missing expr], 0)), name: s.name, vars: <none>(alloc_array([missing expr], 0))};
  }
}

