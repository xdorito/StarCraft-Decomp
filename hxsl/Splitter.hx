// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl._Splitter.$VarProps extends hl.Class {

  dynamic function __constructor__(_: hxsl.TVar) {
    this.v = v;
    this.read = 0;
    this.write = 0;
  }
}

class hxsl.$Splitter extends hl.Class {

  dynamic function __constructor__() {
    // closure : mapVars@24953
    this.mapVarsFun = this.mapVars;
    // closure : checkExpr@24956
    this.checkExprFun = this.checkExpr;
  }
}

class hxsl.Splitter {
  var vars: haxe.ds.IntMap;
  var avars: hl.types.ArrayObj;
  var varNames: haxe.ds.StringMap;
  var varNamesKByPrefix: haxe.ds.StringMap;
  var varMap: haxe.ds.ObjectMap;
  var isBatchShader: Bool;
  var mapVarsFun: Function;
  var checkExprFun: Function;

  static function __constructor__(_: hxsl.Splitter) {
    // closure : mapVars@24953
    this.mapVarsFun = this.mapVars;
    // closure : checkExpr@24956
    this.checkExprFun = this.checkExpr;
  }

  function split(isBatchShader: other, _: Bool): hl.types.ArrayObj {
    this.isBatchShader = isBatchShader;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var vfun = <none>(alloc_array([missing expr], 1));
    var vvars = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    var avvars = <none>(alloc_array([missing expr], 0));
    var ffun = null;
    var fvars = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    var afvars = <none>(alloc_array([missing expr], 0));
    var isCompute = false;
    this.varNames = new haxe.ds.StringMap@137();
    this.varNamesKByPrefix = new haxe.ds.StringMap@137();
    this.varMap = new haxe.ds.ObjectMap@347();
    while (s.funs.length > 0) {
      if (s.funs.length <= 0) {
        var f = null;
      }
      f = s.funs.array[0];
      0++;
      switch (f.kind.constructorIndex) {
        default:
          // thrown@23
          throw thrown("assert")
          this.vars = fvars;
          this.avars = afvars;
          ffun = f;
          // checkExpr@24956
          reg3.checkExpr(ffun.expr);
        case 0:
          this.vars = vvars;
          this.avars = avvars;
          if (vfun.length <= 0) {
            // __expand@84
            vfun.__expand(0);
          }
          vfun.array[0] = ffun;
          // checkExpr@24956
          reg3.checkExpr(ffun.expr);
          if (ffun.kind == [unknown enum variant]) {
            isCompute = true;
          }
      }
    }
    // alloc_array@333
    // <none>@334
    var vafterMap = <none>(alloc_array([missing expr], 0));
    var length = avvars.length;
    while (length > 0) {
      var i = 0;
      i++;
      if (avvars.length <= i) {
        var inf = null;
      }
      inf = avvars.array[i];
      var v = inf.v;
      if (inf.local) {
        continue;
      }
      switch (v.kind.constructorIndex) {
        case 3:
          // hasQualifier@26436
          if (!hasQualifier(v, [unknown enum variant])) {
            // get@2580
            var fv = fvars.get(inf.origin.id);
            if (fv != null) {
              if (fv.read > 0) {
              }
            }
            v.kind = [unknown enum variant];
          }
      }
      switch (v.kind.constructorIndex) {
        case 3:
          if (inf.read <= 0) {
          }
          if (inf.write > 1) {
            var nv = new hxsl.TVar@438(allocVarId(), v.name, v.type, [unknown enum variant], null, null);
            var ninf = new hxsl._Splitter.VarProps@31611(nv);
            ninf.read++;
            if (vfun.length <= 0) {
            }
            var p = vfun.array[0].expr.p;
            var e = new hxsl.TExpr@506(TBinop([unknown enum variant], new hxsl.TExpr@506(TVar(v), nv.type, p), new hxsl.TExpr@506(TVar(nv), v.type, p)), nv.type, p);
            // closure capture
            <construct0>().0 = vfun;
            // closure capture
            <construct0>().1 = this;
            // closure capture
            <construct0>().2 = e;
            // closure : <none>@37017
            if (v.kind == [unknown enum variant]) {
              // closure capture
              <construct0>().0 = inf;
              // closure capture
              <construct0>().1 = v;
              // closure capture
              <construct0>().2 = this;
              // closure : <none>@37018
            }
          }
      }
    }
    if (vfun.length <= 0) {
    }
    if (vfun.length <= 0) {
    }
    if (vfun.length <= 0) {
    }
    if (vfun.length <= 0) {
    }
    if (vfun.length <= 0) {
    }
    // mapVars@24953
    if (vfun.length <= 0) {
    }
    vfun.array[0] = {args: vfun.array[0].args, expr: reg3.mapVars(vfun.array[0].expr), kind: vfun.array[0].kind, ref: vfun.array[0].ref, ret: vfun.array[0].ret};
    while (vafterMap.length > 0) {
      if (vafterMap.length <= 0) {
        f = null;
      }
      f = vafterMap.array[0];
      0++;
      f();
    }
    while (afvars.length > 0) {
      if (afvars.length <= 0) {
        inf = null;
      }
      inf = afvars.array[0];
      0++;
      v = inf.v;
      switch (v.kind.constructorIndex) {
        case 1:
          nv = new hxsl.TVar@438(allocVarId(), v.name, v.type, [unknown enum variant], null, null);
          i = afvars.array[0];
          if (i == null) {
            i = new hxsl._Splitter.VarProps@31611(v);
          }
          i.read++;
          ninf = new hxsl._Splitter.VarProps@31611(nv);
          if (vfun.length <= 0) {
          }
          if (vfun.length <= 0) {
          }
          if (vfun.length <= 0) {
          }
          if (vfun.length <= 0) {
          }
        case 3:
          if (inf.write > 0) {
            nv = new hxsl.TVar@438(allocVarId(), v.name, v.type, [unknown enum variant], null, null);
          }
      }
    }
    v = [missing expr];
    while (v.hasNext()) {
      v = v.next();
      if (vfun.length <= 0) {
      }
    }
    v = [missing expr];
    while (v.hasNext()) {
      v = v.next();
    }
    if (ffun != null) {
      // mapVars@24953
      ffun = {args: ffun.args, expr: reg3.mapVars(ffun.expr), kind: ffun.kind, ref: ffun.ref, ret: ffun.ret};
      if (ffun.expr.e.constructorIndex == 4) {
        var el = ffun.expr.e.0;
        while (null.length > 0) {
          if (null.length <= 0) {
            e = null;
          }
          e = null.array[0];
          0++;
        }
      }
    }
    v = [missing expr];
    while (v.hasNext()) {
      v = v.next();
      if (!v.local) {
      }
    }
    vvars = el;
    v = [missing expr];
    while (v.hasNext()) {
      v = v.next();
      if (!v.local) {
      }
    }
    fvars = [missing expr];
    // closure : <none>@37019
    if ((v1: hxsl._Splitter.VarProps, v2: hxsl._Splitter.VarProps) -> {
      if (v1.origin == null) {
      }
      if (v2.origin == null) {
      }
      if (v1.origin.id - v2.origin.id != 0) {
        return v1.origin.id - v2.origin.id;
      }
      return v1.v.id - v2.v.id;
    } == null) {
    } else {
      // closure : <none>@37020
    }
    // closure : <none>@37021
    if ((v1: hxsl._Splitter.VarProps, v2: hxsl._Splitter.VarProps) -> {
      if (v1.origin == null) {
      }
      if (v2.origin == null) {
      }
      if (v1.origin.id - v2.origin.id != 0) {
        return v1.origin.id - v2.origin.id;
      }
      return v1.v.id - v2.v.id;
    } == null) {
    } else {
      // closure : <none>@37020
    }
    if (isCompute) {
      while (vvars.length > 0) {
        if (vvars.length <= 0) {
          v = null;
        }
        v = vvars.array[0];
        0++;
      }
      // alloc_array@333
      if (vfun.length <= 0) {
      }
      alloc_array([missing expr], 1)[0] = vfun.array[0];
      // <none>@334
      alloc_array([missing expr], 0)[0] = {funs: <none>(alloc_array([missing expr], 1)), name: "main", vars: [missing expr]};
      return <none>(alloc_array([missing expr], 1));
    }
    while (vvars.length > 0) {
      if (vvars.length <= 0) {
        v = null;
      }
      v = vvars.array[0];
      0++;
    }
    // alloc_array@333
    if (vfun.length <= 0) {
    }
    alloc_array([missing expr], 1)[0] = vfun.array[0];
    // <none>@334
    while (fvars.length > 0) {
      if (fvars.length <= 0) {
        v = null;
      }
      v = fvars.array[0];
      0++;
    }
    alloc_array([missing expr], 1)[0] = {funs: <none>(alloc_array([missing expr], 1)), name: "vertex", vars: [missing expr]};
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = ffun;
    // <none>@334
    alloc_array([missing expr], 1)[1] = {funs: <none>(alloc_array([missing expr], 1)), name: "fragment", vars: <none>(alloc_array([missing expr], 1))};
    return <none>(alloc_array([missing expr], 1));
  }

  function addExpr(e: other, _: hxsl.TExpr) {
    if (f.expr.e.constructorIndex == 4) {
      var el = f.expr.e.0;
      // push@64
    } else {
      [missing expr][0] = f.expr;
      [missing expr][1] = e;
      f.expr = new hxsl.TExpr@506(TBlock(el), [unknown enum variant], f.expr.p);
    }
  }

  function checkVar(vertex: hxsl._Splitter.VarProps, vvars: Bool, p: haxe.ds.IntMap, _: other) {
    switch (v.v.kind.constructorIndex) {
      case 3:
        if (!vertex) {
          // get@2580
          var i = vvars.get(v.origin.id);
          if (i != null) {
            if (i.v.kind == [unknown enum variant]) {
              return;
            }
          }
          if (v.requireInit) {
            if (i != null) {
            }
            if (i.write == 0) {
              // thrown@23
              throw thrown(new hxsl.Error@16569("Varying ", p))
            }
          }
        }
      case 4:
        if (v.requireInit) {
          if (v.origin.parent != null) {
          }
          if (v.origin.parent.name != "global") {
            if (!this.isBatchShader) {
              // thrown@23
              throw thrown(new hxsl.Error@16569("Variable ", p))
            }
          }
        }
    }
  }

  function mapVars(_: hxsl.TExpr): hxsl.TExpr {
    switch (e.e.constructorIndex) {
      default:
        switch (reg8.constructorIndex) {
          case 0:
          case 1:
          case 2:
          case 3:
          case 4:
            // alloc_array@333
            // <none>@334
            while (reg8.0.length > 0) {
              if (reg8.0.length <= 0) {
              }
              0++;
              // push@64
            }
          case 5:
          case 6:
          case 7:
            if (reg8.1 != null) {
            }
          case 8:
            // alloc_array@333
            // <none>@334
            while (reg8.1.length > 0) {
              if (reg8.1.length <= 0) {
              }
              0++;
              // push@64
            }
          case 9:
          case 10:
            if (reg8.2 != null) {
            }
          case 12:
            if (reg8.0 != null) {
            }
          case 13:
          case 11:
          case 16:
          case 17:
            // alloc_array@333
            // <none>@334
            while (reg8.0.length > 0) {
              if (reg8.0.length <= 0) {
              }
              0++;
              // push@64
            }
          case 18:
            // alloc_array@333
            // <none>@334
            while (reg8.1.length > 0) {
              if (reg8.1.length <= 0) {
              }
              0++;
              // alloc_array@333
              // <none>@334
              while (reg8.1.array[0].values.length > 0) {
                if (reg8.1.array[0].values.length <= 0) {
                }
                0++;
                // push@64
              }
              // push@64
            }
            if (reg8.2 == null) {
            }
          case 19:
          case 20:
          case 21:
          case 22:
            // alloc_array@333
            // <none>@334
            while (reg8.2.length > 0) {
              if (reg8.2.length <= 0) {
              }
              0++;
              // push@64
            }
        }
        return new hxsl.TExpr@506(TSyntax(reg8.0, reg8.1, <none>(alloc_array([missing expr], 0))), e.t, e.p);
        var v = e.e.0;
        // get@2568
        var v2 = this.varMap.get(v);
        if (v2 == null) {
          return e;
        }
        return new hxsl.TExpr@506(TVar(v2), e.t, e.p);
        v = e.e.0;
        var init = e.e.1;
        // get@2568
        v2 = this.varMap.get(v);
        if (v2 == null) {
          switch (reg8.constructorIndex) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
              // alloc_array@333
              // <none>@334
              while (reg8.0.length > 0) {
                if (reg8.0.length <= 0) {
                }
                0++;
                // push@64
              }
            case 5:
            case 6:
            case 7:
              if (reg8.1 != null) {
              }
            case 8:
              // alloc_array@333
              // <none>@334
              while (reg8.1.length > 0) {
                if (reg8.1.length <= 0) {
                }
                0++;
                // push@64
              }
            case 9:
            case 10:
              if (reg8.2 != null) {
              }
            case 12:
              if (reg8.0 != null) {
              }
            case 13:
            case 11:
            case 16:
            case 17:
              // alloc_array@333
              // <none>@334
              while (reg8.0.length > 0) {
                if (reg8.0.length <= 0) {
                }
                0++;
                // push@64
              }
            case 18:
              // alloc_array@333
              // <none>@334
              while (reg8.1.length > 0) {
                if (reg8.1.length <= 0) {
                }
                0++;
                // alloc_array@333
                // <none>@334
                while (reg8.1.array[0].values.length > 0) {
                  if (reg8.1.array[0].values.length <= 0) {
                  }
                  0++;
                  // push@64
                }
                // push@64
              }
              if (reg8.2 == null) {
              }
            case 19:
            case 20:
            case 21:
            case 22:
              // alloc_array@333
              // <none>@334
              while (reg8.2.length > 0) {
                if (reg8.2.length <= 0) {
                }
                0++;
                // push@64
              }
          }
          return new hxsl.TExpr@506(TSyntax(reg8.0, reg8.1, <none>(alloc_array([missing expr], 0))), e.t, e.p);
        }
        if (init == null) {
        }
        return new hxsl.TExpr@506(TVarDecl(v2, null), e.t, e.p);
        v = e.e.0;
        var it = e.e.1;
        var loop = e.e.2;
        // get@2568
        v2 = this.varMap.get(v);
        if (v2 == null) {
          switch (reg8.constructorIndex) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
              // alloc_array@333
              // <none>@334
              while (reg8.0.length > 0) {
                if (reg8.0.length <= 0) {
                }
                0++;
                // push@64
              }
            case 5:
            case 6:
            case 7:
              if (reg8.1 != null) {
              }
            case 8:
              // alloc_array@333
              // <none>@334
              while (reg8.1.length > 0) {
                if (reg8.1.length <= 0) {
                }
                0++;
                // push@64
              }
            case 9:
            case 10:
              if (reg8.2 != null) {
              }
            case 12:
              if (reg8.0 != null) {
              }
            case 13:
            case 11:
            case 16:
            case 17:
              // alloc_array@333
              // <none>@334
              while (reg8.0.length > 0) {
                if (reg8.0.length <= 0) {
                }
                0++;
                // push@64
              }
            case 18:
              // alloc_array@333
              // <none>@334
              while (reg8.1.length > 0) {
                if (reg8.1.length <= 0) {
                }
                0++;
                // alloc_array@333
                // <none>@334
                while (reg8.1.array[0].values.length > 0) {
                  if (reg8.1.array[0].values.length <= 0) {
                  }
                  0++;
                  // push@64
                }
                // push@64
              }
              if (reg8.2 == null) {
              }
            case 19:
            case 20:
            case 21:
            case 22:
              // alloc_array@333
              // <none>@334
              while (reg8.2.length > 0) {
                if (reg8.2.length <= 0) {
                }
                0++;
                // push@64
              }
          }
          return new hxsl.TExpr@506(TSyntax(reg8.0, reg8.1, <none>(alloc_array([missing expr], 0))), e.t, e.p);
        }
        return new hxsl.TExpr@506(TFor(v2, this.mapVarsFun(reg8.0), this.mapVarsFun(reg8.0)), e.t, e.p);
    }
  }

  function get(_: hxsl.TVar): hxsl._Splitter.VarProps {
    // get@2580
    var i = this.vars.get(v.id);
    if (i == null) {
      // get@2568
      var nv = this.varMap.get(v);
      if (nv == null) {
        if (v.kind != [unknown enum variant]) {
          if (v.kind != [unknown enum variant]) {
          }
        }
        if (v.kind == [unknown enum variant]) {
          nv = v;
        } else {
          nv = new hxsl.TVar@438(allocVarId(), nv.name, nv.type, nv.kind, null, null);
          if (nv.qualifiers != null) {
            while (nv.qualifiers.length > 0) {
              if (nv.qualifiers.length <= 0) {
                var q = null;
              }
              q = nv.qualifiers.array[0];
              0++;
              switch (q.constructorIndex) {
                case 0:
                case 4:
                case 6:
                case 7:
                case 1:
                case 9:
                case 10:
                case 11:
                case 12:
                case 13:
                  if (nv.qualifiers == null) {
                  }
              }
            }
          }
        }
      }
      i = new hxsl._Splitter.VarProps@31611(nv);
    }
    return i;
  }

  function uniqueName(_: hxsl.TVar) {
    if (v.kind != [unknown enum variant]) {
      if (v.kind != [unknown enum variant]) {
      }
    }
    if (v.kind == [unknown enum variant]) {
      return;
    }
    // get@532
    var n = this.varNames.get(v.name);
    if (n != null) {
      if (n != v) {
        var prefix = v.name;
        while (prefix.length > 0) {
          if (48 <= prefix.length - 1 << 1) {
          }
          if (prefix.length - 1 << 1 > 57) {
            break;
          }
          // substr@8
          prefix = prefix.substr(0, -1);
        }
        var k = if (prefix == v.name) {
          2;
        } else {
          // substr@8
          // parseInt@389
          parseInt(v.name.substr(prefix.length, null));
        };
        // get@532
        var lastK = this.varNamesKByPrefix.get(prefix);
        if (k <= lastK) {
          k = lastK + 1;
        }
        while (this.varNames.exists(prefix + k)) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // exists@534
          reg13++;
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        v.name = prefix + reg13;
        // set@533
        this.varNamesKByPrefix.set(prefix, reg13);
      }
    }
    // set@533
    this.varNames.set(v.name, v);
  }

  function checkExpr(_: hxsl.TExpr) {
    switch (e.e.constructorIndex) {
      default:
        // iter@26441
        iter(e, this.checkExprFun);
      case 1:
        var v = e.e.0;
        // get@24954
        var inf = this.get(v);
        if (inf.write == 0) {
          inf.requireInit = true;
        }
        inf.read++;
        inf.read = inf.read;
      case 5:
        e = e.e.2;
        switch (e.e.0.constructorIndex) {
          default:
            // iter@26441
            iter(e, this.checkExprFun);
          case 4:
            switch (e.e.1.e.constructorIndex) {
              default:
                // iter@26441
                iter(e, this.checkExprFun);
              case 1:
                v = e.e.1.e.0;
                // get@24954
                inf = this.get(v);
                inf.write++;
                inf.write = inf.write;
                // checkExpr@24956
                this.checkExpr(e);
              case 9:
                if (e.e.1.e.0.e.constructorIndex == 1) {
                  v = e.e.1.e.0.e.0;
                  // get@24954
                  inf = this.get(v);
                  inf.write++;
                  inf.write = inf.write;
                  // checkExpr@24956
                  this.checkExpr(e);
                } else {
                  // iter@26441
                  iter(e, this.checkExprFun);
                }
            }
          case 20:
            switch (e.e.1.e.constructorIndex) {
              default:
                // iter@26441
                iter(e, this.checkExprFun);
              case 1:
                v = e.e.1.e.0;
                // get@24954
                inf = this.get(v);
                if (inf.write == 0) {
                  inf.requireInit = true;
                }
                inf.read++;
                inf.read = inf.read;
                inf.write++;
                inf.write = inf.write;
                // checkExpr@24956
                this.checkExpr(e);
              case 9:
                if (e.e.1.e.0.e.constructorIndex == 1) {
                  v = e.e.1.e.0.e.0;
                  // get@24954
                  inf = this.get(v);
                  if (inf.write == 0) {
                    inf.requireInit = true;
                  }
                  inf.read++;
                  inf.read = inf.read;
                  inf.write++;
                  inf.write = inf.write;
                  // checkExpr@24956
                  this.checkExpr(e);
                } else {
                  // iter@26441
                  iter(e, this.checkExprFun);
                }
            }
        }
      case 7:
        v = e.e.0;
        var init = e.e.1;
        // get@24954
        inf = this.get(v);
        inf.local = true;
        if (init != null) {
          // checkExpr@24956
          this.checkExpr(init);
          inf.write++;
          inf.write = inf.write;
        }
      case 8:
        if (e.e.0.e.constructorIndex == 2) {
          switch (e.e.0.e.0.constructorIndex) {
            default:
              // iter@26441
              iter(e, this.checkExprFun);
            case 92:
              if (e.e.1.length == 2) {
                if (e.e.1.length <= 1) {
                }
                if (e.e.1.array[1].e.constructorIndex == 1) {
                  v = e.e.1.array[1].e.0;
                  var handle = if (e.e.1.length <= 0) {
                    null;
                  } else {
                    e.e.1.array[0];
                  };
                  // get@24954
                  inf = this.get(v);
                  inf.write++;
                  inf.write = inf.write;
                  // checkExpr@24956
                  this.checkExpr(handle);
                } else {
                  // iter@26441
                  iter(e, this.checkExprFun);
                }
              } else {
                // iter@26441
                iter(e, this.checkExprFun);
              }
            case 93:
              if (e.e.1.length == 2) {
                if (e.e.1.length <= 1) {
                }
                if (e.e.1.array[1].e.constructorIndex == 1) {
                  v = e.e.1.array[1].e.0;
                  handle = if (e.e.1.length <= 0) {
                    null;
                  } else {
                    e.e.1.array[0];
                  };
                  // get@24954
                  inf = this.get(v);
                  inf.write++;
                  inf.write = inf.write;
                  // checkExpr@24956
                  this.checkExpr(handle);
                } else {
                  // iter@26441
                  iter(e, this.checkExprFun);
                }
              } else {
                // iter@26441
                iter(e, this.checkExprFun);
              }
          }
        } else {
          // iter@26441
          iter(e, this.checkExprFun);
        }
      case 13:
        v = e.e.0;
        var it = e.e.1;
        var loop = e.e.2;
        // checkExpr@24956
        this.checkExpr(it);
        // get@24954
        inf = this.get(v);
        inf.local = true;
        inf.write++;
        inf.write = inf.write;
        // checkExpr@24956
        this.checkExpr(loop);
      case 22:
        var args = e.e.2;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = null;
        // <none>@334
        var arg = <none>(alloc_array([missing expr], 1));
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = null;
        // <none>@334
        var checkSyntaxExpr = <none>(alloc_array([missing expr], 1));
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = arg;
        // closure capture
        <construct0>().2 = checkSyntaxExpr;
        // closure : <none>@37022
        if (checkSyntaxExpr.length <= 0) {
          // __expand@84
          checkSyntaxExpr.__expand(0);
        }
        checkSyntaxExpr.array[0] = (e: other, _: hxsl.TExpr) -> {
          if (reg1.e.constructorIndex == 1) {
            var v = reg1.e.0;
            // get@24954
            var inf = e.0.get(v);
            if (e.1.length <= 0) {
            }
            switch (e.1.array[0].access.constructorIndex) {
              case 0:
                inf.read--;
                inf.read = inf.read;
              case 1:
                inf.write++;
                inf.write = inf.write;
              case 2:
                inf.read--;
                inf.read = inf.read;
                inf.write++;
                inf.write = inf.write;
            }
          } else {
            if (e.2.length <= 0) {
            }
            // iter@26441
            iter(reg1, e.2.array[0]);
          }
        };
        while (args.length > 0) {
          var i = 0;
          i++;
          if (args.length <= i) {
          }
          if (arg.length <= 0) {
            // __expand@84
            arg.__expand(0);
          }
          arg.array[0] = args.array[i];
          if (checkSyntaxExpr.length <= 0) {
          }
          if (arg.length <= 0) {
          }
          checkSyntaxExpr.array[0](arg.array[0].e);
          if (arg.length <= 0) {
          }
          // checkExpr@24956
          this.checkExpr(arg.array[0].e);
        }
    }
  }
}

static function <none>(_: other) {
  if (reg0.0.length <= 0) {
  }
  // addExpr@24951
  reg0.1.addExpr(reg0.0.array[0], reg0.2);
}

static function <none>(_: other) {
  // set@2567
  reg0.2.varMap.set(reg0.0.origin, reg0.1);
}

static function <none>(v1: hxsl._Splitter.VarProps, v2: hxsl._Splitter.VarProps): Int {
  if (v1.origin == null) {
  }
  if (v2.origin == null) {
  }
  if (v1.origin.id - v2.origin.id != 0) {
    return v1.origin.id - v2.origin.id;
  }
  return v1.v.id - v2.v.id;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(v1: hxsl._Splitter.VarProps, v2: hxsl._Splitter.VarProps): Int {
  if (v1.origin == null) {
  }
  if (v2.origin == null) {
  }
  if (v1.origin.id - v2.origin.id != 0) {
    return v1.origin.id - v2.origin.id;
  }
  return v1.v.id - v2.v.id;
}

static function <none>(e: other, _: hxsl.TExpr) {
  if (reg1.e.constructorIndex == 1) {
    var v = reg1.e.0;
    // get@24954
    var inf = e.0.get(v);
    if (e.1.length <= 0) {
    }
    switch (e.1.array[0].access.constructorIndex) {
      case 0:
        inf.read--;
        inf.read = inf.read;
      case 1:
        inf.write++;
        inf.write = inf.write;
      case 2:
        inf.read--;
        inf.read = inf.read;
        inf.write++;
        inf.write = inf.write;
    }
  } else {
    if (e.2.length <= 0) {
    }
    // iter@26441
    iter(reg1, e.2.array[0]);
  }
}

