// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.$Flatten extends hl.Class {
  var SWIZ: hl.types.ArrayObj;

  dynamic function __constructor__() {
    // closure : mapExpr@24977
    this.mapExprFun = this.mapExpr;
  }
}

class hxsl._Flatten.$Alloc extends hl.Class {

  dynamic function __constructor__(t: hxsl.TVar, pos: other, size: Int, _: Int) {
    this.g = g;
    this.t = t;
    this.pos = pos;
    this.size = size;
  }
}

class hxsl.$ARead extends hl.Enum {

  dynamic function AIndex(): other {
    return AIndex(reg0);
  }

  dynamic function AOffset(_: Int, _: hxsl.TExpr): other {
    return AOffset(reg0, reg1, reg2);
  }
}

class hxsl.Flatten {
  var globals: hl.types.ArrayObj;
  var params: hl.types.ArrayObj;
  var outVars: hl.types.ArrayObj;
  var varMap: haxe.ds.ObjectMap;
  var textureFormats: hl.types.ArrayObj;
  var allocData: haxe.ds.ObjectMap;
  var mapExprFun: Function;
  static var SWIZ: hl.types.ArrayObj;

  static function __constructor__(_: hxsl.Flatten) {
    // closure : mapExpr@24977
    this.mapExprFun = this.mapExpr;
  }

  function flatten(kind: other, _: other): other {
    // alloc_array@333
    // <none>@334
    this.globals = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.params = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.outVars = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.textureFormats = <none>(alloc_array([missing expr], 0));
    this.varMap = new haxe.ds.ObjectMap@347();
    this.allocData = new haxe.ds.ObjectMap@347();
    while (s.vars.length > 0) {
      if (s.vars.length <= 0) {
        var v = null;
      }
      v = s.vars.array[0];
      0++;
      // gatherVar@24992
      this.gatherVar(v);
    }
    switch (kind.constructorIndex) {
      default:
        // thrown@23
        throw thrown("assert")
        var prefix = "vertex";
      case 1:
        prefix = "fragment";
      case 4:
        prefix = "compute";
    }
    // __add__@21
    // pack@24988
    // __add__@21
    // pack@24988
    // concat@60
    var allVars = this.globals.concat(this.params);
    // closure : <none>@36979
    if ((t1: other, t2: other) -> {
      if (t1.rw != t2.rw) {
        return t1.rw - t2.rw;
      }
      if (t1.arr != t2.arr) {
        if (t1.arr) {
          return 1;
        }
        return -1;
      }
      return t1.dim.constructorIndex - t2.dim.constructorIndex;
    } == null) {
    } else {
      // closure : <none>@36980
    }
    // sort@68
    this.textureFormats.sort((t1: other, t2: other) -> {
      if (t1.rw != t2.rw) {
        return t1.rw - t2.rw;
      }
      if (t1.arr != t2.arr) {
        if (t1.arr) {
          return 1;
        }
        return -1;
      }
      return t1.dim.constructorIndex - t2.dim.constructorIndex;
    }.<none>);
    while (this.textureFormats.length > 0) {
      if (this.textureFormats.length <= 0) {
        var t = null;
      }
      t = this.textureFormats.array[0];
      0++;
      if (t.dim == [unknown enum variant]) {
        var name = "";
      }
      // enumConstructor@16378
      // substr@8
      name = enumConstructor(t.dim).substr(1, null);
      if (t.rw > 0) {
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        name = "RW" + name + t.rw;
      }
      if (t.arr) {
        // __add__@21
        name = name + "Array";
      }
      // __add__@21
      // __add__@21
      if (t.rw == 0) {
      }
      // packTextures@24986
    }
    // packBuffers@24987
    this.packBuffers("buffers", allVars, [unknown enum variant]);
    // packBuffers@24987
    this.packBuffers("storagebuffers", allVars, [unknown enum variant]);
    // packBuffers@24987
    this.packBuffers("rwbuffers", allVars, [unknown enum variant]);
    // alloc_array@333
    // <none>@334
    var funs = <none>(alloc_array([missing expr], 0));
    while (s.funs.length > 0) {
      if (s.funs.length <= 0) {
        var f = null;
      }
      f = s.funs.array[0];
      0++;
      // mapFun@24973
      // push@64
    }
    return {funs: funs, name: s.name, vars: this.outVars};
  }

  function mapFun(mapExpr: other, _: Function): other {
    return {args: f.args, expr: mapExpr(f.expr), kind: f.kind, ref: f.ref, ret: f.ret};
  }

  function mkOp(by: hxsl.TExpr, f: Int, binop: Function, pos: other, _: other): hxsl.TExpr {
    if (e.e.constructorIndex == 0) {
      if (e.e.0.constructorIndex == 2) {
        var i = e.e.0.0;
        return new hxsl.TExpr@506(TConst(CInt(f(i, by))), [unknown enum variant], pos);
      }
    }
    return new hxsl.TExpr@506(TBinop(binop, e, new hxsl.TExpr@506(TConst(CInt(by)), [unknown enum variant], pos)), [unknown enum variant], pos);
  }

  function mkAdd(offset: hxsl.TExpr, pos: Int, _: other): hxsl.TExpr {
    if (offset == 0) {
      return e;
    }
    // closure : <none>@36981
    // mkOp@24974
    return mkOp(this, e, offset, (x: Int, y: Int) -> {
      return x + y;
    }, [unknown enum variant], pos);
  }

  function mkMult(by: hxsl.TExpr, pos: Int, _: other): hxsl.TExpr {
    if (by == 1) {
      return e;
    }
    // closure : <none>@36982
    // mkOp@24974
    return mkOp(this, e, by, (x: Int, y: Int) -> {
      return x * y;
    }, [unknown enum variant], pos);
  }

  function mapExpr(_: hxsl.TExpr): hxsl.TExpr {
    switch (e.e.constructorIndex) {
      default:
        switch (reg9.constructorIndex) {
          case 0:
          case 1:
          case 2:
          case 3:
          case 4:
            // alloc_array@333
            // <none>@334
            while (reg9.0.length > 0) {
              if (reg9.0.length <= 0) {
              }
              0++;
              // push@64
            }
          case 5:
          case 6:
          case 7:
            if (reg9.1 != null) {
            }
          case 8:
            // alloc_array@333
            // <none>@334
            while (reg9.1.length > 0) {
              if (reg9.1.length <= 0) {
              }
              0++;
              // push@64
            }
          case 9:
          case 10:
            if (reg9.2 != null) {
            }
          case 12:
            if (reg9.0 != null) {
            }
          case 13:
          case 11:
          case 16:
          case 17:
            // alloc_array@333
            // <none>@334
            while (reg9.0.length > 0) {
              if (reg9.0.length <= 0) {
              }
              0++;
              // push@64
            }
          case 18:
            // alloc_array@333
            // <none>@334
            while (reg9.1.length > 0) {
              if (reg9.1.length <= 0) {
              }
              0++;
              // alloc_array@333
              // <none>@334
              while (reg9.1.array[0].values.length > 0) {
                if (reg9.1.array[0].values.length <= 0) {
                }
                0++;
                // push@64
              }
              // push@64
            }
            if (reg9.2 == null) {
            }
          case 19:
          case 20:
          case 21:
          case 22:
            // alloc_array@333
            // <none>@334
            while (reg9.2.length > 0) {
              if (reg9.2.length <= 0) {
              }
              0++;
              // push@64
            }
        }
        e = new hxsl.TExpr@506(TSyntax(reg9.0, reg9.1, <none>(alloc_array([missing expr], 0))), e.t, e.p);
      case 1:
        var v = e.e.0;
        // get@2568
        var a = this.varMap.get(v);
        if (a != null) {
          // access@24981
          var acc = access(reg2, a, v.type, e.p, AIndex(a));
          if (v.type == [unknown enum variant]) {
            if (v.kind == [unknown enum variant]) {
              // isConst@26433
            }
          }
          if (!isConst(v)) {
          }
          e = acc;
        }
      case 5:
        if (e.e.0.constructorIndex == 4) {
          var e1 = e.e.1;
          var e2 = e.e.2;
          if (e.t.constructorIndex == 7) {
          }
          if (e1.e.constructorIndex == 21) {
            if (e1.e.constructorIndex == 21) {
              if (e1.t.constructorIndex == 7) {
                var name = e1.e.1;
                var expr = e1.e.0;
                var pos = -1;
                if (expr.t.constructorIndex == 13) {
                  while (expr.t.0.length > 0) {
                    if (expr.t.0.length <= 0) {
                    }
                    0++;
                    if (expr.t.0.array[0].name == name) {
                      pos = 0;
                      break;
                    }
                    // size@24919
                  }
                }
                if (0 > pos) {
                  // thrown@23
                  throw thrown("assert")
                }
                // mapExpr@24977
                expr = reg2.mapExpr(expr);
                // optimize@24985
                if (pos && 3 == 0) {
                } else {
                  // slice@67
                }
                // optimize@24985
                if (pos + 4 && 3 == 0) {
                } else {
                  // slice@67
                }
                // optimize@24985
                if (pos + 8 && 3 == 0) {
                } else {
                  // slice@67
                }
                // optimize@24985
                if (pos + 12 && 3 == 0) {
                } else {
                  // slice@67
                }
                alloc_array([missing expr], 0)[0] = new hxsl.TExpr@506(TBinop([unknown enum variant], new hxsl.TExpr@506(TSwiz(reg28, hxsl.$Flatten.SWIZ.slice(pos && 3, pos && 3 + 4)), TVec(4, [unknown enum variant]), e.p), new hxsl.TExpr@506(TArray(e2, new hxsl.TExpr@506(TConst(CInt(0)), [unknown enum variant], null)), TVec(4, [unknown enum variant]), null)), e.t, e.p);
                alloc_array([missing expr], 0)[1] = new hxsl.TExpr@506(TBinop([unknown enum variant], new hxsl.TExpr@506(TSwiz(reg62, hxsl.$Flatten.SWIZ.slice(pos + 4 && 3, pos + 4 && 3 + 4)), TVec(4, [unknown enum variant]), e.p), new hxsl.TExpr@506(TArray(e2, new hxsl.TExpr@506(TConst(CInt(1)), [unknown enum variant], null)), TVec(4, [unknown enum variant]), null)), e.t, e.p);
                alloc_array([missing expr], 0)[2] = new hxsl.TExpr@506(TBinop([unknown enum variant], new hxsl.TExpr@506(TSwiz(reg67, hxsl.$Flatten.SWIZ.slice(pos + 8 && 3, pos + 8 && 3 + 4)), TVec(4, [unknown enum variant]), e.p), new hxsl.TExpr@506(TArray(e2, new hxsl.TExpr@506(TConst(CInt(2)), [unknown enum variant], null)), TVec(4, [unknown enum variant]), null)), e.t, e.p);
                alloc_array([missing expr], 0)[3] = new hxsl.TExpr@506(TBinop([unknown enum variant], new hxsl.TExpr@506(TSwiz(reg72, hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), TVec(4, [unknown enum variant]), e.p), new hxsl.TExpr@506(TArray(e2, new hxsl.TExpr@506(TConst(CInt(3)), [unknown enum variant], null)), TVec(4, [unknown enum variant]), null)), e.t, e.p);
                e = new hxsl.TExpr@506(TBlock(hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), e.t, e.p);
              } else {
                // thrown@23
                throw thrown("assert")
              }
            } else {
              // thrown@23
              throw thrown("assert")
            }
          } else {
            switch (reg9.constructorIndex) {
              case 0:
              case 1:
              case 2:
              case 3:
              case 4:
                // alloc_array@333
                // <none>@334
                while (reg9.0.length > 0) {
                  if (reg9.0.length <= 0) {
                  }
                  0++;
                  // push@64
                }
              case 5:
              case 6:
              case 7:
                if (reg9.1 != null) {
                }
              case 8:
                // alloc_array@333
                // <none>@334
                while (reg9.1.length > 0) {
                  if (reg9.1.length <= 0) {
                  }
                  0++;
                  // push@64
                }
              case 9:
              case 10:
                if (reg9.2 != null) {
                }
              case 12:
                if (reg9.0 != null) {
                }
              case 13:
              case 11:
              case 16:
              case 17:
                // alloc_array@333
                // <none>@334
                while (reg9.0.length > 0) {
                  if (reg9.0.length <= 0) {
                  }
                  0++;
                  // push@64
                }
              case 18:
                // alloc_array@333
                // <none>@334
                while (reg9.1.length > 0) {
                  if (reg9.1.length <= 0) {
                  }
                  0++;
                  // alloc_array@333
                  // <none>@334
                  while (reg9.1.array[0].values.length > 0) {
                    if (reg9.1.array[0].values.length <= 0) {
                    }
                    0++;
                    // push@64
                  }
                  // push@64
                }
                if (reg9.2 == null) {
                }
              case 19:
              case 20:
              case 21:
              case 22:
                // alloc_array@333
                // <none>@334
                while (reg9.2.length > 0) {
                  if (reg9.2.length <= 0) {
                  }
                  0++;
                  // push@64
                }
            }
            e = new hxsl.TExpr@506(TSyntax(reg9.0, reg9.1, <none>(alloc_array([missing expr], 0))), e.t, e.p);
          }
        } else {
          switch (reg9.constructorIndex) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
              // alloc_array@333
              // <none>@334
              while (reg9.0.length > 0) {
                if (reg9.0.length <= 0) {
                }
                0++;
                // push@64
              }
            case 5:
            case 6:
            case 7:
              if (reg9.1 != null) {
              }
            case 8:
              // alloc_array@333
              // <none>@334
              while (reg9.1.length > 0) {
                if (reg9.1.length <= 0) {
                }
                0++;
                // push@64
              }
            case 9:
            case 10:
              if (reg9.2 != null) {
              }
            case 12:
              if (reg9.0 != null) {
              }
            case 13:
            case 11:
            case 16:
            case 17:
              // alloc_array@333
              // <none>@334
              while (reg9.0.length > 0) {
                if (reg9.0.length <= 0) {
                }
                0++;
                // push@64
              }
            case 18:
              // alloc_array@333
              // <none>@334
              while (reg9.1.length > 0) {
                if (reg9.1.length <= 0) {
                }
                0++;
                // alloc_array@333
                // <none>@334
                while (reg9.1.array[0].values.length > 0) {
                  if (reg9.1.array[0].values.length <= 0) {
                  }
                  0++;
                  // push@64
                }
                // push@64
              }
              if (reg9.2 == null) {
              }
            case 19:
            case 20:
            case 21:
            case 22:
              // alloc_array@333
              // <none>@334
              while (reg9.2.length > 0) {
                if (reg9.2.length <= 0) {
                }
                0++;
                // push@64
              }
          }
          e = new hxsl.TExpr@506(TSyntax(reg9.0, reg9.1, <none>(alloc_array([missing expr], 0))), e.t, e.p);
        }
      case 7:
        v = e.e.0;
        var init = e.e.1;
        e = if (v.type.constructorIndex == 13) {
          // size@24919
          // math_ceil@621
          var size = math_ceil(size(v.type) / 4);
          var v2 = new hxsl.TVar@438(allocVarId(), v.name, TArray(TVec(4, [unknown enum variant]), SConst(size)), v.kind, null, v.qualifiers);
          a = new hxsl._Flatten.Alloc@7000(v2, [unknown enum variant], 0, 0);
          if (init == null) {
          }
          new hxsl.TExpr@506(TVarDecl(v2, null), [unknown enum variant], e.p);
        } else {
          switch (reg9.constructorIndex) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
              while (reg9.0.length > 0) {
                if (reg9.0.length <= 0) {
                }
                0++;
              }
            case 5:
            case 6:
            case 7:
              if (reg9.1 != null) {
              }
            case 8:
              while (reg9.1.length > 0) {
                if (reg9.1.length <= 0) {
                }
                0++;
              }
            case 9:
            case 10:
              if (reg9.2 != null) {
              }
            case 12:
              if (reg9.0 != null) {
              }
            case 13:
            case 11:
            case 16:
            case 17:
              while (reg9.0.length > 0) {
                if (reg9.0.length <= 0) {
                }
                0++;
              }
            case 18:
              while (reg9.1.length > 0) {
                if (reg9.1.length <= 0) {
                }
                0++;
                while (reg9.1.array[0].values.length > 0) {
                  if (reg9.1.array[0].values.length <= 0) {
                  }
                  0++;
                }
              }
              if (reg9.2 == null) {
              }
            case 19:
            case 20:
            case 21:
            case 22:
              while (reg9.2.length > 0) {
                if (reg9.2.length <= 0) {
                }
                0++;
              }
          }
          new hxsl.TExpr@506(TSyntax(reg9.0, reg9.1, <none>(alloc_array([missing expr], 0))), e.t, e.p);
        };
      case 16:
        if (e.e.0.e.constructorIndex == 1) {
          v = e.e.0.e.0;
          var vp = e.e.0.p;
          var eindex = e.e.1;
          a = reg9.2.array[0];
          if (a != null) {
            if (v.type.constructorIndex != 16) {
              if (eindex.e.constructorIndex == 0) {
              }
              if (eindex.e.0.constructorIndex == 2) {
              }
            }
          }
          if (true) {
            switch (reg10.constructorIndex) {
              case 0:
              case 1:
              case 2:
              case 3:
              case 4:
                while (reg10.0.length > 0) {
                  if (reg10.0.length <= 0) {
                  }
                  0++;
                }
              case 5:
              case 6:
              case 7:
                if (reg10.1 != null) {
                }
              case 8:
                while (reg10.1.length > 0) {
                  if (reg10.1.length <= 0) {
                  }
                  0++;
                }
              case 9:
              case 10:
                if (reg10.2 != null) {
                }
              case 12:
                if (reg10.0 != null) {
                }
              case 13:
              case 11:
              case 16:
              case 17:
                while (reg10.0.length > 0) {
                  if (reg10.0.length <= 0) {
                  }
                  0++;
                }
              case 18:
                while (reg10.1.length > 0) {
                  if (reg10.1.length <= 0) {
                  }
                  0++;
                  while (reg10.1.array[0].values.length > 0) {
                    if (reg10.1.array[0].values.length <= 0) {
                    }
                    0++;
                  }
                }
                if (reg10.2 == null) {
                }
              case 19:
              case 20:
              case 21:
              case 22:
                while (reg10.2.length > 0) {
                  if (reg10.2.length <= 0) {
                  }
                  0++;
                }
            }
            e = new hxsl.TExpr@506(TSyntax(reg10.0, reg10.1, <none>(alloc_array([missing expr], 0))), e.t, e.p);
          } else {
            switch (v.type.constructorIndex) {
              default:
                throw reg10.2.array[0]
                switch (v.type.1.constructorIndex) {
                  default:
                    throw reg10.2.array[0]
                    switch (reg10.constructorIndex) {
                      case 0:
                      case 1:
                      case 2:
                      case 3:
                      case 4:
                        while (reg10.0.length > 0) {
                          if (reg10.0.length <= 0) {
                          }
                          0++;
                        }
                      case 5:
                      case 6:
                      case 7:
                        if (reg10.1 != null) {
                        }
                      case 8:
                        while (reg10.1.length > 0) {
                          if (reg10.1.length <= 0) {
                          }
                          0++;
                        }
                      case 9:
                      case 10:
                        if (reg10.2 != null) {
                        }
                      case 12:
                        if (reg10.0 != null) {
                        }
                      case 13:
                      case 11:
                      case 16:
                      case 17:
                        while (reg10.0.length > 0) {
                          if (reg10.0.length <= 0) {
                          }
                          0++;
                        }
                      case 18:
                        while (reg10.1.length > 0) {
                          if (reg10.1.length <= 0) {
                          }
                          0++;
                          while (reg10.1.array[0].values.length > 0) {
                            if (reg10.1.array[0].values.length <= 0) {
                            }
                            0++;
                          }
                        }
                        if (reg10.2 == null) {
                        }
                      case 19:
                      case 20:
                      case 21:
                      case 22:
                        while (reg10.2.length > 0) {
                          if (reg10.2.length <= 0) {
                          }
                          0++;
                        }
                    }
                    e = new hxsl.TExpr@506(TSyntax(reg10.0, reg10.1, <none>(alloc_array([missing expr], 0))), e.t, e.p);
                }
              case 15:
                var t = v.type.0;
                e = if (reg10.2) {
                  e;
                } else {
                  if (1 != 0) {
                  }
                  if (v.type.constructorIndex == 15) {
                    if (1 && 3 != 0) {
                      throw reg10.2.array[0]
                    }
                  }
                  var stride = 1 + 3 >> 2;
                  e;
                };
              case 16:
                t = v.type.0;
                switch (t.constructorIndex) {
                  default:
                    if (t.constructorIndex != 0) {
                    }
                    if (v.type.constructorIndex == 15) {
                      if (t.constructorIndex && 3 != 0) {
                        throw reg10.2.array[0]
                      }
                    }
                    stride = t.constructorIndex + 3 >> 2;
                    e = e;
                  case 1:
                    switch (reg10.constructorIndex) {
                      case 0:
                      case 1:
                      case 2:
                      case 3:
                      case 4:
                        while (reg10.0.length > 0) {
                          if (reg10.0.length <= 0) {
                          }
                          0++;
                        }
                      case 5:
                      case 6:
                      case 7:
                        if (reg10.1 != null) {
                        }
                      case 8:
                        while (reg10.1.length > 0) {
                          if (reg10.1.length <= 0) {
                          }
                          0++;
                        }
                      case 9:
                      case 10:
                        if (reg10.2 != null) {
                        }
                      case 12:
                        if (reg10.0 != null) {
                        }
                      case 13:
                      case 11:
                      case 16:
                      case 17:
                        while (reg10.0.length > 0) {
                          if (reg10.0.length <= 0) {
                          }
                          0++;
                        }
                      case 18:
                        while (reg10.1.length > 0) {
                          if (reg10.1.length <= 0) {
                          }
                          0++;
                          while (reg10.1.array[0].values.length > 0) {
                            if (reg10.1.array[0].values.length <= 0) {
                            }
                            0++;
                          }
                        }
                        if (reg10.2 == null) {
                        }
                      case 19:
                      case 20:
                      case 21:
                      case 22:
                        while (reg10.2.length > 0) {
                          if (reg10.2.length <= 0) {
                          }
                          0++;
                        }
                    }
                    e = new hxsl.TExpr@506(TSyntax(reg10.0, reg10.1, <none>(alloc_array([missing expr], 0))), e.t, e.p);
                }
            }
          }
        } else {
          switch (reg10.constructorIndex) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
              while (reg10.0.length > 0) {
                if (reg10.0.length <= 0) {
                }
                0++;
              }
            case 5:
            case 6:
            case 7:
              if (reg10.1 != null) {
              }
            case 8:
              while (reg10.1.length > 0) {
                if (reg10.1.length <= 0) {
                }
                0++;
              }
            case 9:
            case 10:
              if (reg10.2 != null) {
              }
            case 12:
              if (reg10.0 != null) {
              }
            case 13:
            case 11:
            case 16:
            case 17:
              while (reg10.0.length > 0) {
                if (reg10.0.length <= 0) {
                }
                0++;
              }
            case 18:
              while (reg10.1.length > 0) {
                if (reg10.1.length <= 0) {
                }
                0++;
                while (reg10.1.array[0].values.length > 0) {
                  if (reg10.1.array[0].values.length <= 0) {
                  }
                  0++;
                }
              }
              if (reg10.2 == null) {
              }
            case 19:
            case 20:
            case 21:
            case 22:
              while (reg10.2.length > 0) {
                if (reg10.2.length <= 0) {
                }
                0++;
              }
          }
          e = new hxsl.TExpr@506(TSyntax(reg10.0, reg10.1, <none>(alloc_array([missing expr], 0))), e.t, e.p);
        }
      case 21:
        expr = e.e.0;
        name = e.e.1;
        pos = -1;
        if (expr.t.constructorIndex == 13) {
          while (expr.t.0.length > 0) {
            if (expr.t.0.length <= 0) {
            }
            0++;
            if (expr.t.0.array[0].name == name) {
              pos = 0;
              break;
            }
          }
        }
        if (0 > pos) {
          throw expr.t.0.array[0]
        }
        switch (e.t.constructorIndex) {
          default:
            throw expr.t.0.array[0]
            e = new hxsl.TExpr@506(TSwiz(new hxsl.TExpr@506(TArray(e, new hxsl.TExpr@506(TConst(CInt(pos >> 2)), [unknown enum variant], e.p)), TVec(4, [unknown enum variant]), e.p), hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), [unknown enum variant], e.p);
          case 5:
            if (e.t.1.constructorIndex == 1) {
              size = e.t.0;
              var idx = pos >> 2;
              var idx2 = pos + size - 1 >> 2;
              e = if (idx == idx2) {
                if (size == 4) {
                }
                if (pos && 3 == 0) {
                  new hxsl.TExpr@506(TArray(e, new hxsl.TExpr@506(TConst(CInt(pos >> 2)), [unknown enum variant], e.p)), TVec(4, [unknown enum variant]), e.p);
                } else {
                  if (size == 1) {
                  }
                  new hxsl.TExpr@506(TSwiz(e, hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), TVec(size, [unknown enum variant]), e.p);
                };
              } else {
                var k = idx2 << 2 - pos;
                switch (size) {
                  default:
                    throw expr.t.0.array[0]
                    var type = [unknown enum variant];
                  case 3:
                    type = [unknown enum variant];
                  case 4:
                    type = [unknown enum variant];
                }
                if (k == 4) {
                }
                if (pos && 3 == 0) {
                } else {
                  if (k == 1) {
                  }
                }
                if (size - k == 4) {
                }
                if (pos + k && 3 == 0) {
                } else {
                  if (size - k == 1) {
                  }
                }
                alloc_array([missing expr], 0)[0] = new hxsl.TExpr@506(TSwiz(reg27, hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), TVec(k, [unknown enum variant]), e.p);
                alloc_array([missing expr], 0)[1] = new hxsl.TExpr@506(TSwiz(reg55, hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), TVec(size - k, [unknown enum variant]), e.p);
                new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal(type), [unknown enum variant], e.p), hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), e.t, e.p);
              };
            } else {
              throw expr.t.0.array[0]
            }
          case 7:
            if (pos && 3 == 0) {
            }
            if (pos + 4 && 3 == 0) {
            }
            if (pos + 8 && 3 == 0) {
            }
            if (pos + 12 && 3 == 0) {
            }
            alloc_array([missing expr], 0)[0] = new hxsl.TExpr@506(TSwiz(reg27, hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), TVec(4, [unknown enum variant]), e.p);
            alloc_array([missing expr], 0)[1] = new hxsl.TExpr@506(TSwiz(reg55, hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), TVec(4, [unknown enum variant]), e.p);
            alloc_array([missing expr], 0)[2] = new hxsl.TExpr@506(TSwiz(reg62, hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), TVec(4, [unknown enum variant]), e.p);
            alloc_array([missing expr], 0)[3] = new hxsl.TExpr@506(TSwiz(reg64, hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), TVec(4, [unknown enum variant]), e.p);
            e = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], e.p), hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), e.t, e.p);
          case 8:
            if (pos && 3 == 0) {
            }
            if (pos + 4 && 3 == 0) {
            }
            if (pos + 8 && 3 == 0) {
            }
            alloc_array([missing expr], 0)[0] = new hxsl.TExpr@506(TSwiz(reg27, hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), TVec(4, [unknown enum variant]), e.p);
            alloc_array([missing expr], 0)[1] = new hxsl.TExpr@506(TSwiz(reg55, hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), TVec(4, [unknown enum variant]), e.p);
            alloc_array([missing expr], 0)[2] = new hxsl.TExpr@506(TSwiz(reg62, hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), TVec(4, [unknown enum variant]), e.p);
            e = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], e.p), hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), e.t, e.p);
          case 9:
            size = e.t.0;
            alloc_array([missing expr], 0)[0] = new hxsl.TExpr@506(TSwiz(new hxsl.TExpr@506(TArray(e, new hxsl.TExpr@506(TConst(CInt(pos >> 2)), [unknown enum variant], e.p)), TVec(4, [unknown enum variant]), e.p), hxsl.$Flatten.SWIZ.slice(pos + 12 && 3, pos + 12 && 3 + 4)), [unknown enum variant], e.p);
            e = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TVec(size, [unknown enum variant]), e.p), <none>(alloc_array([missing expr], 0))), e.t, e.p);
        }
    }
    return expr;
  }

  function mkInt(pos: Int, _: other): hxsl.TExpr {
    return new hxsl.TExpr@506(TConst(CInt(v)), [unknown enum variant], pos);
  }

  function readIndex(index: hxsl._Flatten.Alloc, pos: Int, _: other): hxsl.TExpr {
    var offs = if (a.t == null) {
      a.pos;
    } else {
      a.pos >> 2;
    };
    return new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(a.g), a.g.type, pos), new hxsl.TExpr@506(TConst(CInt(offs + index)), [unknown enum variant], pos)), TVec(4, a.t), pos);
  }

  function readOffset(stride: hxsl._Flatten.Alloc, delta: Int, index: hxsl.TExpr, pos: Int, _: other): hxsl.TExpr {
    index = if (a.g.type.constructorIndex == 16) {
      index;
    } else {
      if (a.t == null) {
      }
      a.pos >> 2 + index;
    };
    // mkAdd@24975
    var offset = this.mkAdd(delta, index, pos);
    return new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(a.g), a.g.type, pos), offset), TVec(4, a.t), pos);
  }

  function access(t: hxsl._Flatten.Alloc, pos: other, acc: other, _: other): hxsl.TExpr {
    switch (t.constructorIndex) {
      default:
        // isTexture@24995
        if (isTexture(t)) {
          switch (acc.constructorIndex) {
            case 0:
              if (acc.0.t == null) {
              }
              var e = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), new hxsl.TExpr@506(TConst(CInt(acc.0.pos >> 2)), [unknown enum variant], pos)), TVec(4, acc.0.t), pos);
            case 1:
              if (acc.0.g.type.constructorIndex == 16) {
              } else {
                if (acc.0.t == null) {
                }
              }
              // mkAdd@24975
              e = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), reg5.mkAdd(acc.2, acc.0.pos >> 2, pos)), TVec(4, acc.0.t), pos);
          }
          e.t = t;
          return e;
        }
        // varSize@24989
        var size = reg5.varSize(t, a.t);
        if (size > 4) {
          // toString@26438
          // __add__@21
          // t@24944
          return t("Access not supported for " + toString(t), null);
        }
        switch (acc.constructorIndex) {
          case 0:
            if (acc.0.t == null) {
            }
            e = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), new hxsl.TExpr@506(TConst(CInt(acc.0.pos >> 2)), [unknown enum variant], pos)), TVec(4, acc.0.t), pos);
          case 1:
            if (acc.0.g.type.constructorIndex == 16) {
            } else {
              if (acc.0.t == null) {
              }
            }
            // mkAdd@24975
            e = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), reg5.mkAdd(acc.2, acc.0.pos >> 2, pos)), TVec(4, acc.0.t), pos);
        }
        if (size == 4) {
          if (a.pos == -1) {
            [missing expr][0] = new hxsl.TExpr@506(TConst(CFloat(0)), [unknown enum variant], pos);
            return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun([missing expr]), pos), [missing expr]), TVec(4, [unknown enum variant]), pos);
          }
        } else {
          // alloc_array@333
          // <none>@334
          var sw = <none>(alloc_array([missing expr], 0));
          while (size > 0) {
            var i = 0;
            i++;
            if (hxsl.$Tools.SWIZ.length <= i + a.pos && 3) {
            }
            // push@64
          }
          e = new hxsl.TExpr@506(TSwiz(e, sw), t, pos);
        }
        switch (t.constructorIndex) {
          case 5:
            if (t.1.constructorIndex == 0) {
              size = t.0;
              e.t = TVec(size, [unknown enum variant]);
              alloc_array([missing expr], 0)[0] = [unknown enum variant];
              alloc_array([missing expr], 0)[1] = [unknown enum variant];
              alloc_array([missing expr], 0)[2] = [unknown enum variant];
              if (sw.length <= size - 2) {
              }
              alloc_array([missing expr], 0)[0] = e;
              e = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal(sw.array[size - 2]), TFun(sw), pos), sw), t, pos);
            }
          case 18:
            e.t = TVec(2, [unknown enum variant]);
            // floatBitsToUint@24983
            e = reg5.floatBitsToUint(e);
          case 1:
            e.t = [unknown enum variant];
            // floatBitsToInt@24982
            e = reg5.floatBitsToInt(e);
        }
        return e;
        alloc_array([missing expr], 0)[0] = new hxsl.TExpr@506(TGlobal(sw.array[size - 2]), TFun(sw), pos);
        return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun(sw), pos), sw), [unknown enum variant], pos);
        switch (acc.constructorIndex) {
          case 0:
            if (acc.0.t == null) {
            }
          case 1:
            if (acc.0.g.type.constructorIndex == 16) {
            } else {
              if (acc.0.t == null) {
              }
            }
            // mkAdd@24975
        }
        switch (acc.constructorIndex) {
          case 0:
            if (acc.0.t == null) {
            }
          case 1:
            if (acc.0.g.type.constructorIndex == 16) {
            } else {
              if (acc.0.t == null) {
              }
            }
            // mkAdd@24975
        }
        switch (acc.constructorIndex) {
          case 0:
            if (acc.0.t == null) {
            }
          case 1:
            if (acc.0.g.type.constructorIndex == 16) {
            } else {
              if (acc.0.t == null) {
              }
            }
            // mkAdd@24975
        }
        switch (acc.constructorIndex) {
          case 0:
            if (acc.0.t == null) {
            }
          case 1:
            if (acc.0.g.type.constructorIndex == 16) {
            } else {
              if (acc.0.t == null) {
              }
            }
            // mkAdd@24975
        }
        alloc_array([missing expr], 0)[0] = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), reg5.mkAdd(acc.2, acc.0.pos >> 2, pos)), TVec(4, acc.0.t), pos);
        alloc_array([missing expr], 0)[1] = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), reg5.mkAdd(acc.2, acc.0.pos >> 2 + 1, pos)), TVec(4, acc.0.t), pos);
        alloc_array([missing expr], 0)[2] = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), reg5.mkAdd(acc.2, acc.0.pos >> 2 + 2, pos)), TVec(4, acc.0.t), pos);
        alloc_array([missing expr], 0)[3] = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), reg5.mkAdd(acc.2, acc.0.pos >> 2 + 3, pos)), TVec(4, acc.0.t), pos);
        return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun(sw), pos), sw), [unknown enum variant], pos);
        switch (acc.constructorIndex) {
          case 0:
            if (acc.0.t == null) {
            }
          case 1:
            if (acc.0.g.type.constructorIndex == 16) {
            } else {
              if (acc.0.t == null) {
              }
            }
            // mkAdd@24975
        }
        switch (acc.constructorIndex) {
          case 0:
            if (acc.0.t == null) {
            }
          case 1:
            if (acc.0.g.type.constructorIndex == 16) {
            } else {
              if (acc.0.t == null) {
              }
            }
            // mkAdd@24975
        }
        switch (acc.constructorIndex) {
          case 0:
            if (acc.0.t == null) {
            }
          case 1:
            if (acc.0.g.type.constructorIndex == 16) {
            } else {
              if (acc.0.t == null) {
              }
            }
            // mkAdd@24975
        }
        alloc_array([missing expr], 0)[0] = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), reg5.mkAdd(acc.2, acc.0.pos >> 2, pos)), TVec(4, acc.0.t), pos);
        alloc_array([missing expr], 0)[1] = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), reg5.mkAdd(acc.2, acc.0.pos >> 2 + 1, pos)), TVec(4, acc.0.t), pos);
        alloc_array([missing expr], 0)[2] = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), reg5.mkAdd(acc.2, acc.0.pos >> 2 + 2, pos)), TVec(4, acc.0.t), pos);
        return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun(sw), pos), sw), [unknown enum variant], pos);
        var vl = t.0;
        size = 0;
        while (vl.length > 0) {
          if (vl.length <= 0) {
            var v = null;
          }
          v = vl.array[0];
          0++;
          // varSize@24989
          size = size + reg5.varSize(v.type, a.t);
        }
        // math_ceil@621
        var stride = math_ceil(size / 4);
        // alloc_array@333
        // <none>@334
        var earr = <none>(alloc_array([missing expr], 0));
        while (stride > 0) {
          i = 0;
          i++;
          switch (acc.constructorIndex) {
            case 0:
              if (acc.0.t == null) {
              }
            case 1:
              if (acc.0.g.type.constructorIndex == 16) {
              }
              if (acc.0.t == null) {
              }
              // mkAdd@24975
          }
          // push@64
        }
        return new hxsl.TExpr@506(TArrayDecl(earr), TArray(TVec(4, [unknown enum variant]), SConst(reg29)), pos);
        if (t.1.constructorIndex == 0) {
          var len = t.1.0;
          t = t.0;
          stride = a.size / len;
          // alloc_array@333
          // <none>@334
          earr = <none>(alloc_array([missing expr], 0));
          while (len > 0) {
            i = 0;
            i++;
            a = new hxsl._Flatten.Alloc@7000(a.g, a.t, a.pos + stride * i, stride);
          }
          return new hxsl.TExpr@506(TArrayDecl(earr), t, pos);
        }
        if (isTexture(t)) {
          switch (acc.constructorIndex) {
            case 0:
              if (acc.0.t == null) {
              }
              e = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), new hxsl.TExpr@506(TConst(CInt(acc.0.pos >> 2)), [unknown enum variant], pos)), TVec(4, acc.0.t), pos);
            case 1:
              if (acc.0.g.type.constructorIndex == 16) {
              } else {
                if (acc.0.t == null) {
                }
              }
              e = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos)), TVec(4, acc.0.t), pos);
          }
          return e;
        }
        if (acc.1 > 4) {
          return vl.array[0];
        }
        switch (acc.constructorIndex) {
          case 0:
            if (acc.0.t == null) {
            }
            e = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), new hxsl.TExpr@506(TConst(CInt(acc.0.pos >> 2)), [unknown enum variant], pos)), TVec(4, acc.0.t), pos);
          case 1:
            if (acc.0.g.type.constructorIndex == 16) {
            } else {
              if (acc.0.t == null) {
              }
            }
            e = new hxsl.TExpr@506(TArray(new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos), new hxsl.TExpr@506(TVar(acc.0.g), acc.0.g.type, pos)), TVec(4, acc.0.t), pos);
        }
        if (acc.1 == 4) {
          if (a.pos == -1) {
            alloc_array([missing expr], 0)[0] = new hxsl.TExpr@506(TConst(CFloat(0)), [unknown enum variant], pos);
            return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun(earr), pos), earr), TVec(4, [unknown enum variant]), pos);
          }
        } else {
          while (acc.1 > 0) {
            i = 0;
            i++;
            if (hxsl.$Tools.SWIZ.length <= i + a.pos && 3) {
            }
          }
          e = new hxsl.TExpr@506(TSwiz(e, earr), t, pos);
        }
        switch (t.constructorIndex) {
          case 5:
            if (t.1.constructorIndex == 0) {
              size = t.0;
              alloc_array([missing expr], 0)[0] = [unknown enum variant];
              alloc_array([missing expr], 0)[1] = [unknown enum variant];
              alloc_array([missing expr], 0)[2] = [unknown enum variant];
              if (earr.length <= size - 2) {
              }
              alloc_array([missing expr], 0)[0] = e;
              e = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal(earr.array[size - 2]), TFun(earr), pos), earr), t, pos);
            }
          case 18:
            e = e;
          case 1:
            e = e;
        }
        return e;
        return new hxsl.TExpr@506(TVar(a.g), t, pos);
    }
  }

  function floatBitsToInt(_: hxsl.TExpr): hxsl.TExpr {
    [missing expr][0] = e;
    return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun([missing expr]), e.p), [missing expr]), [unknown enum variant], e.p);
  }

  function floatBitsToUint(_: hxsl.TExpr): hxsl.TExpr {
    [missing expr][0] = e;
    return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun([missing expr]), e.p), [missing expr]), [unknown enum variant], e.p);
  }

  function toInt(_: hxsl.TExpr): hxsl.TExpr {
    if (e.t == [unknown enum variant]) {
      return e;
    }
    [missing expr][0] = e;
    return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun([missing expr]), e.p), [missing expr]), [unknown enum variant], e.p);
  }

  function optimize(_: hxsl.TExpr): hxsl.TExpr {
    switch (e.e.constructorIndex) {
      case 8:
        if (e.e.0.e.constructorIndex == 2) {
          if (e.e.0.e.0.constructorIndex == 53) {
            if (e.e.1.length == 1) {
              if (e.e.1.length <= 0) {
              }
              if (e.e.1.array[0].e.constructorIndex == 8) {
                if (e.e.1.array[0].e.0.e.constructorIndex == 2) {
                  if (e.e.1.array[0].e.0.e.0.constructorIndex == 52) {
                    var args = e.e.1.array[0].e.1;
                    var rem = 0;
                    var size = 0;
                    while (4 > size) {
                      if (args.length <= args.length - 1 - rem) {
                      }
                      var t = args.array[args.length - 1 - rem].t;
                      // varSize@24989
                      size = size + this.varSize(t, [unknown enum variant]);
                      rem++;
                    }
                    if (size == 4) {
                      var i = 0;
                      while (rem > i) {
                        i++;
                        // pop@63
                      }
                      if (e.e.constructorIndex == 8) {
                        e = e.e.0;
                        var emat = e;
                      } else {
                        // thrown@23
                        throw thrown("assert")
                      }
                      return new hxsl.TExpr@506(TCall(emat, args), e.t, e.p);
                    }
                  }
                }
              }
            }
          }
        }
      case 16:
        if (e.e.0.e.constructorIndex == 17) {
          if (e.e.1.e.constructorIndex == 0) {
            if (e.e.1.e.0.constructorIndex == 2) {
              i = e.e.1.e.0.0;
              var el = e.e.0.e.0;
              if (0 <= i) {
                if (el.length > i) {
                  if (el.length <= i) {
                  }
                  return el.array[i];
                }
              }
              // t@24944
            }
          }
        }
    }
    return e;
  }

  function packTextures(vars: <none>, t: hl.types.ArrayObj, _: other): hl.types.ArrayObj {
    var alloc = new hl.types.ArrayObj@45();
    var g = new hxsl.TVar@438(allocVarId(), name, t, [unknown enum variant], null, null);
    var pos = 0;
    while (vars.length > 0) {
      if (vars.length <= 0) {
        var v = null;
      }
      v = vars.array[0];
      0++;
      var count = 1;
      if (![missing expr]) {
        switch (v.type.constructorIndex) {
          default:
            continue;
            if (v.type.1.constructorIndex == 0) {
              var n = v.type.1.0;
              var t2 = v.type.0;
              if ([missing expr]) {
                count = n;
                break;
              }
              continue;
              break;
            }
            continue;
          case 17:
            if (t.constructorIndex == 10) {
              if (t.0.constructorIndex == 1) {
              }
            }
            if (t.1 != false) {
              continue;
            }
        }
      }
      var a = new hxsl._Flatten.Alloc@7000(g, null, pos, count);
      if (v.qualifiers != null) {
        while (v.qualifiers.length > 0) {
          if (v.qualifiers.length <= 0) {
            var q = null;
          }
          q = v.qualifiers.array[0];
          0++;
          if (q.constructorIndex == 12) {
            name = q.0;
            while (count > 0) {
              var i = 0;
              i++;
              if (null.length <= pos + i) {
              }
              null.array[pos + i] = name;
            }
          }
        }
      }
      pos = pos + reg30;
    }
    if (null.length > 0) {
      while (pos > 0) {
        i = 0;
        i++;
        if (null.length <= i) {
        }
        if (null.array[i] == null) {
          if (null.length <= i) {
          }
          null.array[i] = "";
        }
      }
      if (g.qualifiers == null) {
      }
    }
    if (alloc.length > 0) {
    }
    return alloc;
  }

  function packBuffers(vars: <none>, kind: hl.types.ArrayObj, _: other) {
    var alloc = new hl.types.ArrayObj@45();
    var g = new hxsl.TVar@438(allocVarId(), name, [unknown enum variant], [unknown enum variant], null, null);
    while (vars.length > 0) {
      if (vars.length <= 0) {
        var v = null;
      }
      v = vars.array[0];
      0++;
      if (v.type.constructorIndex == 16) {
        if (v.type.1.constructorIndex == 0) {
          var size = v.type.1.0;
          var t = v.type.0;
          var k = v.type.2;
          if (kind == k) {
            switch (t.constructorIndex) {
              default:
                var bt = TBuffer(TVec(4, [unknown enum variant]), SConst(size * 0), k);
              case 1:
                switch (kind.constructorIndex) {
                  case 1:
                }
                if (true) {
                  bt = v.type;
                }
                bt = TBuffer(TVec(4, [unknown enum variant]), SConst(size * 0), k);
            }
            var vbuf = new hxsl.TVar@438(allocVarId(), v.name, bt, [unknown enum variant], null, null);
            var a = new hxsl._Flatten.Alloc@7000(vbuf, null, alloc.length, 1);
          }
        }
      }
    }
  }

  function pack(kind: <none>, vars: other, t: hl.types.ArrayObj, _: other): hxsl.TVar {
    var alloc = new hl.types.ArrayObj@45();
    var apos = 0;
    var g = new hxsl.TVar@438(allocVarId(), name, TVec(0, t), kind, null, null);
    while (vars.length > 0) {
      if (vars.length <= 0) {
        var v = null;
      }
      v = vars.array[0];
      0++;
      if (![missing expr]) {
      }
      if (v.type.constructorIndex == 16) {
        continue;
      }
      if (v.type.constructorIndex == 15) {
        t = v.type.0;
        if ([missing expr]) {
          continue;
        }
      }
      if (v.type.constructorIndex == 0) {
        var a = new hxsl._Flatten.Alloc@7000(g, t, -1, v.type.constructorIndex);
        continue;
      }
      var best = null;
      while (alloc.length > 0) {
        if (alloc.length <= 0) {
          a = null;
        }
        a = alloc.array[0];
        0++;
        if (a.v == null) {
          if (v.type.constructorIndex <= a.size) {
            if (best != null) {
            }
            if (best.size > a.size) {
              best = a;
            }
          }
        }
      }
      if (best != null) {
        var free = best.size - v.type.constructorIndex;
        if (free > 0) {
          a = new hxsl._Flatten.Alloc@7000(g, t, best.pos + v.type.constructorIndex, free);
        }
      }
      a = new hxsl._Flatten.Alloc@7000(g, t, apos, v.type.constructorIndex);
      apos = apos + v.type.constructorIndex;
      var pad = 4 - v.type.constructorIndex % 4 % 4;
      if (pad > 0) {
        a = new hxsl._Flatten.Alloc@7000(g, t, apos, pad);
        apos = apos + pad;
      }
    }
    if (apos > 0) {
    }
    return g;
  }

  function varSize(t: other, _: other): Int {
    switch (v.constructorIndex) {
      default:
        // toString@26438
        // __add__@21
        // string@388
        // __add__@21
        // thrown@23
        throw thrown(toString(v) + " size unknown for type " + string(t))
        if (t == [unknown enum variant]) {
          return 1;
        }
        // toString@26438
        // __add__@21
        // string@388
        // __add__@21
        // thrown@23
        throw thrown(toString(v) + " size unknown for type " + string(t))
        var n = v.0;
        var t2 = v.1;
        if (t == t2) {
          return n;
        }
        // toString@26438
        // __add__@21
        // string@388
        // __add__@21
        // thrown@23
        throw thrown(toString(v) + " size unknown for type " + string(t))
        if (t == [unknown enum variant]) {
          return 16;
        }
        // toString@26438
        // __add__@21
        // string@388
        // __add__@21
        // thrown@23
        throw thrown(toString(v) + " size unknown for type " + string(t))
        if (t == [unknown enum variant]) {
          return 12;
        }
        // toString@26438
        // __add__@21
        // string@388
        // __add__@21
        // thrown@23
        throw thrown(toString(v) + " size unknown for type " + string(t))
        n = v.0;
        return n;
        var vl = v.0;
        var size = 0;
        while (vl.length > 0) {
          if (vl.length <= 0) {
            v = null;
          }
          v = vl.array[0];
          0++;
          // varSize@24989
          size = size + this.varSize(v.type, t);
        }
        return size;
        if (v.1.constructorIndex == 0) {
          n = v.1.0;
          var at = v.0;
          // varSize@24989
          return this.varSize(at, t) * n;
        }
        // toString@26438
        // __add__@21
        // string@388
        // __add__@21
        // thrown@23
        throw thrown(toString(v) + " size unknown for type " + string(t))
        return 2;
        return 1;
    }
  }

  function varSize4Bytes(t: other, _: other): Int {
    switch (v.constructorIndex) {
      default:
        // varSize@24989
        return this.varSize(v, t);
        if (v.0 == 4) {
          return 1;
        }
        // toString@26438
        // __add__@21
        // string@388
        // __add__@21
        // thrown@23
        throw thrown(toString(v) + " 4 bytes size unknown for type" + string(t))
        var vl = v.0;
        var size = 0;
        while (vl.length > 0) {
          if (vl.length <= 0) {
            v = null;
          }
          v = vl.array[0];
          0++;
          // varSize4Bytes@24990
          size = size + this.varSize4Bytes(v.type, t);
        }
        return size;
        if (v.1.constructorIndex == 0) {
          var n = v.1.0;
          var at = v.0;
          // varSize4Bytes@24990
          return this.varSize4Bytes(at, t) * n;
        }
        // varSize@24989
        return this.varSize(v, t);
    }
  }

  function addTextureFormat(arr: other, rw: Bool, _: other) {
    rw = if (rw == null) {
      0;
    } else {
      rw;
    };
    while (this.textureFormats.length > 0) {
      if (this.textureFormats.length <= 0) {
        var f = null;
      }
      f = this.textureFormats.array[0];
      0++;
      if (f.dim == dim) {
        if (f.arr == arr) {
          if (f.rw == rw) {
            return;
          }
        }
      }
    }
    // push@64
  }

  function gatherVar(_: hxsl.TVar) {
    switch (v.type.constructorIndex) {
      case 10:
        var dim = v.type.0;
        var arr = v.type.1;
        var chans = if (v.type.constructorIndex == 11) {
          v.type.2;
        } else {
          0;
        };
        // addTextureFormat@24991
        this.addTextureFormat(dim, arr, rw);
      case 11:
        dim = v.type.0;
        arr = v.type.1;
        chans = if (v.type.constructorIndex == 11) {
          v.type.2;
        } else {
          0;
        };
        // addTextureFormat@24991
        this.addTextureFormat(dim, arr, rw);
      case 13:
        var vl = v.type.0;
        while (vl.length > 0) {
          if (vl.length <= 0) {
            v = null;
          }
          v = vl.array[0];
          0++;
          // gatherVar@24992
          this.gatherVar(v);
        }
        return;
        var type = v.type.0;
        switch (type.constructorIndex) {
          case 10:
            dim = type.0;
            arr = type.1;
            // addTextureFormat@24991
            this.addTextureFormat(dim, arr, 0);
          case 11:
            dim = type.0;
            arr = type.1;
            chans = type.2;
            // addTextureFormat@24991
            this.addTextureFormat(dim, arr, chans);
        }
      case 17:
        // addTextureFormat@24991
        this.addTextureFormat([unknown enum variant], false, null);
    }
    switch (v.kind.constructorIndex) {
      default:
        // push@64
      case 0:
        // hasQualifier@26436
        if (hasQualifier(v, [unknown enum variant])) {
          // push@64
        } else {
          // push@64
        }
      case 2:
        // push@64
    }
  }
}

static function <none>(t1: other, t2: other): Int {
  if (t1.rw != t2.rw) {
    return t1.rw - t2.rw;
  }
  if (t1.arr != t2.arr) {
    if (t1.arr) {
      return 1;
    }
    return -1;
  }
  return t1.dim.constructorIndex - t2.dim.constructorIndex;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(x: Int, y: Int): Int {
  return x + y;
}

static function <none>(x: Int, y: Int): Int {
  return x * y;
}

