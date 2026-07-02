// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$AstTools extends hl.Class {
  var defPos: other;

  dynamic function makeFloat(): hxsl.TExpr {
    if (null != null) {
    }
    return new hxsl.TExpr@506(TConst(CFloat(float)), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
  }

  dynamic function makeInt(): hxsl.TExpr {
    if (null != null) {
    }
    return new hxsl.TExpr@506(TConst(CInt(int)), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
  }

  dynamic function makeExpr(type: other, pos: other): hxsl.TExpr {
    if (pos != null) {
    }
    return new hxsl.TExpr@506(def, type, hrt.shgraph.$AstTools.defPos);
  }

  dynamic function getFullName(): <none> {
    var name = tvar.name;
    if (tvar.parent != null) {
      // getFullName@29179
      // __add__@21
      // __add__@21
      name = getFullName(tvar.parent) + "." + name;
    }
    return name;
  }

  dynamic function removeFromParent() {
    var parent = tvar.parent;
    if (parent != null) {
      if (parent.type.constructorIndex == 13) {
        var arr = parent.type.0;
        // remove@74
        if (arr.length == 0) {
          // removeFromParent@29180
          removeFromParent(parent);
        }
      } else {
        // thrown@23
        throw thrown("parent must be a TStruct")
      }
    }
    tvar.parent = null;
  }

  dynamic function makeAssign(from: hxsl.TExpr): hxsl.TExpr {
    if (null != null) {
    }
    return new hxsl.TExpr@506(TBinop([unknown enum variant], to, from), to.t, hrt.shgraph.$AstTools.defPos);
  }

  dynamic function makeBinop(op: other, b: hxsl.TExpr): hxsl.TExpr {
    if (null != null) {
    }
    return new hxsl.TExpr@506(TBinop(op, a, b), a.t, hrt.shgraph.$AstTools.defPos);
  }

  dynamic function makeVar(pos: other): hxsl.TExpr {
    if (pos != null) {
    }
    return new hxsl.TExpr@506(TVar(v), v.type, hrt.shgraph.$AstTools.defPos);
  }

  dynamic function makeGlobalCall(args: hl.types.ArrayObj, retType: other): hxsl.TExpr {
    if (null != null) {
    }
    if (null != null) {
    }
    return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal(global), [unknown enum variant], hrt.shgraph.$AstTools.defPos), args), retType, hrt.shgraph.$AstTools.defPos);
  }

  dynamic function makePos(): other {
    return {file: "", max: 0, min: 0};
  }

  dynamic function makeDynamic(value: Dynamic): hxsl.TExpr {
    switch (type.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("unsupported type " + string(type))
        if ([missing expr]) {
        }
        if (null != null) {
        }
        return new hxsl.TExpr@506(TConst(CInt(0)), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
        if ([missing expr]) {
        }
        if (null != null) {
        }
        return new hxsl.TExpr@506(TConst(CFloat(0)), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
        if (type.1.constructorIndex == 1) {
          var size = type.0;
          // isOfType@387
          if (isOfType(value, hl.types.$ArrayBase)) {
          }
          if (value["length"] == size) {
          } else {
            // alloc_bytes@14396
            // allocF64@57
            var _ = 0;
            while (size > _) {
              _++;
              // push@166
            }
          }
          switch (reg21.length) {
            default:
              // itos@24
              // __alloc__@16
              // __add__@21
              // thrown@23
              throw thrown("Can't create a vector of size " + reg21.length)
            case 3:
            case 4:
          }
          // alloc_array@333
          // <none>@334
          while (allocF64(alloc_bytes(0), 0).length > 0) {
            if (allocF64(alloc_bytes(0), 0).length <= 0) {
            }
            0++;
            if (null != null) {
            }
            // push@64
          }
          if (null != null) {
          }
          if (null != null) {
          }
          return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 0))), TVec(allocF64(alloc_bytes(0), 0).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("unsupported type " + string(type))
    }
  }

  dynamic function makeVarDecl(init: hxsl.TExpr): hxsl.TExpr {
    if (null != null) {
    }
    return new hxsl.TExpr@506(TVarDecl(v, init), v.type, hrt.shgraph.$AstTools.defPos);
  }

  dynamic function makeVecExpr(ctor: other): hxsl.TExpr {
    if (ctor != null) {
      ctor = ctor;
    } else {
      switch (values.length) {
        default:
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Can't create a vector of size " + values.length)
          ctor = [unknown enum variant];
        case 3:
          ctor = [unknown enum variant];
        case 4:
          ctor = [unknown enum variant];
      }
    }
    if (null != null) {
    }
    if (null != null) {
    }
    return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal(ctor), [unknown enum variant], hrt.shgraph.$AstTools.defPos), values), TVec(values.length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
  }

  dynamic function makeIf(inner: hxsl.TExpr, other: hxsl.TExpr, pos: other, type: other): hxsl.TExpr {
    if (type == null) {
    }
    if (pos != null) {
    }
    if (hrt.shgraph.$AstTools.defPos != null) {
    }
    return new hxsl.TExpr@506(TIf(cond, inner, other), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
  }

  dynamic function makeEq(b: hxsl.TExpr): hxsl.TExpr {
    if (null != null) {
    }
    return new hxsl.TExpr@506(TBinop([unknown enum variant], a, b), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
  }

  dynamic function makeSwizzle(components: hl.types.ArrayObj): hxsl.TExpr {
    if (components.length == 1) {
    }
    if (null != null) {
    }
    return new hxsl.TExpr@506(TSwiz(e, components), TVec(components.length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
  }

  dynamic function makeVec(): hxsl.TExpr {
    switch (values.length) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Can't create a vector of size " + values.length)
        var ctor = [unknown enum variant];
      case 3:
        ctor = [unknown enum variant];
      case 4:
        ctor = [unknown enum variant];
    }
    // alloc_array@333
    // <none>@334
    var params = <none>(alloc_array([missing expr], 0));
    while (values.length > 0) {
      if (values.length <= 0) {
        var v = 0;
      }
      v = values.bytes[0 << 3];
      0++;
      if (null != null) {
      }
      // push@64
    }
    if (null != null) {
    }
    if (null != null) {
    }
    return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal(ctor), [unknown enum variant], hrt.shgraph.$AstTools.defPos), params), TVec(values.length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
  }
}

class hrt.shgraph.AstTools {
  static var defPos: other;

  static function makeFloat(float: Float): hxsl.TExpr {
    if (null != null) {
    }
    return new hxsl.TExpr@506(TConst(CFloat(float)), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
  }

  static function makeInt(int: Int): hxsl.TExpr {
    if (null != null) {
    }
    return new hxsl.TExpr@506(TConst(CInt(int)), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
  }

  static function makeExpr(def: other, type: other, pos: other): hxsl.TExpr {
    if (pos != null) {
    }
    return new hxsl.TExpr@506(def, type, hrt.shgraph.$AstTools.defPos);
  }

  static function getFullName(tvar: hxsl.TVar): <none> {
    var name = tvar.name;
    if (tvar.parent != null) {
      // getFullName@29179
      // __add__@21
      // __add__@21
      name = getFullName(tvar.parent) + "." + name;
    }
    return name;
  }

  static function removeFromParent(tvar: hxsl.TVar) {
    var parent = tvar.parent;
    if (parent != null) {
      if (parent.type.constructorIndex == 13) {
        var arr = parent.type.0;
        // remove@74
        if (arr.length == 0) {
          // removeFromParent@29180
          removeFromParent(parent);
        }
      } else {
        // thrown@23
        throw thrown("parent must be a TStruct")
      }
    }
    tvar.parent = null;
  }

  static function makeAssign(to: hxsl.TExpr, from: hxsl.TExpr): hxsl.TExpr {
    if (null != null) {
    }
    return new hxsl.TExpr@506(TBinop([unknown enum variant], to, from), to.t, hrt.shgraph.$AstTools.defPos);
  }

  static function makeBinop(a: hxsl.TExpr, op: other, b: hxsl.TExpr): hxsl.TExpr {
    if (null != null) {
    }
    return new hxsl.TExpr@506(TBinop(op, a, b), a.t, hrt.shgraph.$AstTools.defPos);
  }

  static function makeVar(v: hxsl.TVar, pos: other): hxsl.TExpr {
    if (pos != null) {
    }
    return new hxsl.TExpr@506(TVar(v), v.type, hrt.shgraph.$AstTools.defPos);
  }

  static function makeGlobalCall(global: other, args: hl.types.ArrayObj, retType: other): hxsl.TExpr {
    if (null != null) {
    }
    if (null != null) {
    }
    return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal(global), [unknown enum variant], hrt.shgraph.$AstTools.defPos), args), retType, hrt.shgraph.$AstTools.defPos);
  }

  static function makePos(): other {
    return {file: "", max: 0, min: 0};
  }

  static function makeDynamic(type: other, value: Dynamic): hxsl.TExpr {
    switch (type.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("unsupported type " + string(type))
        if ([missing expr]) {
        }
        if (null != null) {
        }
        return new hxsl.TExpr@506(TConst(CInt(0)), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
        if ([missing expr]) {
        }
        if (null != null) {
        }
        return new hxsl.TExpr@506(TConst(CFloat(0)), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
        if (type.1.constructorIndex == 1) {
          var size = type.0;
          // isOfType@387
          if (isOfType(value, hl.types.$ArrayBase)) {
          }
          if (value["length"] == size) {
          } else {
            // alloc_bytes@14396
            // allocF64@57
            var _ = 0;
            while (size > _) {
              _++;
              // push@166
            }
          }
          switch (reg21.length) {
            default:
              // itos@24
              // __alloc__@16
              // __add__@21
              // thrown@23
              throw thrown("Can't create a vector of size " + reg21.length)
            case 3:
            case 4:
          }
          // alloc_array@333
          // <none>@334
          while (allocF64(alloc_bytes(0), 0).length > 0) {
            if (allocF64(alloc_bytes(0), 0).length <= 0) {
            }
            0++;
            if (null != null) {
            }
            // push@64
          }
          if (null != null) {
          }
          if (null != null) {
          }
          return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 0))), TVec(allocF64(alloc_bytes(0), 0).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("unsupported type " + string(type))
    }
  }

  static function makeVarDecl(v: hxsl.TVar, init: hxsl.TExpr): hxsl.TExpr {
    if (null != null) {
    }
    return new hxsl.TExpr@506(TVarDecl(v, init), v.type, hrt.shgraph.$AstTools.defPos);
  }

  static function makeVecExpr(values: hl.types.ArrayObj, ctor: other): hxsl.TExpr {
    if (ctor != null) {
      ctor = ctor;
    } else {
      switch (values.length) {
        default:
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Can't create a vector of size " + values.length)
          ctor = [unknown enum variant];
        case 3:
          ctor = [unknown enum variant];
        case 4:
          ctor = [unknown enum variant];
      }
    }
    if (null != null) {
    }
    if (null != null) {
    }
    return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal(ctor), [unknown enum variant], hrt.shgraph.$AstTools.defPos), values), TVec(values.length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
  }

  static function makeIf(cond: hxsl.TExpr, inner: hxsl.TExpr, other: hxsl.TExpr, pos: other, type: other): hxsl.TExpr {
    if (type == null) {
    }
    if (pos != null) {
    }
    if (hrt.shgraph.$AstTools.defPos != null) {
    }
    return new hxsl.TExpr@506(TIf(cond, inner, other), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
  }

  static function makeEq(a: hxsl.TExpr, b: hxsl.TExpr): hxsl.TExpr {
    if (null != null) {
    }
    return new hxsl.TExpr@506(TBinop([unknown enum variant], a, b), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
  }

  static function makeSwizzle(e: hxsl.TExpr, components: hl.types.ArrayObj): hxsl.TExpr {
    if (components.length == 1) {
    }
    if (null != null) {
    }
    return new hxsl.TExpr@506(TSwiz(e, components), TVec(components.length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
  }

  static function makeVec(values: hl.types.ArrayBytes_Float): hxsl.TExpr {
    switch (values.length) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Can't create a vector of size " + values.length)
        var ctor = [unknown enum variant];
      case 3:
        ctor = [unknown enum variant];
      case 4:
        ctor = [unknown enum variant];
    }
    // alloc_array@333
    // <none>@334
    var params = <none>(alloc_array([missing expr], 0));
    while (values.length > 0) {
      if (values.length <= 0) {
        var v = 0;
      }
      v = values.bytes[0 << 3];
      0++;
      if (null != null) {
      }
      // push@64
    }
    if (null != null) {
    }
    if (null != null) {
    }
    return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal(ctor), [unknown enum variant], hrt.shgraph.$AstTools.defPos), params), TVec(values.length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
  }
}

