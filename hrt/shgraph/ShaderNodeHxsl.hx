// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$ShaderNodeHxsl extends hl.Class {
  var cache: haxe.ds.ObjectMap;

  dynamic function __constructor__() {
    // __constructor__@29104
    __constructor__(this);
  }
}

class hrt.shgraph.$CustomSerializer extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@29154
    __constructor__(this);
  }
}

class hrt.shgraph.ShaderNodeHxsl extends hrt.shgraph.ShaderNode {
  static var cache: haxe.ds.ObjectMap;

  static function __constructor__(_: hrt.shgraph.ShaderNodeHxsl) {
    // __constructor__@29104
    __constructor__(this);
  }

  function getInputs(): hl.types.ArrayObj {
    // getClass@15771
    var cl = getClass(this);
    var ___m = hrt.shgraph.$ShaderNodeHxsl.cache;
    // get@2568
    var ___v = ___m.get(cl);
    if (___v == null) {
      // genCache@29129
      ___v = this.genCache(cl);
      // set@2567
      ___m.set(cl, ___v);
    }
    return ___v.inputs;
  }

  function getOutputs(): hl.types.ArrayObj {
    // getClass@15771
    var cl = getClass(this);
    var ___m = hrt.shgraph.$ShaderNodeHxsl.cache;
    // get@2568
    var ___v = ___m.get(cl);
    if (___v == null) {
      // genCache@29129
      ___v = this.genCache(cl);
      // set@2567
      ___m.set(cl, ___v);
    }
    return ___v.outputs;
  }

  function genCache(_: hl.Class): other {
    var toUnser = cl["SRC"];
    // getClassName@15770
    var className = getClassName(cl);
    if (toUnser == null) {
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Node " + className + " has no SRC")
    }
    // getClassName@15770
    // split@7
    // pop@63
    var shortName = getClassName(cl).split(".").pop();
    var unser = new hrt.shgraph.CustomSerializer@21850();
    // unserialize@29151
    var data = unser.unserialize(toUnser);
    // alloc_array@333
    // <none>@334
    var inputs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var outputs = <none>(alloc_array([missing expr], 0));
    var idInputOrder = new haxe.ds.IntMap@344();
    var idOutputOrder = new haxe.ds.IntMap@344();
    var inputCount = 0;
    var outputCount = 0;
    var infos = cl._variablesInfos;
    while (data.vars.length > 0) {
      if (data.vars.length <= 0) {
        var v = null;
      }
      v = data.vars.array[0];
      0++;
      // get@2580
      var info = infos.get(v.id);
      if (info != null) {
        switch (info.constructorIndex) {
          case 0:
            var isDynamic = info.0;
            var defaultValue = info.1;
            if (isDynamic) {
              // closure : ConstraintFloat@29159
            }
            // typeToSgType@29160
            // push@64
            reg25++;
            // set@2579
            idInputOrder.set(v.id, inputCount);
          case 1:
          case 2:
            isDynamic = info.0;
            if (isDynamic) {
              // closure : ConstraintFloat@29159
            }
            // typeToSgType@29160
            // push@64
            reg25++;
            // set@2579
            idOutputOrder.set(v.id, outputCount);
          case 3:
        }
      }
    }
    // alloc_array@333
    // <none>@334
    var funs = <none>(alloc_array([missing expr], 0));
    var expr = null;
    while (data.funs.length > 0) {
      if (data.funs.length <= 0) {
        var fn = null;
      }
      fn = data.funs.array[0];
      0++;
      if (fn.ref.name == "fragment") {
        expr = fn.expr;
        break;
      }
      // __add__@21
      // __add__@21
      fn.ref.name = shortName + "_" + fn.ref.name;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = false;
      // <none>@334
      var useSgIO = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var hasShaderInput = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = infos;
      // closure capture
      <construct0>().1 = useSgIO;
      // closure capture
      <construct0>().2 = hasShaderInput;
      // closure : <none>@29161
      if (hasShaderInput.length <= 0) {
        // __expand@84
        hasShaderInput.__expand(0);
      }
      hasShaderInput.array[0] = (e: other, _: hxsl.TExpr) -> {
        if (reg1.e.constructorIndex == 1) {
          var v = reg1.e.0;
          // get@2580
          if (e.0.get(v.id) != null) {
            switch (e.0.get(v.id).constructorIndex) {
              case 0:
                var isDynamic = e.0.get(v.id).0;
                var defaultValue = e.0.get(v.id).1;
                if (e.1.length <= 0) {
                  // __expand@84
                  e.1.__expand(0);
                }
                e.1.array[0] = true;
                return;
                if (e.1.length <= 0) {
                  // __expand@84
                  e.1.__expand(0);
                }
                e.1.array[0] = true;
            }
          }
        } else {
          if (e.1.length <= 0) {
          }
          if (!e.1.array[0]) {
            if (e.2.length <= 0) {
            }
            // iter@26441
            iter(reg1, e.2.array[0]);
          }
        }
      };
      if (hasShaderInput.length <= 0) {
      }
      // iter@26441
      iter(fn.expr, hasShaderInput.array[0]);
      if (useSgIO.length <= 0) {
      }
      // push@64
    }
    return {expr: expr, funs: funs, idInputOrder: idInputOrder, idOutputOrder: idOutputOrder, inputs: inputs, outputs: outputs};
  }

  function generate(_: hrt.shgraph.NodeGenContext) {
    // getClass@15771
    var cl = getClass(this);
    // getClassName@15770
    // split@7
    // pop@63
    var shortName = getClassName(cl).split(".").pop();
    // substr@8
    // toLowerCase@1
    // substr@8
    // __add__@21
    shortName = shortName.substr(0, 1).toLowerCase() + shortName.substr(1, null);
    var ___m = hrt.shgraph.$ShaderNodeHxsl.cache;
    // get@2568
    var ___v = ___m.get(cl);
    if (___v == null) {
      // genCache@29129
      ___v = this.genCache(cl);
      // set@2567
      ___m.set(cl, ___v);
    }
    var cache = ___v;
    var infos = cl._variablesInfos;
    var varsOverride = new haxe.ds.IntMap@344();
    var varsRemap = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    var outputs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var genFailure = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var patch = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = cache;
    // closure capture
    <construct0>().2 = infos;
    // closure capture
    <construct0>().3 = varsOverride;
    // closure capture
    <construct0>().4 = varsRemap;
    // closure capture
    <construct0>().5 = outputs;
    // closure capture
    <construct0>().6 = genFailure;
    // closure capture
    <construct0>().7 = patch;
    // closure capture
    <construct0>().8 = this;
    // closure : <none>@29162
    if (patch.length <= 0) {
      // __expand@84
      patch.__expand(0);
    }
    patch.array[0] = (e: other, _: hxsl.TExpr) -> {
      switch (reg1.e.constructorIndex) {
        default:
          if (e.7.length <= 0) {
          }
          switch (reg12.constructorIndex) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
              // alloc_array@333
              // <none>@334
              while (reg12.0.length > 0) {
                if (reg12.0.length <= 0) {
                }
                0++;
                // push@64
              }
            case 5:
            case 6:
            case 7:
              if (reg12.1 != null) {
              }
            case 8:
              // alloc_array@333
              // <none>@334
              while (reg12.1.length > 0) {
                if (reg12.1.length <= 0) {
                }
                0++;
                // push@64
              }
            case 9:
            case 10:
              if (reg12.2 != null) {
              }
            case 12:
              if (reg12.0 != null) {
              }
            case 13:
            case 11:
            case 16:
            case 17:
              // alloc_array@333
              // <none>@334
              while (reg12.0.length > 0) {
                if (reg12.0.length <= 0) {
                }
                0++;
                // push@64
              }
            case 18:
              // alloc_array@333
              // <none>@334
              while (reg12.1.length > 0) {
                if (reg12.1.length <= 0) {
                }
                0++;
                // alloc_array@333
                // <none>@334
                while (reg12.1.array[0].values.length > 0) {
                  if (reg12.1.array[0].values.length <= 0) {
                  }
                  0++;
                  // push@64
                }
                // push@64
              }
              if (reg12.2 == null) {
              }
            case 19:
            case 20:
            case 21:
            case 22:
              // alloc_array@333
              // <none>@334
              while (reg12.2.length > 0) {
                if (reg12.2.length <= 0) {
                }
                0++;
                // push@64
              }
          }
          return new hxsl.TExpr@506(TSyntax(reg12.0, reg12.1, <none>(alloc_array([missing expr], 0))), reg1.t, reg1.p);
          var v = reg1.e.0;
          // get@2580
          var replacement = e.3.get(v.id);
          if (replacement != null) {
            return replacement;
          }
          var type = reg1.t;
          // get@2580
          var info = e.2.get(v.id);
          if (info == null) {
            // get@2580
            var tvar = e.4.get(v.id);
            if (tvar != null) {
              replacement = new hxsl.TExpr@506(TVar(tvar), reg1.t, reg1.p);
            } else {
              if (v.type.constructorIndex == 14) {
                return reg1;
              }
              replacement = e.0.previewDomain(v);
              if (info == [unknown enum variant]) {
                // ensureVarInit@29111
                e.0.ensureVarInit(v);
              }
            }
          } else {
            switch (info.constructorIndex) {
              case 0:
                var isDynamic = info.0;
                var defaultValue = info.1;
                if (isDynamic) {
                  // closure : ConstraintFloat@29159
                  // getType@29118
                  type = e.0.getType(SgGeneric(0, (newType: other, previousType: other) -> {
                    // closure : <none>@35778
                    var getN = (type: other) -> {
                      if (type == null) {
                        return null;
                      }
                      switch (type.constructorIndex) {
                        default:
                          return null;
                          return 1;
                          if (type.1.constructorIndex == 1) {
                            var n = type.0;
                            return n;
                          }
                          return null;
                      }
                    };
                    if (getN(newType) != null) {
                      var oldN = getN(newType);
                      var newN = oldN;
                    } else {
                      if (previousType != null) {
                        return previousType;
                      }
                      return [unknown enum variant];
                    }
                    if (getN(previousType) != null) {
                      oldN = getN(previousType);
                    }
                    var maxN = if (oldN > newN) {
                      oldN;
                    } else {
                      newN;
                    };
                    switch (maxN) {
                      default:
                        // itos@24
                        // __alloc__@16
                        // __add__@21
                        // thrown@23
                        throw thrown("invalid float size " + maxN)
                        return [unknown enum variant];
                        return TVec(reg11, [unknown enum variant]);
                    }
                  }));
                }
                // get@2580
                var inputId = e.1.idInputOrder.get(v.id);
                // getInput@29120
                replacement = e.0.getInput(inputId, null);
                if (replacement == null) {
                  if (defaultValue == null) {
                    if (e.6.length <= 0) {
                      // __expand@84
                      e.6.__expand(0);
                    }
                    e.6.array[0] = true;
                  } else {
                    switch (defaultValue.constructorIndex) {
                      default:
                        if (e.6.length <= 0) {
                          // __expand@84
                          e.6.__expand(0);
                        }
                        e.6.array[0] = true;
                      case 0:
                        var name = defaultValue.0;
                        // get@532
                        var globalId = getGlobalNameMap().get(name);
                        if (globalId != null) {
                          replacement = e.0.domain(globalId);
                        }
                      case 1:
                        var init = defaultValue.0;
                        if (null != null) {
                        }
                        // convertToType@29123
                        replacement = convertToType(type, new hxsl.TExpr@506(TConst(CFloat([missing expr])), [unknown enum variant], hrt.shgraph.$AstTools.defPos));
                    }
                  }
                }
              case 1:
                if (e.8.connections(v.name) != null) {
                }
                if (null != null) {
                }
                replacement = new hxsl.TExpr@506(TConst(CInt(0)), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
              case 2:
                // get@2580
                var outputId = e.1.idOutputOrder.get(v.id);
                if (e.1.outputs.length <= outputId) {
                }
                // getType@29118
                var t = e.0.getType(e.1.outputs.array[outputId].type);
                var outputVar = new hxsl.TVar@438(allocVarId(), v.name, t, v.kind, v.parent, v.qualifiers);
                if (null != null) {
                }
                replacement = new hxsl.TExpr@506(TVar(outputVar), outputVar.type, hrt.shgraph.$AstTools.defPos);
                if (e.5.length <= outputId) {
                }
                e.5.array[outputId] = outputVar;
              case 3:
                tvar = e.1.outputs.array[outputId];
                if (tvar != null) {
                  replacement = new hxsl.TExpr@506(TVar(tvar), reg1.t, reg1.p);
                } else {
                  if (v.type.constructorIndex == 14) {
                    return reg1;
                  }
                  replacement = e.0.previewDomain(v);
                  if (info == [unknown enum variant]) {
                  }
                }
            }
          }
          if (replacement == null) {
            if (e.6.length <= 0) {
            }
            e.6.array[0] = true;
            replacement = reg1;
          }
          return replacement;
          v = reg1.e.0;
          init = reg1.e.1;
          var ___k = v.id;
          var ___m = e.4;
          var ___v = true;
          if (___v == null) {
            ___v = new hxsl.TVar@438(allocVarId(), v.name, v.type, v.kind, v.parent, v.qualifiers);
          }
          if (init != null) {
            if (e.7.length <= 0) {
            }
          }
          if (null != null) {
          }
          return new hxsl.TExpr@506(TVarDecl(___v, null), replacement.t, hrt.shgraph.$AstTools.defPos);
          v = reg1.e.0;
          var it = reg1.e.1;
          var loop = reg1.e.2;
          ___k = v.id;
          ___m = e.4;
          ___v = e.7.array[0];
          if (___v == null) {
            ___v = new hxsl.TVar@438(allocVarId(), v.name, v.type, v.kind, v.parent, v.qualifiers);
          }
          if (e.7.length <= 0) {
          }
          if (e.7.length <= 0) {
          }
          if (null != null) {
          }
          return new hxsl.TExpr@506(TFor(___v, e.7.array[0](it), e.7.array[0](loop)), replacement.t, hrt.shgraph.$AstTools.defPos);
      }
    };
    // alloc_array@333
    // <none>@334
    var funs = <none>(alloc_array([missing expr], 0));
    while (cache.funs.length > 0) {
      if (cache.funs.length <= 0) {
        var fun = null;
      }
      fun = cache.funs.array[0];
      0++;
      if (fun.useSgIO) {
        fun = fun.fun;
        var ___k = fun.ref.id;
        // get@2580
        ___v = varsRemap.get(___k);
        if (___v == null) {
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          ___v = new hxsl.TVar@438(allocVarId(), "" + fun.ref.name + "_" + this.id, fun.ref.type, fun.ref.kind, fun.ref.parent, fun.ref.qualifiers);
        }
        var tvar = ___v;
        while (fun.args.length > 0) {
          if (fun.args.length <= 0) {
            var arg = null;
          }
          arg = fun.args.array[0];
          0++;
          ___k = arg.id;
          ___v = fun.args.array[0];
          if (___v == null) {
            ___v = new hxsl.TVar@438(allocVarId(), arg.name, arg.type, arg.kind, arg.parent, arg.qualifiers);
          }
        }
        var replacementFunc = {args: fun.ref.qualifiers, expr: fun.expr, kind: fun.kind, ref: tvar, ret: fun.ret};
      }
    }
    if (patch.length <= 0) {
    }
    var expr = patch.array[0](cache.expr);
    while (funs.length > 0) {
      if (funs.length <= 0) {
        fun = null;
      }
      fun = funs.array[0];
      0++;
      if (fun.useSgIO) {
        if (patch.length <= 0) {
        }
      }
    }
    if (genFailure.length <= 0) {
    }
    if (genFailure.array[0]) {
      while (cache.outputs.length > 0) {
        if (cache.outputs.length <= 0) {
          var o = null;
        }
        o = cache.outputs.array[0];
        reg9++;
        var outputId = 0;
        itos(this.id, this.id)[0 << 3] = 0;
        0++;
        itos(this.id, this.id)[0 << 3] = 0;
        0++;
        itos(this.id, this.id)[0 << 3] = 0;
        0++;
        itos(this.id, this.id)[0 << 3] = 0;
        0++;
        switch ([missing expr].length) {
          default:
            throw cache.outputs.array[0]
          case 3:
          case 4:
        }
        while ([missing expr].length > 0) {
          if ([missing expr].length <= 0) {
          }
          0++;
          if (null != null) {
          }
        }
        if (null != null) {
        }
        if (null != null) {
        }
        [missing expr].bytes[0 << 3] = 0;
        0++;
        [missing expr].bytes[0 << 3] = 0;
        0++;
        [missing expr].bytes[0 << 3] = 0;
        0++;
        [missing expr].bytes[0 << 3] = 0;
        0++;
        switch ([missing expr].length) {
          default:
            throw cache.outputs.array[0]
          case 3:
          case 4:
        }
        while ([missing expr].length > 0) {
          if ([missing expr].length <= 0) {
          }
          0++;
          if (null != null) {
          }
        }
        if (null != null) {
        }
        if (null != null) {
        }
        if (outputId == 0) {
        }
      }
    } else {
      while (cache.outputs.length > 0) {
        if (cache.outputs.length <= 0) {
          o = null;
        }
        o = cache.outputs.array[0];
        outputId = 0;
        outputId++;
        if (outputs.length <= outputId) {
          tvar = null;
        }
        tvar = outputs.array[outputId];
        if (null != null) {
        }
        reg59.currentPreviewId(new hxsl.TExpr@506(TVarDecl(tvar, null), tvar.type, hrt.shgraph.$AstTools.defPos));
        if (null != null) {
        }
        if (outputId == 0) {
        }
      }
      if (expr.e.constructorIndex == 4) {
        var exprs = expr.e.0;
        while (exprs.length > 0) {
          if (exprs.length <= 0) {
            var e = null;
          }
          e = exprs.array[0];
          0++;
          reg59.currentPreviewId(e);
        }
      } else {
        throw exprs.array[0]
      }
    }
    while (funs.length > 0) {
      if (funs.length <= 0) {
        var func = null;
      }
      func = funs.array[0];
      0++;
    }
  }

  function getConstValue(_: <none>): other {
    return null;
  }
}

class hrt.shgraph.CustomSerializer extends hxsl.Serializer {

  static function __constructor__(_: hrt.shgraph.CustomSerializer) {
    // __constructor__@29154
    __constructor__(this);
  }

  function readVar(): hxsl.TVar {
    // readVarInt@29134
    var id = this.readVarInt();
    if (id == 0) {
      return null;
    }
    // get@2580
    var v = this.varMap.get(id);
    if (v != null) {
      return v;
    }
    v = new hxsl.TVar@438(id, [missing expr], null, null, null, null);
    if (hxsl.$Serializer.VKINDS.length <= [missing expr]) {
    }
    if ([missing expr] > 0) {
      var i = 0;
      while ([missing expr] > i) {
        i++;
        switch ([missing expr]) {
          default:
            throw hxsl.$Serializer.VKINDS.array[[missing expr]]
            if ([missing expr] == 0) {
            }
            var q = Const([missing expr]);
          case 1:
            q = [unknown enum variant];
          case 2:
            q = [unknown enum variant];
          case 3:
            q = [unknown enum variant];
          case 4:
            q = Name("assert");
          case 5:
            q = [unknown enum variant];
          case 6:
            if (hxsl.$Serializer.PRECS.length <= [missing expr]) {
            }
            q = Precision(hxsl.$Serializer.PRECS.array[[missing expr]]);
          case 7:
            q = Range([missing expr], [missing expr]);
          case 8:
            q = [unknown enum variant];
          case 9:
            q = PerInstance([missing expr]);
          case 10:
            q = Doc("assert");
          case 11:
            q = Borrow("assert");
          case 12:
            q = Sampler("assert");
          case 13:
            q = [unknown enum variant];
        }
      }
    }
    return v;
  }
}

static function <none>(e: other, _: hxsl.TExpr) {
  if (reg1.e.constructorIndex == 1) {
    var v = reg1.e.0;
    // get@2580
    if (e.0.get(v.id) != null) {
      switch (e.0.get(v.id).constructorIndex) {
        case 0:
          var isDynamic = e.0.get(v.id).0;
          var defaultValue = e.0.get(v.id).1;
          if (e.1.length <= 0) {
            // __expand@84
            e.1.__expand(0);
          }
          e.1.array[0] = true;
          return;
          if (e.1.length <= 0) {
            // __expand@84
            e.1.__expand(0);
          }
          e.1.array[0] = true;
      }
    }
  } else {
    if (e.1.length <= 0) {
    }
    if (!e.1.array[0]) {
      if (e.2.length <= 0) {
      }
      // iter@26441
      iter(reg1, e.2.array[0]);
    }
  }
}

static function <none>(e: other, _: hxsl.TExpr): hxsl.TExpr {
  switch (reg1.e.constructorIndex) {
    default:
      if (e.7.length <= 0) {
      }
      switch (reg12.constructorIndex) {
        case 0:
        case 1:
        case 2:
        case 3:
        case 4:
          // alloc_array@333
          // <none>@334
          while (reg12.0.length > 0) {
            if (reg12.0.length <= 0) {
            }
            0++;
            // push@64
          }
        case 5:
        case 6:
        case 7:
          if (reg12.1 != null) {
          }
        case 8:
          // alloc_array@333
          // <none>@334
          while (reg12.1.length > 0) {
            if (reg12.1.length <= 0) {
            }
            0++;
            // push@64
          }
        case 9:
        case 10:
          if (reg12.2 != null) {
          }
        case 12:
          if (reg12.0 != null) {
          }
        case 13:
        case 11:
        case 16:
        case 17:
          // alloc_array@333
          // <none>@334
          while (reg12.0.length > 0) {
            if (reg12.0.length <= 0) {
            }
            0++;
            // push@64
          }
        case 18:
          // alloc_array@333
          // <none>@334
          while (reg12.1.length > 0) {
            if (reg12.1.length <= 0) {
            }
            0++;
            // alloc_array@333
            // <none>@334
            while (reg12.1.array[0].values.length > 0) {
              if (reg12.1.array[0].values.length <= 0) {
              }
              0++;
              // push@64
            }
            // push@64
          }
          if (reg12.2 == null) {
          }
        case 19:
        case 20:
        case 21:
        case 22:
          // alloc_array@333
          // <none>@334
          while (reg12.2.length > 0) {
            if (reg12.2.length <= 0) {
            }
            0++;
            // push@64
          }
      }
      return new hxsl.TExpr@506(TSyntax(reg12.0, reg12.1, <none>(alloc_array([missing expr], 0))), reg1.t, reg1.p);
      var v = reg1.e.0;
      // get@2580
      var replacement = e.3.get(v.id);
      if (replacement != null) {
        return replacement;
      }
      var type = reg1.t;
      // get@2580
      var info = e.2.get(v.id);
      if (info == null) {
        // get@2580
        var tvar = e.4.get(v.id);
        if (tvar != null) {
          replacement = new hxsl.TExpr@506(TVar(tvar), reg1.t, reg1.p);
        } else {
          if (v.type.constructorIndex == 14) {
            return reg1;
          }
          replacement = e.0.previewDomain(v);
          if (info == [unknown enum variant]) {
            // ensureVarInit@29111
            e.0.ensureVarInit(v);
          }
        }
      } else {
        switch (info.constructorIndex) {
          case 0:
            var isDynamic = info.0;
            var defaultValue = info.1;
            if (isDynamic) {
              // closure : ConstraintFloat@29159
              // getType@29118
              type = e.0.getType(SgGeneric(0, (newType: other, previousType: other) -> {
                // closure : <none>@35778
                var getN = (type: other) -> {
                  if (type == null) {
                    return null;
                  }
                  switch (type.constructorIndex) {
                    default:
                      return null;
                      return 1;
                      if (type.1.constructorIndex == 1) {
                        var n = type.0;
                        return n;
                      }
                      return null;
                  }
                };
                if (getN(newType) != null) {
                  var oldN = getN(newType);
                  var newN = oldN;
                } else {
                  if (previousType != null) {
                    return previousType;
                  }
                  return [unknown enum variant];
                }
                if (getN(previousType) != null) {
                  oldN = getN(previousType);
                }
                var maxN = if (oldN > newN) {
                  oldN;
                } else {
                  newN;
                };
                switch (maxN) {
                  default:
                    // itos@24
                    // __alloc__@16
                    // __add__@21
                    // thrown@23
                    throw thrown("invalid float size " + maxN)
                    return [unknown enum variant];
                    return TVec(reg11, [unknown enum variant]);
                }
              }));
            }
            // get@2580
            var inputId = e.1.idInputOrder.get(v.id);
            // getInput@29120
            replacement = e.0.getInput(inputId, null);
            if (replacement == null) {
              if (defaultValue == null) {
                if (e.6.length <= 0) {
                  // __expand@84
                  e.6.__expand(0);
                }
                e.6.array[0] = true;
              } else {
                switch (defaultValue.constructorIndex) {
                  default:
                    if (e.6.length <= 0) {
                      // __expand@84
                      e.6.__expand(0);
                    }
                    e.6.array[0] = true;
                  case 0:
                    var name = defaultValue.0;
                    // get@532
                    var globalId = getGlobalNameMap().get(name);
                    if (globalId != null) {
                      replacement = e.0.domain(globalId);
                    }
                  case 1:
                    var init = defaultValue.0;
                    if (null != null) {
                    }
                    // convertToType@29123
                    replacement = convertToType(type, new hxsl.TExpr@506(TConst(CFloat([missing expr])), [unknown enum variant], hrt.shgraph.$AstTools.defPos));
                }
              }
            }
          case 1:
            if (e.8.connections(v.name) != null) {
            }
            if (null != null) {
            }
            replacement = new hxsl.TExpr@506(TConst(CInt(0)), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
          case 2:
            // get@2580
            var outputId = e.1.idOutputOrder.get(v.id);
            if (e.1.outputs.length <= outputId) {
            }
            // getType@29118
            var t = e.0.getType(e.1.outputs.array[outputId].type);
            var outputVar = new hxsl.TVar@438(allocVarId(), v.name, t, v.kind, v.parent, v.qualifiers);
            if (null != null) {
            }
            replacement = new hxsl.TExpr@506(TVar(outputVar), outputVar.type, hrt.shgraph.$AstTools.defPos);
            if (e.5.length <= outputId) {
            }
            e.5.array[outputId] = outputVar;
          case 3:
            tvar = e.1.outputs.array[outputId];
            if (tvar != null) {
              replacement = new hxsl.TExpr@506(TVar(tvar), reg1.t, reg1.p);
            } else {
              if (v.type.constructorIndex == 14) {
                return reg1;
              }
              replacement = e.0.previewDomain(v);
              if (info == [unknown enum variant]) {
              }
            }
        }
      }
      if (replacement == null) {
        if (e.6.length <= 0) {
        }
        e.6.array[0] = true;
        replacement = reg1;
      }
      return replacement;
      v = reg1.e.0;
      init = reg1.e.1;
      var ___k = v.id;
      var ___m = e.4;
      var ___v = true;
      if (___v == null) {
        ___v = new hxsl.TVar@438(allocVarId(), v.name, v.type, v.kind, v.parent, v.qualifiers);
      }
      if (init != null) {
        if (e.7.length <= 0) {
        }
      }
      if (null != null) {
      }
      return new hxsl.TExpr@506(TVarDecl(___v, null), replacement.t, hrt.shgraph.$AstTools.defPos);
      v = reg1.e.0;
      var it = reg1.e.1;
      var loop = reg1.e.2;
      ___k = v.id;
      ___m = e.4;
      ___v = e.7.array[0];
      if (___v == null) {
        ___v = new hxsl.TVar@438(allocVarId(), v.name, v.type, v.kind, v.parent, v.qualifiers);
      }
      if (e.7.length <= 0) {
      }
      if (e.7.length <= 0) {
      }
      if (null != null) {
      }
      return new hxsl.TExpr@506(TFor(___v, e.7.array[0](it), e.7.array[0](loop)), replacement.t, hrt.shgraph.$AstTools.defPos);
  }
}

