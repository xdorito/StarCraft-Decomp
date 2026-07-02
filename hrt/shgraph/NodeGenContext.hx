// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$NodeGenContext extends hl.Class {

  dynamic function convertToType(sourceExpr: hxsl.TExpr): hxsl.TExpr {
    // type_enum_eq@16377
    if (type_enum_eq(sourceExpr.t, targetType)) {
      return sourceExpr;
    }
    if (sourceExpr.t.constructorIndex == 2) {
      if (null != null) {
      }
      if (null != null) {
      }
      if ([unknown enum variant] == null) {
      }
      if (null != null) {
      }
      if (hrt.shgraph.$AstTools.defPos != null) {
      }
      sourceExpr = new hxsl.TExpr@506(TIf(sourceExpr, new hxsl.TExpr@506(TConst(CFloat(1)), [unknown enum variant], hrt.shgraph.$AstTools.defPos), new hxsl.TExpr@506(TConst(CFloat(0)), [unknown enum variant], hrt.shgraph.$AstTools.defPos)), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
    }
    switch (sourceExpr.t.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported source type " + string(sourceExpr.t))
        var sourceSize = 1;
      case 5:
        if (sourceExpr.t.1.constructorIndex == 1) {
          var size = sourceExpr.t.0;
          sourceSize = size;
        } else {
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Unsupported source type " + string(sourceExpr.t))
        }
    }
    switch (targetType.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported target type " + string(targetType))
        var targetSize = 1;
      case 5:
        if (targetType.1.constructorIndex == 1) {
          size = targetType.0;
          targetSize = size;
        } else {
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Unsupported target type " + string(targetType))
        }
    }
    var delta = targetSize - sourceSize;
    if (delta == 0) {
      return sourceExpr;
    }
    if (delta > 0) {
      // alloc_array@333
      // <none>@334
      var args = <none>(alloc_array([missing expr], 0));
      if (sourceSize == 1) {
        var i = 0;
        while (targetSize > i) {
          i++;
          // push@64
        }
      } else {
        // push@64
        while (delta > 0) {
          i = 0;
          i++;
          if (sourceSize + i == 3) {
            var value = 1;
          }
          value = 0;
          // push@64
        }
      }
      switch (reg26) {
        default:
          // thrown@23
          throw thrown("unreachable")
          var global = [unknown enum variant];
        case 3:
          global = [unknown enum variant];
        case 4:
          global = [unknown enum variant];
      }
      return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal(global), targetType, sourceExpr.p), args), targetType, sourceExpr.p);
    }
    if (0 > reg26) {
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = [unknown enum variant];
      alloc_array([missing expr], 4)[1] = [unknown enum variant];
      alloc_array([missing expr], 4)[2] = [unknown enum variant];
      alloc_array([missing expr], 4)[3] = [unknown enum variant];
      // <none>@334
      var swizz = <none>(alloc_array([missing expr], 4));
      // resize@83
      swizz.resize(reg26);
      return new hxsl.TExpr@506(TSwiz(sourceExpr, swizz), targetType, sourceExpr.p);
    }
    // thrown@23
    throw thrown("unreachable")
  }

  dynamic function __constructor__(domain: hrt.shgraph.Graph, _: other) {
    this.shaderVariables = new haxe.ds.IntMap@344();
    this.globalVars = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.genericTypes = <none>(alloc_array([missing expr], 0));
    this.preview = null;
    // alloc_array@333
    // <none>@334
    this.outputs = <none>(alloc_array([missing expr], 0));
    this.functions = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.expressions = <none>(alloc_array([missing expr], 0));
    this.currentPreviewId = -1;
    this.node = null;
    this.explicitVarNames = false;
    this.graph = null;
    this.previewDomain = null;
    this.domain = domain;
    this.graph = graph;
  }
}

class hrt.shgraph.$NodeGenContextSubGraph extends hl.Class {

  dynamic function __constructor__(parentCtx: hrt.shgraph.Graph, _: hrt.shgraph.NodeGenContext) {
    this.outputCount = 0;
    this.inputCount = 0;
    this.globalOutVars = new haxe.ds.StringMap@137();
    this.globalInVars = new haxe.ds.StringMap@137();
    if (parentCtx != null) {
    }
    if (null != null) {
    }
    // __constructor__@29124
    __constructor__(this, graph, [unknown enum variant]);
    this.parentCtx = parentCtx;
  }
}

class hrt.shgraph.NodeGenContext {
  var domain: other;
  var previewDomain: other;
  var graph: hrt.shgraph.Graph;
  var explicitVarNames: Bool;
  var node: hrt.shgraph.ShaderNode;
  var currentPreviewId: Int;
  var expressions: hl.types.ArrayObj;
  var functions: haxe.ds.IntMap;
  var outputs: hl.types.ArrayObj;
  var preview: hxsl.TExpr;
  var nodeOutputInfo: hl.types.ArrayObj;
  var genericTypes: hl.types.ArrayObj;
  var nodeInputExprs: hl.types.ArrayObj;
  var nodeInputInfo: hl.types.ArrayObj;
  var globalVars: haxe.ds.StringMap;
  var shaderVariables: haxe.ds.IntMap;

  static function convertToType(targetType: other, sourceExpr: hxsl.TExpr): hxsl.TExpr {
    // type_enum_eq@16377
    if (type_enum_eq(sourceExpr.t, targetType)) {
      return sourceExpr;
    }
    if (sourceExpr.t.constructorIndex == 2) {
      if (null != null) {
      }
      if (null != null) {
      }
      if ([unknown enum variant] == null) {
      }
      if (null != null) {
      }
      if (hrt.shgraph.$AstTools.defPos != null) {
      }
      sourceExpr = new hxsl.TExpr@506(TIf(sourceExpr, new hxsl.TExpr@506(TConst(CFloat(1)), [unknown enum variant], hrt.shgraph.$AstTools.defPos), new hxsl.TExpr@506(TConst(CFloat(0)), [unknown enum variant], hrt.shgraph.$AstTools.defPos)), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
    }
    switch (sourceExpr.t.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported source type " + string(sourceExpr.t))
        var sourceSize = 1;
      case 5:
        if (sourceExpr.t.1.constructorIndex == 1) {
          var size = sourceExpr.t.0;
          sourceSize = size;
        } else {
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Unsupported source type " + string(sourceExpr.t))
        }
    }
    switch (targetType.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported target type " + string(targetType))
        var targetSize = 1;
      case 5:
        if (targetType.1.constructorIndex == 1) {
          size = targetType.0;
          targetSize = size;
        } else {
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Unsupported target type " + string(targetType))
        }
    }
    var delta = targetSize - sourceSize;
    if (delta == 0) {
      return sourceExpr;
    }
    if (delta > 0) {
      // alloc_array@333
      // <none>@334
      var args = <none>(alloc_array([missing expr], 0));
      if (sourceSize == 1) {
        var i = 0;
        while (targetSize > i) {
          i++;
          // push@64
        }
      } else {
        // push@64
        while (delta > 0) {
          i = 0;
          i++;
          if (sourceSize + i == 3) {
            var value = 1;
          }
          value = 0;
          // push@64
        }
      }
      switch (reg26) {
        default:
          // thrown@23
          throw thrown("unreachable")
          var global = [unknown enum variant];
        case 3:
          global = [unknown enum variant];
        case 4:
          global = [unknown enum variant];
      }
      return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal(global), targetType, sourceExpr.p), args), targetType, sourceExpr.p);
    }
    if (0 > reg26) {
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = [unknown enum variant];
      alloc_array([missing expr], 4)[1] = [unknown enum variant];
      alloc_array([missing expr], 4)[2] = [unknown enum variant];
      alloc_array([missing expr], 4)[3] = [unknown enum variant];
      // <none>@334
      var swizz = <none>(alloc_array([missing expr], 4));
      // resize@83
      swizz.resize(reg26);
      return new hxsl.TExpr@506(TSwiz(sourceExpr, swizz), targetType, sourceExpr.p);
    }
    // thrown@23
    throw thrown("unreachable")
  }

  static function __constructor__(graph: hrt.shgraph.NodeGenContext, domain: hrt.shgraph.Graph, _: other) {
    this.shaderVariables = new haxe.ds.IntMap@344();
    this.globalVars = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.genericTypes = <none>(alloc_array([missing expr], 0));
    this.preview = null;
    // alloc_array@333
    // <none>@334
    this.outputs = <none>(alloc_array([missing expr], 0));
    this.functions = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.expressions = <none>(alloc_array([missing expr], 0));
    this.currentPreviewId = -1;
    this.node = null;
    this.explicitVarNames = false;
    this.graph = null;
    this.previewDomain = null;
    this.domain = domain;
    this.graph = graph;
  }

  function getGlobalInput(_: Int): hxsl.TExpr {
    var global = if (hrt.shgraph.$Variables.Globals.length <= id) {
      null;
    } else {
      hrt.shgraph.$Variables.Globals.array[id];
    };
    switch (global.varkind.constructorIndex) {
      case 0:
        // getOrAllocateGlobal@29113
        var v = this.getOrAllocateGlobal(id);
        if (null != null) {
        }
        return new hxsl.TExpr@506(TVar(v), v.type, hrt.shgraph.$AstTools.defPos);
        id = global.varkind.0;
        var swiz = global.varkind.1;
        // getOrAllocateGlobal@29113
        v = this.getOrAllocateGlobal(id);
        if (null != null) {
        }
        if (swiz.length == 1) {
        }
        if (null != null) {
        }
        return new hxsl.TExpr@506(TSwiz(new hxsl.TExpr@506(TVar(v), v.type, hrt.shgraph.$AstTools.defPos), swiz), TVec(swiz.length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
    }
    return null;
  }

  function getGlobalTVar(_: hxsl.TVar): hxsl.TExpr {
    // getOrAllocateFromTVar@29112
    if (null != null) {
    }
    return new hxsl.TExpr@506(TVar(this.getOrAllocateFromTVar(tvar)), this.getOrAllocateFromTVar(tvar).type, hrt.shgraph.$AstTools.defPos);
  }

  function setGlobalOutput(expr: Int, _: hxsl.TExpr) {
    var global = if (hrt.shgraph.$Variables.Globals.length <= id) {
      null;
    } else {
      hrt.shgraph.$Variables.Globals.array[id];
    };
    switch (global.varkind.constructorIndex) {
      case 0:
        // getOrAllocateGlobal@29113
        var v = this.getOrAllocateGlobal(id);
        if (null != null) {
        }
        if (null != null) {
        }
        // push@64
      case 1:
        var otherId = global.varkind.0;
        var swiz = global.varkind.1;
        // getOrAllocateGlobal@29113
        v = this.getOrAllocateGlobal(otherId);
        if (null != null) {
        }
        if (swiz.length == 1) {
        }
        if (null != null) {
        }
        if (null != null) {
        }
        // push@64
    }
  }

  function getGlobalParam(type: <none>, _: other): hxsl.TExpr {
    var ___m = this.globalVars;
    // get@532
    var ___v = ___m.get(name);
    if (___v == null) {
      ___v = [missing expr];
    }
    if (null != null) {
    }
    return new hxsl.TExpr@506(TVar(___v.v), ___v.v.type, hrt.shgraph.$AstTools.defPos);
  }

  function setGlobalCustomOutput(expr: <none>, _: hxsl.TExpr) {
    var ___m = this.globalVars;
    // get@532
    var ___v = ___m.get(name);
    if (___v == null) {
      ___v = [missing expr];
    }
    if (null != null) {
    }
    if (null != null) {
    }
  }

  function getShaderVariable(init: Int, _: hxsl.TExpr): hxsl.TVar {
    var graphVar = if (this.graph.parent.variables.length <= id) {
      null;
    } else {
      this.graph.parent.variables.array[id];
    };
    // sgTypeToType@35732
    var type = sgTypeToType(graphVar.type);
    var ___m = this.shaderVariables;
    // get@2580
    var ___v = ___m.get(id);
    if (___v == null) {
      var varId = allocVarId();
      var name = if (graphVar.isGlobal) {
        graphVar.name;
      } else {
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        "_local_" + graphVar.name + "_" + varId;
      };
      ___v = [missing expr];
    }
    if (init != null) {
      if (!___v.isInit) {
        if (null != null) {
        }
        if (null != null) {
        }
        this.addExpr(new hxsl.TExpr@506(TBinop([unknown enum variant], new hxsl.TExpr@506(TVar(___v.variable), ___v.variable.type, hrt.shgraph.$AstTools.defPos), init), new hxsl.TExpr@506(TVar(___v.variable), ___v.variable.type, hrt.shgraph.$AstTools.defPos).t, hrt.shgraph.$AstTools.defPos));
      }
    }
    return ___v.variable;
  }

  function ensureVarInit(_: hxsl.TVar) {
    // getFullName@29179
    var fullName = getFullName(tvar);
    // get@532
    var def = this.globalVars.get(fullName);
    if (def == null) {
      // thrown@23
      throw thrown("var not created")
    }
    if (def.__init__ != null) {
      return;
    }
    if (null != null) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
    def.__init__ = new hxsl.TExpr@506(TBinop([unknown enum variant], new hxsl.TExpr@506(TVar(def.v), def.v.type, hrt.shgraph.$AstTools.defPos), new hxsl.TExpr@506(TConst(CFloat(0)), [unknown enum variant], hrt.shgraph.$AstTools.defPos)), new hxsl.TExpr@506(TVar(def.v), def.v.type, hrt.shgraph.$AstTools.defPos).t, hrt.shgraph.$AstTools.defPos);
  }

  function getOrAllocateFromTVar(_: hxsl.TVar): hxsl.TVar {
    // getFullName@29179
    var fullName = getFullName(tvar);
    if (fullName == "input.normal") {
      // getOrAllocateGlobal@29113
      return this.getOrAllocateGlobal(12);
    }
    // get@532
    var def = this.globalVars.get(fullName);
    if (def != null) {
      return def.v;
    }
    var type = tvar.type;
    if (type.constructorIndex == 13) {
      // alloc_array@333
      // <none>@334
      type = TStruct(<none>(alloc_array([missing expr], 0)));
    }
    var v = new hxsl.TVar@438(allocVarId(), tvar.name, type, tvar.kind, null, tvar.qualifiers);
    def = new hrt.shgraph.ExternVarDef@29600(v, null, null, null);
    if (tvar.parent != null) {
      if (v.parent.type.constructorIndex == 13) {
        var arr = v.parent.type.0;
      } else {
        throw null
      }
    }
    return def.v;
  }

  function getOrAllocateGlobal(_: Int): hxsl.TVar {
    if (id == 12) {
      if (this.previewDomain == this.domain) {
        id = 13;
      }
    }
    var global = if (hrt.shgraph.$Variables.Globals.length <= id) {
      null;
    } else {
      hrt.shgraph.$Variables.Globals.array[id];
    };
    if (global.varkind.constructorIndex == 0) {
      var kind = global.varkind.0;
      var parent = global.varkind.1;
      var defValue = global.varkind.2;
      // getFullPath@35730
      var fullName = getFullPath(global);
      // get@532
      var def = this.globalVars.get(fullName);
      if (def == null) {
        var v = new hxsl.TVar@438(allocVarId(), global.name, global.type, kind, null, null);
        var __init__ = null;
        if (global.__init__ != null) {
          if (null != null) {
          }
          if (null != null) {
          }
          __init__ = new hxsl.TExpr@506(TBinop([unknown enum variant], new hxsl.TExpr@506(TVar(v), v.type, hrt.shgraph.$AstTools.defPos), global.__init__), new hxsl.TExpr@506(TVar(v), v.type, hrt.shgraph.$AstTools.defPos).t, hrt.shgraph.$AstTools.defPos);
        }
        def = new hrt.shgraph.ExternVarDef@29600(v, defValue, __init__, null);
        if (parent != null) {
          var p = if (hrt.shgraph.$Variables.Globals.length <= parent) {
            null;
          } else {
            hrt.shgraph.$Variables.Globals.array[parent];
          };
          if (p.varkind.constructorIndex == 0) {
            kind = p.varkind.0;
            var ___m = this.globalVars;
            var ___v = hrt.shgraph.$Variables.Globals.array[parent];
            if (___v == null) {
              ___v = [missing expr];
            }
          } else {
            throw null
          }
          if (v.parent.type.constructorIndex == 13) {
            var arr = v.parent.type.0;
          } else {
            throw null
          }
        }
        if (id == 6) {
          if (null != null) {
          }
          if (null != null) {
          }
          if (null != null) {
          }
        }
      }
      return def.v;
    }
    throw defValue
  }

  function addPreview(_: hxsl.TExpr) {
    if (this.previewDomain != this.domain) {
      return;
    }
    var selector = this.getGlobalInput(20);
    // getOrAllocateGlobal@29113
    var outputColor = this.getOrAllocateGlobal(21);
    if (null != null) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
    if (hrt.shgraph.$AstTools.defPos != null) {
    }
    this.preview = new hxsl.TExpr@506(TIf(new hxsl.TExpr@506(TBinop([unknown enum variant], selector, new hxsl.TExpr@506(TConst(CInt(this.currentPreviewId)), [unknown enum variant], hrt.shgraph.$AstTools.defPos)), [unknown enum variant], hrt.shgraph.$AstTools.defPos), new hxsl.TExpr@506(TBinop([unknown enum variant], new hxsl.TExpr@506(TVar(outputColor), outputColor.type, hrt.shgraph.$AstTools.defPos), [missing expr]), new hxsl.TExpr@506(TVar(outputColor), outputColor.type, hrt.shgraph.$AstTools.defPos).t, hrt.shgraph.$AstTools.defPos), null), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
  }

  function addFunction(_: other) {
    // get@2580
    if (this.functions.get(e.ref.id) == null) {
      // set@2579
      this.functions.set(e.ref.id, e);
    }
  }

  function addExpr(_: hxsl.TExpr) {
    if (this.explicitVarNames == true) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var rec = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = rec;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@35733
      if (rec.length <= 0) {
        // __expand@84
        rec.__expand(0);
      }
      rec.array[0] = (e: other, _: hxsl.TExpr) -> {
        // enumConstructor@16378
        new dynobj@10325()["fileName"] = "hrt/shgraph/NodeGenContext.hx";
        new dynobj@10325()["lineNumber"] = 324;
        new dynobj@10325()["className"] = "hrt.shgraph.NodeGenContext";
        new dynobj@10325()["methodName"] = "addExpr";
        trace(enumConstructor(reg1.e));
        if (reg1.e.constructorIndex == 7) {
          var v = reg1.e.0;
          var init = reg1.e.1;
          // getClass@15771
          // getClassName@15770
          // split@7
          // pop@63
          var shortName = getClassName(getClass(e.1.node)).split(".").pop();
          // substr@8
          // toLowerCase@1
          // substr@8
          // __add__@21
          shortName = shortName.substr(0, 1).toLowerCase() + shortName.substr(1, null);
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // __add__@21
          v.name = "" + shortName + "_" + e.1.node.id + "_" + v.name;
        }
        if (e.0.length <= 0) {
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
      };
      if (rec.length <= 0) {
      }
      e = rec.array[0](e);
    }
    // push@64
  }

  function setOutput(e: Int, _: hxsl.TExpr) {
    if (this.nodeOutputInfo.length <= id) {
    }
    // getType@29118
    var expectedType = this.getType(this.nodeOutputInfo.array[id].type);
    // type_enum_eq@16377
    if (!type_enum_eq(expectedType, e.t)) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Output " + id + " has different type than declared")
    }
    if (this.outputs.length <= reg6) {
      // __expand@84
      this.outputs.__expand(reg6);
    }
    this.outputs.array[reg6] = e;
  }

  function getType(_: other): other {
    if (type.constructorIndex == 4) {
      var id = type.0;
      var consDtraint = type.1;
      if (this.genericTypes.length <= id) {
      }
      return this.genericTypes.array[id];
    }
    switch (type.constructorIndex) {
      case 0:
        if (type.0 == 1) {
          return [unknown enum variant];
        }
        return TVec(type.0, [unknown enum variant]);
        return TSampler([unknown enum variant], false);
        return [unknown enum variant];
        return [unknown enum variant];
        // thrown@23
        throw thrown("Can't resolve generic without context")
    }
    return null;
  }

  function getGenericType(_: Int): other {
    if (this.genericTypes.length <= id) {
    }
    return this.genericTypes.array[id];
  }

  function getInput(defValue: Int, _: other): hxsl.TExpr {
    var input = if (this.nodeInputExprs.length <= id) {
      null;
    } else {
      this.nodeInputExprs.array[id];
    };
    if (this.nodeInputInfo.length <= id) {
    }
    // getType@29118
    var inputType = this.getType(this.nodeInputInfo.array[id].type);
    if (input != null) {
      // convertToType@29123
      return convertToType(inputType, input);
    }
    if (defValue != null) {
      if (defValue == null) {
        // thrown@23
        throw thrown("def value not handled yet")
      }
      if (defValue.constructorIndex == 1) {
        var f = defValue.0;
        if (null != null) {
        }
        // convertToType@29123
        return convertToType(inputType, new hxsl.TExpr@506(TConst(CFloat(f)), [unknown enum variant], hrt.shgraph.$AstTools.defPos));
      }
      // thrown@23
      throw thrown("def value not handled yet")
    }
    return null;
  }

  function initForNode(nodeInputExprs: hrt.shgraph.ShaderNode, _: hl.types.ArrayObj) {
    this.nodeInputInfo = node.id();
    this.nodeOutputInfo = node.x();
    this.node = node;
    this.nodeInputExprs = nodeInputExprs;
    // resize@83
    this.outputs.resize(0);
    // resize@83
    this.genericTypes.resize(0);
    this.preview = null;
    while (this.nodeInputInfo.length > 0) {
      if (this.nodeInputInfo.length <= 0) {
        var input = null;
      }
      input = this.nodeInputInfo.array[0];
      var inputId = 0;
      inputId++;
      if (input.type.constructorIndex == 4) {
        var id = input.type.0;
        var constraint = input.type.1;
        if (nodeInputExprs.length <= inputId) {
        }
        if (nodeInputExprs.array[inputId] != null) {
        }
        if (this.genericTypes.length <= id) {
        }
        if (this.genericTypes.length <= id) {
          // __expand@84
          this.genericTypes.__expand(id);
        }
        this.genericTypes.array[id] = constraint(null, this.genericTypes.array[id]);
      }
    }
    this.currentPreviewId = node.id + 1;
  }

  function finishNode() {
    if (this.nodeOutputInfo.length != this.outputs.length) {
      // thrown@23
      throw thrown("Missing outputs for node")
    }
    if (this.preview != null) {
      this.addExpr(this.preview);
    }
  }
}

class hrt.shgraph.NodeGenContextSubGraph extends hrt.shgraph.NodeGenContext {
  var parentCtx: hrt.shgraph.NodeGenContext;
  var globalInVars: haxe.ds.StringMap;
  var globalOutVars: haxe.ds.StringMap;
  var inputCount: Int;
  var outputCount: Int;

  static function __constructor__(graph: hrt.shgraph.NodeGenContextSubGraph, parentCtx: hrt.shgraph.Graph, _: hrt.shgraph.NodeGenContext) {
    this.outputCount = 0;
    this.inputCount = 0;
    this.globalOutVars = new haxe.ds.StringMap@137();
    this.globalInVars = new haxe.ds.StringMap@137();
    if (parentCtx != null) {
    }
    if (null != null) {
    }
    // __constructor__@29124
    __constructor__(this, graph, [unknown enum variant]);
    this.parentCtx = parentCtx;
  }

  function getGlobalInput(_: Int): hxsl.TExpr {
    var global = if (hrt.shgraph.$Variables.Globals.length <= id) {
      null;
    } else {
      hrt.shgraph.$Variables.Globals.array[id];
    };
    // getFullPath@35730
    var ___k = getFullPath(global);
    var ___m = this.globalInVars;
    // get@532
    var ___v = ___m.get(___k);
    if (___v == null) {
      reg5++;
      [missing expr].id = this.inputCount;
      ___v = [missing expr];
      // set@533
      ___m.set(___k, ___v);
    }
    if (this.parentCtx != null) {
      if (this.parentCtx.nodeInputExprs.length <= ___v.id) {
      }
    }
    if (null != null) {
    } else {
      if (this.parentCtx != null) {
      }
    }
    if (null != null) {
      return null;
    }
    // getGlobalInput@29105
    return [invalid anonymous type].getGlobalInput(id);
  }

  function getGlobalTVar(_: hxsl.TVar): hxsl.TExpr {
    if (this.parentCtx != null) {
      return this.parentCtx.previewDomain(tvar);
    }
    // getGlobalTVar@29106
    return this.getGlobalTVar(tvar);
  }

  function setGlobalOutput(expr: Int, _: hxsl.TExpr) {
    var global = if (hrt.shgraph.$Variables.Globals.length <= id) {
      null;
    } else {
      hrt.shgraph.$Variables.Globals.array[id];
    };
    if (this.outputCount == 0) {
      if (this.parentCtx != null) {
        // addPreview@29114
        this.parentCtx.addPreview(expr);
      }
    }
    // getFullPath@35730
    var ___k = getFullPath(global);
    var ___m = this.globalOutVars;
    // get@532
    var ___v = ___m.get(___k);
    if (___v == null) {
      reg6++;
      [missing expr].id = this.outputCount;
      ___v = [missing expr];
      // set@533
      ___m.set(___k, ___v);
    }
    if (this.parentCtx != null) {
      // setOutput@29117
      this.parentCtx.setOutput(___v.id, expr);
    } else {
      // setGlobalOutput@29107
      [invalid anonymous type].setGlobalOutput(id, expr);
    }
  }

  function getGlobalParam(type: <none>, _: other): hxsl.TExpr {
    var ___m = this.globalInVars;
    // get@532
    var ___v = ___m.get(name);
    if (___v == null) {
      reg9++;
      [missing expr].id = this.inputCount;
      ___v = [missing expr];
      // set@533
      ___m.set(name, ___v);
    }
    if (this.parentCtx != null) {
      if (this.parentCtx.nodeInputExprs.length <= ___v.id) {
      }
    }
    if (null != null) {
    } else {
      if (this.parentCtx != null) {
      }
    }
    if (null != null) {
      return null;
    }
    // getGlobalParam@29108
    return [invalid anonymous type].getGlobalParam(name, type);
  }

  function setGlobalCustomOutput(expr: <none>, _: hxsl.TExpr) {
    if (this.outputCount == 0) {
      if (this.parentCtx != null) {
        // addPreview@29114
        this.parentCtx.addPreview(expr);
      }
    }
    var ___m = this.globalOutVars;
    // get@532
    var ___v = ___m.get(name);
    if (___v == null) {
      reg5++;
      [missing expr].id = this.outputCount;
      ___v = [missing expr];
      // set@533
      ___m.set(name, ___v);
    }
    if (this.parentCtx != null) {
      // setOutput@29117
      this.parentCtx.setOutput(___v.id, expr);
    } else {
      // setGlobalCustomOutput@29109
      [invalid anonymous type].setGlobalCustomOutput(name, expr);
    }
  }

  function addExpr(_: hxsl.TExpr) {
    if (this.parentCtx != null) {
      this.parentCtx.currentPreviewId(expr);
    }
  }
}

static function <none>(e: other, _: hxsl.TExpr): hxsl.TExpr {
  // enumConstructor@16378
  new dynobj@10325()["fileName"] = "hrt/shgraph/NodeGenContext.hx";
  new dynobj@10325()["lineNumber"] = 324;
  new dynobj@10325()["className"] = "hrt.shgraph.NodeGenContext";
  new dynobj@10325()["methodName"] = "addExpr";
  trace(enumConstructor(reg1.e));
  if (reg1.e.constructorIndex == 7) {
    var v = reg1.e.0;
    var init = reg1.e.1;
    // getClass@15771
    // getClassName@15770
    // split@7
    // pop@63
    var shortName = getClassName(getClass(e.1.node)).split(".").pop();
    // substr@8
    // toLowerCase@1
    // substr@8
    // __add__@21
    shortName = shortName.substr(0, 1).toLowerCase() + shortName.substr(1, null);
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    v.name = "" + shortName + "_" + e.1.node.id + "_" + v.name;
  }
  if (e.0.length <= 0) {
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
}

