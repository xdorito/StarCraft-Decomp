// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl._Linker.$AllocatedVar extends hl.Class {

  dynamic function __constructor__() {}
}

class hxsl._Linker.$ShaderInfos extends hl.Class {
  var UID: Int;

  dynamic function __constructor__(s: <none>, _: other) {
    this.name = n;
    reg5++;
    hxsl._Linker.$ShaderInfos.UID = reg5;
    this.uid = hxsl._Linker.$ShaderInfos.UID;
    this.stage = s;
    this.processed = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.usedFunctions = <none>(alloc_array([missing expr], 0));
    this.readMap = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.readVars = <none>(alloc_array([missing expr], 0));
    this.writeMap = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.writeVars = <none>(alloc_array([missing expr], 0));
    this.marked = 0;
    this.added = 0;
  }
}

class hxsl.$Linker extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.debugDepth = 0;
    this.mode = mode;
    // closure : mapExprVar@24932
    this.mapExprVarFun = this.mapExprVar;
  }
}

class hxsl.Linker {
  var allVars: hl.types.ArrayObj;
  var varMap: haxe.ds.StringMap;
  var curShader: hxsl._Linker.ShaderInfos;
  var shaders: hl.types.ArrayObj;
  var varIdMap: haxe.ds.IntMap;
  var locals: haxe.ds.IntMap;
  var curInstance: Int;
  var mode: other;
  var isBatchShader: Bool;
  var debugDepth: Int;
  var mapExprVarFun: Function;

  static function __constructor__(mode: hxsl.Linker, _: other) {
    this.debugDepth = 0;
    this.mode = mode;
    // closure : mapExprVar@24932
    this.mapExprVarFun = this.mapExprVar;
  }

  function error(p: <none>, _: other): Dynamic {
    // t@24944
    return t(msg, p);
  }

  function mergeVar(v: <none>, v2: hxsl.TVar, p: hxsl.TVar, shaderName: other, _: <none>) {
    switch (v.kind.constructorIndex) {
      case 2:
        if (shaderName != null) {
          // hasBorrowQualifier@26437
        }
        if (!hasBorrowQualifier(v2, shaderName)) {
          // thrown@23
          throw thrown("assert")
        }
      case 0:
      case 6:
        // thrown@23
        throw thrown("assert")
    }
    if (v.kind != v2.kind) {
      if (v.kind != [unknown enum variant]) {
        if (v2.kind != [unknown enum variant]) {
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // error@24929
        }
      }
    }
    if (v.type.constructorIndex == 13) {
      if (v2.type.constructorIndex == 13) {
        var fl2 = v2.type.0;
        var fl1 = v.type.0;
        while (fl1.length > 0) {
          if (fl1.length <= 0) {
            var f1 = null;
          }
          f1 = fl1.array[0];
          0++;
          var ft = null;
          while (fl2.length > 0) {
            if (fl2.length <= 0) {
              var f2 = null;
            }
            f2 = fl2.array[0];
            0++;
            if (f1.name == f2.name) {
              ft = f2;
              break;
            }
          }
          if (ft == null) {
            // allocVar@24931
            // push@64
          }
          // __add__@21
          // __add__@21
          // mergeVar@24930
          mergeVar(this, path + "." + ft.name, f1, ft, p, shaderName);
        }
      } else {
        // type_enum_eq@16377
        if (!type_enum_eq(v.type, v2.type)) {
          // __add__@21
          // __add__@21
          // toString@26438
          // __add__@21
          // __add__@21
          // toString@26438
          // __add__@21
          // error@24929
        }
      }
    } else {
      // type_enum_eq@16377
      if (!type_enum_eq(v.type, v2.type)) {
        // __add__@21
        // __add__@21
        // toString@26438
        // __add__@21
        // __add__@21
        // toString@26438
        // __add__@21
        // error@24929
      }
    }
  }

  function allocVar(p: hxsl.TVar, shaderName: other, path: <none>, parent: <none>, _: hxsl._Linker.AllocatedVar): hxsl._Linker.AllocatedVar {
    if (v.parent != null) {
      if (parent == null) {
        // allocVar@24931
        parent = allocVar(reg6, v.parent, p, shaderName, null, null);
        p = parent.v;
        path = p.name;
        p = p.parent;
        while (p != null) {
          // __add__@21
          // __add__@21
          path = p.name + "." + path;
          p = p.parent;
        }
      }
    }
    var key = if (path == null) {
      v.name;
    } else {
      // __add__@21
      // __add__@21
      path + "." + v.name;
    };
    if (v.qualifiers != null) {
      while (v.qualifiers.length > 0) {
        if (v.qualifiers.length <= 0) {
          var q = null;
        }
        q = v.qualifiers.array[0];
        0++;
        if (q.constructorIndex == 4) {
          var n = q.0;
          key = n;
        }
      }
    }
    // get@532
    var v2 = this.varMap.get(key);
    var vname = v.name;
    if (v2 != null) {
      if (v2.merged == null) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = v2.mergedV;
        // <none>@334
        v2.merged = <none>(alloc_array([missing expr], 1));
      }
      while (v2.merged.length > 0) {
        if (v2.merged.length <= 0) {
          var vm = null;
        }
        vm = v2.merged.array[0];
        0++;
        if (vm == v) {
          return v2;
        }
      }
      // hasBorrowQualifier@26437
      if (v.kind == [unknown enum variant]) {
        if (!hasBorrowQualifier(v2.v, shaderName)) {
          // hasQualifier@26436
          if (!hasQualifier(v, [unknown enum variant])) {
          }
        }
      }
      if (this.isBatchShader) {
        if (v.kind != [unknown enum variant]) {
          if (v.kind != [unknown enum variant]) {
          }
          if (v.kind == [unknown enum variant]) {
            // hasQualifier@26436
          }
        }
      }
      if (!hasQualifier(v, [unknown enum variant])) {
        // hasBorrowQualifier@26437
        if (v2.v.kind == [unknown enum variant]) {
          if (!hasBorrowQualifier(v, v2.rootShaderName)) {
            // hasQualifier@26436
            if (!hasQualifier(v2.v, [unknown enum variant])) {
            }
          }
        }
        if (this.isBatchShader) {
          if (v2.v.kind != [unknown enum variant]) {
            if (v2.v.kind != [unknown enum variant]) {
            }
            if (v2.v.kind == [unknown enum variant]) {
              // hasQualifier@26436
            }
          }
        }
        if (!hasQualifier(v2.v, [unknown enum variant])) {
        }
      }
      if (!true) {
      }
      if (v.kind == [unknown enum variant]) {
      }
      if (v2.v.kind == [unknown enum variant]) {
        var k = 2;
        while (true) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // get@532
          var a = this.varMap.get(key + k);
          if (a == null) {
            break;
          }
          if (a.merged == null) {
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = a.mergedV;
            // <none>@334
            a.merged = <none>(alloc_array([missing expr], 1));
          }
          while (a.merged.length > 0) {
            if (a.merged.length <= 0) {
              vm = null;
            }
            vm = a.merged.array[0];
            0++;
            if (vm == v) {
              return a;
            }
          }
          reg15++;
        }
        if (v.kind == [unknown enum variant]) {
          // remove@535
          // itos@24
          // __alloc__@16
          // __add__@21
          // set@533
          this.varMap.set(key + reg15, v2);
          // itos@24
          // __alloc__@16
          // __add__@21
          v2.v.name = v2.v.name + reg15;
          // itos@24
          // __alloc__@16
          // __add__@21
          v2.path = v2.path + reg15;
        } else {
          // itos@24
          // __alloc__@16
          // __add__@21
          vname = vname + reg15;
          // itos@24
          // __alloc__@16
          // __add__@21
          key = key + reg15;
        }
      } else {
        if (v2.merged == null) {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = v2.mergedV;
          // <none>@334
          v2.merged = <none>(alloc_array([missing expr], 1));
        }
        // push@64
        // mergeVar@24930
        mergeVar(reg6, key, v, v2.v, p, v2.rootShaderName);
        // set@2579
        this.varIdMap.set(v.id, v2.id);
        return v2;
      }
    }
    if (parent == null) {
    }
    a = new hxsl._Linker.AllocatedVar@16571();
    if (new hxsl.TVar@438(allocVarId(), vname, v.type, v.kind, parent.v, v.qualifiers).type.constructorIndex == 13) {
      var vl = new hxsl.TVar@438(allocVarId(), vname, v.type, v.kind, parent.v, v.qualifiers).type.0;
      while (vl.length > 0) {
        if (vl.length <= 0) {
          v = null;
        }
        v = vl.array[0];
        0++;
      }
    }
    return a;
  }

  function mapExprVar(_: hxsl.TExpr): hxsl.TExpr {
    switch (reg3.e.constructorIndex) {
      case 1:
        var v = reg3.e.0;
        // exists@2581
        if (!this.locals.exists(v.id)) {
          // allocVar@24931
          v = allocVar(this, v, reg3.p, null, null, null);
          if (this.curShader != null) {
            // exists@2581
            if (!this.curShader.writeMap.exists(v.id)) {
              if (hxsl.$Debug.TRACE) {
                // __add__@21
                // __add__@21
                var msg = this.curShader.name + " read " + v.path;
                var i = 0;
                while (this.debugDepth > i) {
                  i++;
                  // __add__@21
                  msg = "    " + msg;
                }
                new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
                new dynobj@10325()["lineNumber"] = 31;
                new dynobj@10325()["className"] = "hxsl.Linker";
                new dynobj@10325()["methodName"] = "mapExprVar";
                trace(msg);
              }
              // exists@2581
              if (!this.curShader.readMap.exists(v.id)) {
                // set@2579
                this.curShader.readMap.set(v.id, v);
                // push@64
              }
              if (this.curShader.stage == [unknown enum variant]) {
                if (v.v.kind == [unknown enum variant]) {
                  if (hxsl.$Debug.TRACE) {
                    // __add__@21
                    // __add__@21
                    msg = "Force " + this.curShader.name + " into fragment (read varying)";
                    i = 0;
                    while (this.debugDepth > i) {
                      i++;
                      // __add__@21
                      msg = "    " + msg;
                    }
                    new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
                    new dynobj@10325()["lineNumber"] = 31;
                    new dynobj@10325()["className"] = "hxsl.Linker";
                    new dynobj@10325()["methodName"] = "mapExprVar";
                    trace(msg);
                  }
                  this.curShader.stage = [unknown enum variant];
                }
              }
            }
          }
          return new hxsl.TExpr@506(TVar(v.v), v.v.type, reg3.p);
        }
      case 5:
        var op = reg3.e.0;
        var e1 = reg3.e.1;
        var e2 = reg3.e.2;
        switch (op.constructorIndex) {
          case 4:
            switch (e1.e.constructorIndex) {
              case 1:
                v = e1.e.0;
                // exists@2581
                if (!this.locals.exists(v.id)) {
                  // mapExprVar@24932
                  e2 = this.mapExprVar(e2);
                  // allocVar@24931
                  v = allocVar(this, v, e1.p, null, null, null);
                  if (this.curShader != null) {
                    // exists@2581
                    if (!this.curShader.writeMap.exists(v.id)) {
                      if (hxsl.$Debug.TRACE) {
                        // __add__@21
                        // __add__@21
                        msg = this.curShader.name + " write " + v.path;
                        i = 0;
                        while (this.debugDepth > i) {
                          i++;
                          // __add__@21
                          msg = "    " + msg;
                        }
                        new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
                        new dynobj@10325()["lineNumber"] = 31;
                        new dynobj@10325()["className"] = "hxsl.Linker";
                        new dynobj@10325()["methodName"] = "mapExprVar";
                        trace(msg);
                      }
                      // set@2579
                      this.curShader.writeMap.set(v.id, v);
                      // push@64
                      if (this.curShader.stage == [unknown enum variant]) {
                        if (v.v.kind == [unknown enum variant]) {
                          if (hxsl.$Debug.TRACE) {
                            // __add__@21
                            // __add__@21
                            msg = "Force " + this.curShader.name + " into vertex (write varying)";
                            i = 0;
                            while (this.debugDepth > i) {
                              i++;
                              // __add__@21
                              msg = "    " + msg;
                            }
                            new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
                            new dynobj@10325()["lineNumber"] = 31;
                            new dynobj@10325()["className"] = "hxsl.Linker";
                            new dynobj@10325()["methodName"] = "mapExprVar";
                            trace(msg);
                          }
                          this.curShader.stage = [unknown enum variant];
                        }
                      }
                    }
                  }
                  return new hxsl.TExpr@506(TBinop(op, new hxsl.TExpr@506(TVar(v.v), v.v.type, reg3.p), e2), reg3.t, reg3.p);
                }
                // exists@2581
                if (!this.locals.exists(v.id)) {
                  // mapExprVar@24932
                  e1 = this.mapExprVar(e1);
                  // mapExprVar@24932
                  e2 = this.mapExprVar(e2);
                  // allocVar@24931
                  v = allocVar(this, v, e1.p, null, null, null);
                  if (this.curShader != null) {
                    // exists@2581
                    if (!this.curShader.writeMap.exists(v.id)) {
                      if (hxsl.$Debug.TRACE) {
                        // __add__@21
                        // __add__@21
                        msg = this.curShader.name + " write " + v.path;
                        i = 0;
                        while (this.debugDepth > i) {
                          i++;
                          // __add__@21
                          msg = "    " + msg;
                        }
                        new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
                        new dynobj@10325()["lineNumber"] = 31;
                        new dynobj@10325()["className"] = "hxsl.Linker";
                        new dynobj@10325()["methodName"] = "mapExprVar";
                        trace(msg);
                      }
                      // set@2579
                      this.curShader.writeMap.set(v.id, v);
                      // push@64
                    }
                  }
                  return new hxsl.TExpr@506(TBinop(op, e1, e2), reg3.t, reg3.p);
                }
              case 9:
                if (e1.e.0.e.constructorIndex == 1) {
                  v = e1.e.0.e.0;
                  // exists@2581
                  if (!this.locals.exists(v.id)) {
                    // mapExprVar@24932
                    e1 = this.mapExprVar(e1);
                    // mapExprVar@24932
                    e2 = this.mapExprVar(e2);
                    // allocVar@24931
                    v = allocVar(this, v, e1.p, null, null, null);
                    if (this.curShader != null) {
                      // exists@2581
                      if (!this.curShader.writeMap.exists(v.id)) {
                        if (hxsl.$Debug.TRACE) {
                          // __add__@21
                          // __add__@21
                          msg = this.curShader.name + " write " + v.path;
                          i = 0;
                          while (this.debugDepth > i) {
                            i++;
                            // __add__@21
                            msg = "    " + msg;
                          }
                          new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
                          new dynobj@10325()["lineNumber"] = 31;
                          new dynobj@10325()["className"] = "hxsl.Linker";
                          new dynobj@10325()["methodName"] = "mapExprVar";
                          trace(msg);
                        }
                        // set@2579
                        this.curShader.writeMap.set(v.id, v);
                        // push@64
                      }
                    }
                    return new hxsl.TExpr@506(TBinop(op, e1, e2), reg3.t, reg3.p);
                  }
                }
            }
          case 20:
            switch (e1.e.constructorIndex) {
              case 1:
                v = e1.e.0;
                // exists@2581
                if (!this.locals.exists(v.id)) {
                  // mapExprVar@24932
                  e1 = this.mapExprVar(e1);
                  // mapExprVar@24932
                  e2 = this.mapExprVar(e2);
                  // allocVar@24931
                  v = allocVar(this, v, e1.p, null, null, null);
                  if (this.curShader != null) {
                    // exists@2581
                    if (!this.curShader.writeMap.exists(v.id)) {
                      if (hxsl.$Debug.TRACE) {
                        // __add__@21
                        // __add__@21
                        msg = this.curShader.name + " write " + v.path;
                        i = 0;
                        while (this.debugDepth > i) {
                          i++;
                          // __add__@21
                          msg = "    " + msg;
                        }
                        new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
                        new dynobj@10325()["lineNumber"] = 31;
                        new dynobj@10325()["className"] = "hxsl.Linker";
                        new dynobj@10325()["methodName"] = "mapExprVar";
                        trace(msg);
                      }
                      // set@2579
                      this.curShader.writeMap.set(v.id, v);
                      // push@64
                    }
                  }
                  return new hxsl.TExpr@506(TBinop(op, e1, e2), reg3.t, reg3.p);
                }
              case 9:
                if (e1.e.0.e.constructorIndex == 1) {
                  v = e1.e.0.e.0;
                  // exists@2581
                  if (!this.locals.exists(v.id)) {
                    // mapExprVar@24932
                    e1 = this.mapExprVar(e1);
                    // mapExprVar@24932
                    e2 = this.mapExprVar(e2);
                    // allocVar@24931
                    v = allocVar(this, v, e1.p, null, null, null);
                    if (this.curShader != null) {
                      // exists@2581
                      if (!this.curShader.writeMap.exists(v.id)) {
                        if (hxsl.$Debug.TRACE) {
                          // __add__@21
                          // __add__@21
                          msg = this.curShader.name + " write " + v.path;
                          i = 0;
                          while (this.debugDepth > i) {
                            i++;
                            // __add__@21
                            msg = "    " + msg;
                          }
                          new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
                          new dynobj@10325()["lineNumber"] = 31;
                          new dynobj@10325()["className"] = "hxsl.Linker";
                          new dynobj@10325()["methodName"] = "mapExprVar";
                          trace(msg);
                        }
                        // set@2579
                        this.curShader.writeMap.set(v.id, v);
                        // push@64
                      }
                    }
                    return new hxsl.TExpr@506(TBinop(op, e1, e2), reg3.t, reg3.p);
                  }
                }
            }
        }
      case 7:
        v = reg3.e.0;
        // set@2579
        this.locals.set(v.id, true);
      case 8:
        if (reg3.e.0.e.constructorIndex == 2) {
          switch (reg3.e.0.e.0.constructorIndex) {
            case 92:
              if (reg3.e.1.length == 2) {
                if (reg3.e.1.length <= 1) {
                }
                if (reg3.e.1.array[1].e.constructorIndex == 1) {
                  v = reg3.e.1.array[1].e.0;
                  var handle = if (reg3.e.1.length <= 0) {
                    null;
                  } else {
                    reg3.e.1.array[0];
                  };
                  // mapExprVar@24932
                  handle = this.mapExprVar(handle);
                  // allocVar@24931
                  v = allocVar(this, v, handle.p, null, null, null);
                  if (this.curShader != null) {
                    // exists@2581
                    if (!this.curShader.writeMap.exists(v.id)) {
                      if (hxsl.$Debug.TRACE) {
                        // __add__@21
                        // __add__@21
                        msg = this.curShader.name + " write " + v.path;
                        i = 0;
                        while (this.debugDepth > i) {
                          i++;
                          // __add__@21
                          msg = "    " + msg;
                        }
                        new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
                        new dynobj@10325()["lineNumber"] = 31;
                        new dynobj@10325()["className"] = "hxsl.Linker";
                        new dynobj@10325()["methodName"] = "mapExprVar";
                        trace(msg);
                      }
                      // set@2579
                      this.curShader.writeMap.set(v.id, v);
                      // push@64
                    }
                  }
                  [missing expr][0] = handle;
                  [missing expr][1] = new hxsl.TExpr@506(TVar(v.v), v.v.type, reg3.p);
                  return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun(this.curShader.writeVars), reg3.p), this.curShader.writeVars), reg3.t, reg3.p);
                }
              }
            case 93:
              if (reg3.e.1.length == 2) {
                if (reg3.e.1.length <= 1) {
                }
                if (reg3.e.1.array[1].e.constructorIndex == 1) {
                  v = reg3.e.1.array[1].e.0;
                  handle = if (reg3.e.1.length <= 0) {
                    null;
                  } else {
                    reg3.e.1.array[0];
                  };
                  // mapExprVar@24932
                  handle = this.mapExprVar(handle);
                  // allocVar@24931
                  v = allocVar(this, v, handle.p, null, null, null);
                  if (this.curShader != null) {
                    // exists@2581
                    if (!this.curShader.writeMap.exists(v.id)) {
                      if (hxsl.$Debug.TRACE) {
                        // __add__@21
                        // __add__@21
                        msg = this.curShader.name + " write " + v.path;
                        i = 0;
                        while (this.debugDepth > i) {
                          i++;
                          // __add__@21
                          msg = "    " + msg;
                        }
                        new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
                        new dynobj@10325()["lineNumber"] = 31;
                        new dynobj@10325()["className"] = "hxsl.Linker";
                        new dynobj@10325()["methodName"] = "mapExprVar";
                        trace(msg);
                      }
                      // set@2579
                      this.curShader.writeMap.set(v.id, v);
                      // push@64
                    }
                  }
                  [missing expr][0] = handle;
                  [missing expr][1] = new hxsl.TExpr@506(TVar(v.v), v.v.type, reg3.p);
                  return new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), TFun(this.curShader.writeVars), reg3.p), this.curShader.writeVars), reg3.t, reg3.p);
                }
              }
          }
        }
      case 11:
        if (this.curShader != null) {
          this.curShader.stage = [unknown enum variant];
          this.curShader.hasDiscard = true;
        }
      case 13:
        v = reg3.e.0;
        // set@2579
        this.locals.set(v.id, true);
      case 22:
        var target = reg3.e.0;
        var code = reg3.e.1;
        var args = reg3.e.2;
        // alloc_array@333
        // <none>@334
        var mappedArgs = <none>(alloc_array([missing expr], 0));
        while (args.length > 0) {
          if (args.length <= 0) {
            var arg = null;
          }
          arg = args.array[0];
          0++;
          switch (arg.access.constructorIndex) {
            case 0:
              // mapExprVar@24932
              e = this.mapExprVar(arg.e);
            case 1:
              if (this.curShader != null) {
                // mapSyntaxWrite@24933
                e = this.mapSyntaxWrite(arg.e);
              }
              e = arg.e;
              // mapExprVar@24932
              e = this.mapExprVar(e);
            case 2:
              // mapExprVar@24932
              e = this.mapExprVar(arg.e);
              if (this.curShader != null) {
                // mapSyntaxWrite@24933
                e = this.mapSyntaxWrite(e);
              }
              e = e;
          }
          // push@64
        }
        if (this.curShader != null) {
          this.curShader.hasSyntax = true;
        }
        return new hxsl.TExpr@506(TSyntax(target, code, mappedArgs), reg3.t, reg3.p);
    }
    switch (reg6.constructorIndex) {
      case 0:
      case 1:
      case 2:
      case 3:
      case 4:
        // alloc_array@333
        // <none>@334
        while (reg6.0.length > 0) {
          if (reg6.0.length <= 0) {
          }
          0++;
          // push@64
        }
      case 5:
      case 6:
      case 7:
        if (reg6.1 != null) {
        }
      case 8:
        // alloc_array@333
        // <none>@334
        while (reg6.1.length > 0) {
          if (reg6.1.length <= 0) {
          }
          0++;
          // push@64
        }
      case 9:
      case 10:
        if (reg6.2 != null) {
        }
      case 12:
        if (reg6.0 != null) {
        }
      case 13:
      case 11:
      case 16:
      case 17:
        // alloc_array@333
        // <none>@334
        while (reg6.0.length > 0) {
          if (reg6.0.length <= 0) {
          }
          0++;
          // push@64
        }
      case 18:
        // alloc_array@333
        // <none>@334
        while (reg6.1.length > 0) {
          if (reg6.1.length <= 0) {
          }
          0++;
          // alloc_array@333
          // <none>@334
          while (reg6.1.array[0].values.length > 0) {
            if (reg6.1.array[0].values.length <= 0) {
            }
            0++;
            // push@64
          }
          // push@64
        }
        if (reg6.2 == null) {
        }
      case 19:
      case 20:
      case 21:
      case 22:
        // alloc_array@333
        // <none>@334
        while (reg6.2.length > 0) {
          if (reg6.2.length <= 0) {
          }
          0++;
          // push@64
        }
    }
    return new hxsl.TExpr@506(TSyntax(reg6.0, reg6.1, <none>(alloc_array([missing expr], 0))), reg3.t, reg3.p);
  }

  function mapSyntaxWrite(_: hxsl.TExpr): hxsl.TExpr {
    if (e.e.constructorIndex == 1) {
      var v = e.e.0;
      // allocVar@24931
      v = allocVar(this, v, e.p, null, null, null);
      // exists@2581
      if (!this.curShader.writeMap.exists(v.id)) {
        if (hxsl.$Debug.TRACE) {
          // __add__@21
          // __add__@21
          var msg = this.curShader.name + " syntax write " + v.path;
          var i = 0;
          while (this.debugDepth > i) {
            i++;
            // __add__@21
            msg = "    " + msg;
          }
          new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
          new dynobj@10325()["lineNumber"] = 31;
          new dynobj@10325()["className"] = "hxsl.Linker";
          new dynobj@10325()["methodName"] = "mapSyntaxWrite";
          trace(msg);
        }
        // set@2579
        this.curShader.writeMap.set(v.id, v);
        // push@64
      }
      return new hxsl.TExpr@506(TVar(v.v), v.v.type, e.p);
    }
    // closure : mapSyntaxWrite@24933
    switch (reg30.constructorIndex) {
      case 0:
      case 1:
      case 2:
      case 3:
      case 4:
        // alloc_array@333
        // <none>@334
        while (reg30.0.length > 0) {
          if (reg30.0.length <= 0) {
          }
          0++;
          // push@64
        }
      case 5:
      case 6:
      case 7:
        if (reg30.1 != null) {
        }
      case 8:
        // alloc_array@333
        // <none>@334
        while (reg30.1.length > 0) {
          if (reg30.1.length <= 0) {
          }
          0++;
          // push@64
        }
      case 9:
      case 10:
        if (reg30.2 != null) {
        }
      case 12:
        if (reg30.0 != null) {
        }
      case 13:
      case 11:
      case 16:
      case 17:
        // alloc_array@333
        // <none>@334
        while (reg30.0.length > 0) {
          if (reg30.0.length <= 0) {
          }
          0++;
          // push@64
        }
      case 18:
        // alloc_array@333
        // <none>@334
        while (reg30.1.length > 0) {
          if (reg30.1.length <= 0) {
          }
          0++;
          // alloc_array@333
          // <none>@334
          while (reg30.1.array[0].values.length > 0) {
            if (reg30.1.array[0].values.length <= 0) {
            }
            0++;
            // push@64
          }
          // push@64
        }
        if (reg30.2 == null) {
        }
      case 19:
      case 20:
      case 21:
      case 22:
        // alloc_array@333
        // <none>@334
        while (reg30.2.length > 0) {
          if (reg30.2.length <= 0) {
          }
          0++;
          // push@64
        }
    }
    return new hxsl.TExpr@506(TSyntax(reg30.0, reg30.1, <none>(alloc_array([missing expr], 0))), e.t, e.p);
  }

  function addShader(stage: <none>, e: other, p: hxsl.TExpr, isBatchInit: Int, _: Bool): hxsl._Linker.ShaderInfos {
    var s = new hxsl._Linker.ShaderInfos@16567(name, stage);
    this.curShader = s;
    s.priority = p;
    // mapExprVar@24932
    s.body = this.mapExprVar(e);
    s.isBatchInit = isBatchInit;
    // push@64
    this.curShader = null;
    if (hxsl.$Debug.TRACE) {
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      var msg = "Adding shader " + name + " with priority " + p;
      var i = 0;
      while (this.debugDepth > i) {
        i++;
        // __add__@21
        msg = "    " + msg;
      }
      new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
      new dynobj@10325()["lineNumber"] = 31;
      new dynobj@10325()["className"] = "hxsl.Linker";
      new dynobj@10325()["methodName"] = "addShader";
      trace(msg);
    }
    return s;
  }

  function sortByPriorityDesc(s2: hxsl._Linker.ShaderInfos, _: hxsl._Linker.ShaderInfos): Int {
    if (s1.priority == s2.priority) {
      return s1.uid - s2.uid;
    }
    return s2.priority - s1.priority;
  }

  function buildDependency(v: hxsl._Linker.ShaderInfos, isWritten: hxsl._Linker.AllocatedVar, _: Bool) {
    var found = !isWritten;
    while (this.shaders.length > 0) {
      if (this.shaders.length <= 0) {
        var parent = null;
      }
      parent = this.shaders.array[0];
      0++;
      if (parent == s) {
        found = true;
        continue;
      }
      if (!found) {
        continue;
      }
      // exists@2581
      if (!parent.writeMap.exists(v.id)) {
        continue;
      }
      if (s.stage == [unknown enum variant]) {
        if (parent.stage == [unknown enum variant]) {
          continue;
        }
        if (parent.stage == [unknown enum variant]) {
          parent.stage = [unknown enum variant];
        }
      }
      if (hxsl.$Debug.TRACE) {
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        var msg = s.name + " => " + parent.name + " (" + v.path + ")";
        var i = 0;
        while (this.debugDepth > i) {
          i++;
          // __add__@21
          msg = "    " + msg;
        }
        new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
        new dynobj@10325()["lineNumber"] = 31;
        new dynobj@10325()["className"] = "hxsl.Linker";
        new dynobj@10325()["methodName"] = "buildDependency";
        trace(msg);
      }
      // set@2567
      s.deps.set(parent, true);
      this.debugDepth++;
      this.debugDepth = this.debugDepth;
      // initDependencies@24937
      this.initDependencies(parent);
      this.debugDepth--;
      this.debugDepth = this.debugDepth;
      // exists@2581
      if (!parent.readMap.exists(v.id)) {
        return;
      }
    }
    if (v.v.kind == [unknown enum variant]) {
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // error@24929
    }
  }

  function initDependencies(_: hxsl._Linker.ShaderInfos) {
    if (s.deps != null) {
      return;
    }
    s.deps = new haxe.ds.ObjectMap@347();
    while (s.readVars.length > 0) {
      if (s.readVars.length <= 0) {
        var r = null;
      }
      r = s.readVars.array[0];
      0++;
      // exists@2581
      // buildDependency@24936
      this.buildDependency(s, r, s.writeMap.exists(r.id));
    }
  }

  function collect(vout: hxsl._Linker.ShaderInfos, fout: hl.types.ArrayObj, stage: hl.types.ArrayObj, _: other) {
    if (cur.onStack) {
      // __add__@21
      // __add__@21
      // error@24929
    }
    if (cur.marked && 1 << stage.constructorIndex != 0) {
      return;
    }
    cur.marked = cur.marked || 1 << stage.constructorIndex;
    cur.onStack = true;
    // alloc_array@333
    // <none>@334
    // keys@2571
    var d = cur.deps.keys();
    while (d.hasNext()) {
      d = d.next();
      // push@64
    }
    var deps = <none>(alloc_array([missing expr], 0));
    // closure : sortByPriorityDesc@24935
    if (reg5.sortByPriorityDesc == null) {
    } else {
      // closure : <none>@36995
    }
    // sort@68
    deps.sort(reg5.sortByPriorityDesc.<none>);
    while (deps.length > 0) {
      if (deps.length <= 0) {
        d = null;
      }
      d = deps.array[0];
      0++;
      if (cur.stage == [unknown enum variant]) {
      }
      // collect@24938
      collect(reg5, d, vout, fout, stage);
    }
    if (cur.isBatchInit) {
      if (cur.added && 1 << reg16.constructorIndex == 0) {
        cur.added = cur.added || 1 << reg16.constructorIndex;
        if (reg16 == [unknown enum variant]) {
        }
        if (false) {
        }
        // push@64
        if (hxsl.$Debug.TRACE) {
          // __add__@21
          // __add__@21
          if (false) {
          }
          // __add__@21
          while (this.debugDepth > 0) {
            0++;
            // __add__@21
          }
          new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
          new dynobj@10325()["lineNumber"] = 31;
          new dynobj@10325()["className"] = "hxsl.Linker";
          new dynobj@10325()["methodName"] = "collect";
          trace("    " + "COLLECT " + cur.name + " " + "fragment");
        }
      }
    } else {
      if (cur.added == 0) {
        if (cur.stage == [unknown enum variant]) {
        }
        cur.added = cur.added || 1 << cur.stage.constructorIndex;
        if (cur.stage == [unknown enum variant]) {
        }
        if (false) {
        }
        // push@64
        if (hxsl.$Debug.TRACE) {
          // __add__@21
          // __add__@21
          if (false) {
          }
          // __add__@21
          while (this.debugDepth > 0) {
            0++;
            // __add__@21
          }
          new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
          new dynobj@10325()["lineNumber"] = 31;
          new dynobj@10325()["className"] = "hxsl.Linker";
          new dynobj@10325()["methodName"] = "collect";
          trace("    " + "COLLECT " + cur.name + " " + "fragment");
        }
      } else {
        if (cur.added && 2 == 0) {
          if (reg16 == [unknown enum variant]) {
            if (cur.stage == [unknown enum variant]) {
              // __add__@21
              // __add__@21
              // error@24929
            }
            if (hxsl.$Debug.TRACE) {
              // __add__@21
              // __add__@21
              var msg = "REMOVE " + cur.name + " from fragment";
              var i = 0;
              while (this.debugDepth > i) {
                i++;
                // __add__@21
                msg = "    " + msg;
              }
              new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
              new dynobj@10325()["lineNumber"] = 31;
              new dynobj@10325()["className"] = "hxsl.Linker";
              new dynobj@10325()["methodName"] = "collect";
              trace(msg);
            }
            cur.added = cur.added && -5;
            // remove@74
            cur.added = cur.added || 1 << reg16.constructorIndex;
            if (reg16 == [unknown enum variant]) {
            }
            if (false) {
            }
            // push@64
            if (hxsl.$Debug.TRACE) {
              // __add__@21
              // __add__@21
              if (false) {
              }
              // __add__@21
              while (this.debugDepth > 0) {
                0++;
                // __add__@21
              }
              new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
              new dynobj@10325()["lineNumber"] = 31;
              new dynobj@10325()["className"] = "hxsl.Linker";
              new dynobj@10325()["methodName"] = "collect";
              trace("    " + "COLLECT " + cur.name + " " + "fragment");
            }
          }
        }
      }
    }
    cur.onStack = false;
  }

  function link(_: hl.types.ArrayObj): other {
    if (hxsl.$Debug.TRACE) {
      var msg = "---------------------- LINKING -----------------------";
      var i = 0;
      while (this.debugDepth > i) {
        i++;
        // __add__@21
        msg = "    " + msg;
      }
      new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
      new dynobj@10325()["lineNumber"] = 31;
      new dynobj@10325()["className"] = "hxsl.Linker";
      new dynobj@10325()["methodName"] = "link";
      trace(msg);
    }
    this.varMap = new haxe.ds.StringMap@137();
    this.varIdMap = new haxe.ds.IntMap@344();
    this.allVars = new hl.types.ArrayObj@45();
    // alloc_array@333
    // <none>@334
    this.shaders = <none>(alloc_array([missing expr], 0));
    this.locals = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    var dupShaders = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (shadersData.length > 0) {
      if (shadersData.length <= 0) {
        var s = null;
      }
      s = shadersData.array[0];
      i = 0;
      i++;
      // indexOf@75
      if (i > reg25.indexOf(s, null)) {
        // shaderData@36907
        var s2 = shaderData(s);
        // push@64
        // push@64
      }
      // push@64
    }
    shadersData = <none>(alloc_array([missing expr], 0));
    this.curInstance = 0;
    // alloc_array@333
    // <none>@334
    var outVars = <none>(alloc_array([missing expr], 0));
    while (shadersData.length > 0) {
      if (shadersData.length <= 0) {
        s = null;
      }
      s = shadersData.array[0];
      0++;
      if (this.mode == [unknown enum variant]) {
        // startsWith@15800
        if (startsWith(s.name, "batchShader_")) {
        }
      }
      this.isBatchShader = false;
      while (s.vars.length > 0) {
        if (s.vars.length <= 0) {
          var v = null;
        }
        v = s.vars.array[0];
        0++;
        // allocVar@24931
        var v2 = allocVar(this, v, null, s.name, null, null);
        if (this.isBatchShader) {
          // startsWith@15800
          var isBatchParam = startsWith(v2.path, "Batch_");
          if (v2.v.kind == [unknown enum variant]) {
            if (!isBatchParam) {
              v2.v.kind = [unknown enum variant];
            }
          }
          if (v.kind == [unknown enum variant]) {
            if (v2.v.qualifiers == null) {
              // alloc_array@333
              // <none>@334
              v2.v.qualifiers = <none>(alloc_array([missing expr], 0));
            }
            // copy@78
            v2.v.qualifiers = v2.v.qualifiers.copy();
            if (isBatchParam) {
              var qualifier = [unknown enum variant];
            }
            qualifier = [unknown enum variant];
            // hasQualifier@26436
            if (!hasQualifier(v2.v, qualifier)) {
              // push@64
            }
          }
        }
        if (v.kind == [unknown enum variant]) {
          // push@64
        }
      }
      while (s.funs.length > 0) {
        if (s.funs.length <= 0) {
          var f = null;
        }
        f = s.funs.array[0];
        0++;
        // allocVar@24931
        v = allocVar(this, f.ref, f.expr.p, null, null, null);
        v.kind = f.kind;
      }
      this.curInstance++;
      this.curInstance = this.curInstance;
    }
    var priority = 0;
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = -3000;
    0++;
    // allocI32@53
    var initPrio.init = allocI32(alloc_bytes(4), 1);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = -2000;
    0++;
    // allocI32@53
    var initPrio.vert = allocI32(alloc_bytes(4), 1);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = -1000;
    0++;
    // allocI32@53
    var initPrio.frag = allocI32(alloc_bytes(4), 1);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = -2500;
    0++;
    // allocI32@53
    var initPrio.main = allocI32(alloc_bytes(4), 1);
    var shaderOffset.vert = -1500;
    var shaderOffset.frag = -500;
    while (shadersData.length > 0) {
      if (shadersData.length <= 0) {
        s = null;
      }
      s = shadersData.array[0];
      0++;
      if (this.mode == [unknown enum variant]) {
        // startsWith@15800
        if (startsWith(s.name, "batchShader_")) {
        }
      }
      this.isBatchShader = false;
      while (s.funs.length > 0) {
        if (s.funs.length <= 0) {
          f = null;
        }
        f = s.funs.array[0];
        0++;
        // allocVar@24931
        v = allocVar(this, f.ref, f.expr.p, null, null, null);
        if (v.kind == null) {
          // thrown@23
          throw thrown("assert")
        }
        switch (v.kind.constructorIndex) {
          case 0:
            if (this.mode == [unknown enum variant]) {
              // enumConstructor@16378
              // toLowerCase@1
              // __add__@21
              // __add__@21
              // thrown@23
              throw thrown("Unexpected " + enumConstructor(v.kind).toLowerCase() + "() function in compute shader")
            }
            if (v.kind == [unknown enum variant]) {
              var offset = shaderOffset.vert;
            }
            offset = shaderOffset.frag;
            // __add__@21
            if (v.kind == [unknown enum variant]) {
            }
            // __add__@21
            if (v.kind == [unknown enum variant]) {
            }
            // addShader@24934
          case 2:
            var isBatchInit = false;
            if (f.ref.name != null) {
              if (f.ref.name.length == 16) {
                // string_compare@2484
              }
            }
            if (string_compare(f.ref.name.bytes, "__init__fragment", f.ref.name.length) != 0) {
              if (f.ref.name != null) {
                if (f.ref.name.length == 12) {
                  // string_compare@2484
                }
              }
            }
            if (string_compare(f.ref.name.bytes, "__init__main", f.ref.name.length) != 0) {
              if (f.ref.name != null) {
                if (f.ref.name.length == 14) {
                  // string_compare@2484
                }
              }
            }
            if (string_compare(f.ref.name.bytes, "__init__vertex", f.ref.name.length) != 0) {
              var prio = initPrio.init;
              isBatchInit = this.isBatchShader;
              var status = [unknown enum variant];
              prio = initPrio.frag;
              status = [unknown enum variant];
              prio = initPrio.main;
              status = [unknown enum variant];
            }
            prio = initPrio.vert;
            status = [unknown enum variant];
            if (f.expr.e.constructorIndex == 4) {
              var el = f.expr.e.0;
              var index = 0;
              while (el.length > 0) {
                if (el.length <= 0) {
                  var e = null;
                }
                e = el.array[0];
                0++;
                // __add__@21
                // __add__@21
                reg63++;
                // itos@24
                // __alloc__@16
                // __add__@21
                if (prio.length <= 0) {
                  // __expand@332
                  prio.__expand(0);
                }
                reg73++;
                prio.bytes[0 << 2] = reg73;
                // addShader@24934
              }
            }
            // __add__@21
            // __add__@21
            if (prio.length <= 0) {
              // __expand@332
              prio.__expand(0);
            }
            reg68++;
            prio.bytes[0 << 2] = reg68;
            // addShader@24934
          case 3:
            // __add__@21
            // thrown@23
            throw thrown("Unexpected helper function in linker " + v.v.name)
            if (this.mode != [unknown enum variant]) {
              // thrown@23
              throw thrown("Unexpected main() outside compute shader")
            }
            // addShader@24934
            addShader(this, s.name, [unknown enum variant], f.expr, priority, false).isCompute = true;
        }
      }
      priority++;
    }
    // closure : sortByPriorityDesc@24935
    if (this.sortByPriorityDesc == null) {
    } else {
      // closure : <none>@36995
    }
    // sort@68
    this.shaders.sort(this.sortByPriorityDesc.<none>);
    var uid = 0;
    while (this.shaders.length > 0) {
      if (this.shaders.length <= 0) {
        s = null;
      }
      s = this.shaders.array[0];
      0++;
      reg58++;
      s.uid = uid;
    }
    var ventry = new hxsl._Linker.ShaderInfos@16567("<vertexEntry>", [unknown enum variant]);
    ventry.deps = new haxe.ds.ObjectMap@347();
    if (outVars.length > 0) {
      if (outVars.length <= 0) {
      }
      // allocVar@24931
      // buildDependency@24936
      this.buildDependency(ventry, allocVar(this, outVars.array[0], null, null, null, null), false);
    }
    var fentry = new hxsl._Linker.ShaderInfos@16567("<fragmentEntry>", [unknown enum variant]);
    fentry.deps = new haxe.ds.ObjectMap@347();
    while (outVars.length > 0) {
      if (outVars.length <= 0) {
        v = null;
      }
      v = outVars.array[0];
      0++;
      // allocVar@24931
      // buildDependency@24936
      this.buildDependency(fentry, allocVar(this, v, null, null, null, null), false);
    }
    while (this.shaders.length > 0) {
      if (this.shaders.length <= 0) {
        s = null;
      }
      s = this.shaders.array[0];
      0++;
      if (!s.hasDiscard) {
        if (!s.isCompute) {
        }
      }
      if (s.hasSyntax) {
        // initDependencies@24937
        this.initDependencies(s);
        if (s.stage == [unknown enum variant]) {
          // set@2567
          ventry.deps.set(s, true);
        }
        // set@2567
        fentry.deps.set(s, true);
      }
    }
    while (this.shaders.length > 0) {
      if (this.shaders.length <= 0) {
        s = null;
      }
      s = this.shaders.array[0];
      0++;
      if (s.stage != [unknown enum variant]) {
        continue;
      }
      var onlyParams = true;
      while (s.readVars.length > 0) {
        if (s.readVars.length <= 0) {
          var r = null;
        }
        r = s.readVars.array[0];
        0++;
        if (r.v.kind != [unknown enum variant]) {
          onlyParams = false;
          break;
        }
      }
      if (onlyParams) {
        if (hxsl.$Debug.TRACE) {
          // __add__@21
          // __add__@21
          msg = "Force " + s.name + " into fragment since it only reads params";
          i = 0;
          while (this.debugDepth > i) {
            i++;
            // __add__@21
            msg = "    " + msg;
          }
          new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
          new dynobj@10325()["lineNumber"] = 31;
          new dynobj@10325()["className"] = "hxsl.Linker";
          new dynobj@10325()["methodName"] = "link";
          trace(msg);
        }
        s.stage = [unknown enum variant];
      }
    }
    while (this.shaders.length > 0) {
      if (this.shaders.length <= 0) {
        s = null;
      }
      s = this.shaders.array[0];
      0++;
      if (s.deps == null) {
        continue;
      }
      if (s.stage == [unknown enum variant]) {
        // keys@2571
        var d = s.deps.keys();
        while (d.hasNext()) {
          d = d.next();
          if (d.stage == [unknown enum variant]) {
            if (hxsl.$Debug.TRACE) {
              // __add__@21
              // __add__@21
              msg = s.name + " marked as fragment because of " + d.name;
              i = 0;
              while (this.debugDepth > i) {
                i++;
                // __add__@21
                msg = "    " + msg;
              }
              new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
              new dynobj@10325()["lineNumber"] = 31;
              new dynobj@10325()["className"] = "hxsl.Linker";
              new dynobj@10325()["methodName"] = "link";
              trace(msg);
            }
            s.stage = [unknown enum variant];
            break;
          }
        }
      }
      if (s.stage == [unknown enum variant]) {
        // keys@2571
        d = s.deps.keys();
        while (d.hasNext()) {
          d = d.next();
          if (d.stage == [unknown enum variant]) {
            if (hxsl.$Debug.TRACE) {
              // __add__@21
              // __add__@21
              msg = d.name + " marked as vertex because of " + s.name;
              i = 0;
              while (this.debugDepth > i) {
                i++;
                // __add__@21
                msg = "    " + msg;
              }
              new dynobj@10325()["fileName"] = "hxsl/Debug.hx";
              new dynobj@10325()["lineNumber"] = 31;
              new dynobj@10325()["className"] = "hxsl.Linker";
              new dynobj@10325()["methodName"] = "link";
              trace(msg);
            }
            d.stage = [unknown enum variant];
          }
        }
      }
    }
    // alloc_array@333
    // <none>@334
    v = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    f = <none>(alloc_array([missing expr], 0));
    // collect@24938
    collect(this, ventry, v, f, [unknown enum variant]);
    // pop@63
    if (v.pop() != ventry) {
      // thrown@23
      throw thrown("assert")
    }
    // collect@24938
    collect(this, fentry, v, f, [unknown enum variant]);
    // pop@63
    if (f.pop() != fentry) {
      // thrown@23
      throw thrown("assert")
    }
    while (this.shaders.length > 0) {
      if (this.shaders.length <= 0) {
        s = null;
      }
      s = this.shaders.array[0];
      0++;
      s.marked = 0;
    }
    // concat@60
    while (v.concat(f).length > 0) {
      if (v.concat(f).length <= 0) {
        s = null;
      }
      s = v.concat(f).array[0];
      0++;
      // keys@2571
      d = s.deps.keys();
      while (d.hasNext()) {
        d = d.next();
        if (d.marked == 0) {
          // __add__@21
          // __add__@21
          // __add__@21
          // error@24929
        }
      }
      s.marked = s.marked || 2;
    }
    // alloc_array@333
    // <none>@334
    outVars = <none>(alloc_array([missing expr], 0));
    var varMap = new haxe.ds.IntMap@344();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var addVar = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = outVars;
    // closure capture
    <construct0>().1 = varMap;
    // closure capture
    <construct0>().2 = addVar;
    // closure : <none>@36996
    if (addVar.length <= 0) {
      // __expand@84
      addVar.__expand(0);
    }
    addVar.array[0] = (v: other, _: hxsl._Linker.AllocatedVar) -> {
      // exists@2581
      if (v.1.exists(reg1.id)) {
        return;
      }
      // set@2579
      v.1.set(reg1.id, true);
      if (reg1.v.parent != null) {
        if (v.2.length <= 0) {
        }
        v.2.array[0](reg1.parent);
      } else {
        // push@64
      }
    };
    // concat@60
    while (v.concat(f).length > 0) {
      if (v.concat(f).length <= 0) {
        s = null;
      }
      s = v.concat(f).array[0];
      0++;
      while (s.readVars.length > 0) {
        if (s.readVars.length <= 0) {
          v = null;
        }
        v = s.readVars.array[0];
        0++;
        if (addVar.length <= 0) {
        }
        addVar.array[0](v);
      }
      while (s.writeVars.length > 0) {
        if (s.writeVars.length <= 0) {
          v = null;
        }
        v = s.writeVars.array[0];
        0++;
        if (addVar.length <= 0) {
        }
        addVar.array[0](v);
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var cleanVar = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = varMap;
    // closure capture
    <construct0>().1 = cleanVar;
    // closure : <none>@36997
    if (cleanVar.length <= 0) {
      // __expand@84
      cleanVar.__expand(0);
    }
    cleanVar.array[0] = (v: other, _: hxsl.TVar) -> {
      if (reg1.type.constructorIndex == 13) {
        var vl = reg1.type.0;
        if (reg1.kind != [unknown enum variant]) {
          // alloc_array@333
          // <none>@334
          var vout = <none>(alloc_array([missing expr], 0));
          while (vl.length > 0) {
            if (vl.length <= 0) {
              v = null;
            }
            v = vl.array[0];
            0++;
            // exists@2581
            if (v.0.exists(v.id)) {
              if (v.1.length <= 0) {
              }
              v.1.array[0](v);
              // push@64
            }
          }
          reg1.type = TStruct(vout);
        }
      }
    };
    while (outVars.length > 0) {
      if (outVars.length <= 0) {
        v = null;
      }
      v = outVars.array[0];
      0++;
      if (cleanVar.length <= 0) {
      }
      cleanVar.array[0](v);
    }
    // closure : <none>@36998
    var build = outVars.<none>;
    var funs = if (this.mode == [unknown enum variant]) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = build([unknown enum variant], "main", v);
      // <none>@334
      <none>(alloc_array([missing expr], 1));
    } else {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = build([unknown enum variant], "vertex", v);
      alloc_array([missing expr], 2)[1] = build([unknown enum variant], "fragment", f);
      // <none>@334
      <none>(alloc_array([missing expr], 2));
    };
    while (dupShaders.length > 0) {
      if (dupShaders.length <= 0) {
        d = null;
      }
      d = dupShaders.array[0];
      0++;
      while (d.cloned.vars.length > 0) {
        i = 0;
        i++;
        if (d.cloned.vars.length <= i) {
        }
        // allocVar@24931
        if (allocVar(this, d.cloned.vars.array[i], null, null, null, null).merged == null) {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = allocVar(this, d.cloned.vars.array[i], null, null, null, null).mergedV;
          // <none>@334
          allocVar(this, d.cloned.vars.array[i], null, null, null, null).merged = <none>(alloc_array([missing expr], 1));
        }
        if (d.origin.vars.length <= i) {
        }
        // unshift@71
        allocVar(this, d.cloned.vars.array[i], null, null, null, null).merged.unshift(d.origin.vars.array[i]);
      }
    }
    return {funs: funs, name: "out", vars: outVars};
  }
}

class hxsl._Linker.AllocatedVar {
  var id: Int;
  var v: hxsl.TVar;
  var path: <none>;
  var mergedV: hxsl.TVar;
  var merged: hl.types.ArrayObj;
  var kind: other;
  var parent: hxsl._Linker.AllocatedVar;
  var rootShaderName: <none>;
  var instanceIndex: Int;

  static function __constructor__(_: hxsl._Linker.AllocatedVar) {}

  function get_merged(): hl.types.ArrayObj {
    if (this.merged == null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = this.mergedV;
      // <none>@334
      this.merged = <none>(alloc_array([missing expr], 1));
    }
    return this.merged;
  }
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(v: other, _: hxsl._Linker.AllocatedVar) {
  // exists@2581
  if (v.1.exists(reg1.id)) {
    return;
  }
  // set@2579
  v.1.set(reg1.id, true);
  if (reg1.v.parent != null) {
    if (v.2.length <= 0) {
    }
    v.2.array[0](reg1.parent);
  } else {
    // push@64
  }
}

static function <none>(v: other, _: hxsl.TVar) {
  if (reg1.type.constructorIndex == 13) {
    var vl = reg1.type.0;
    if (reg1.kind != [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      var vout = <none>(alloc_array([missing expr], 0));
      while (vl.length > 0) {
        if (vl.length <= 0) {
          v = null;
        }
        v = vl.array[0];
        0++;
        // exists@2581
        if (v.0.exists(v.id)) {
          if (v.1.length <= 0) {
          }
          v.1.array[0](v);
          // push@64
        }
      }
      reg1.type = TStruct(vout);
    }
  }
}

static function <none>(kind: hl.types.ArrayObj, name: other, a: <none>, _: hl.types.ArrayObj): other {
  // alloc_array@333
  // <none>@334
  [missing expr][0] = {args: <none>(alloc_array([missing expr], 0)), ret: [unknown enum variant]};
  var v = new hxsl.TVar@438(allocVarId(), a, TFun(<none>(alloc_array([missing expr], 0))), [unknown enum variant], null, null);
  while (reg3.length > 0) {
    if (reg3.length <= 0) {
      var s = null;
    }
    s = reg3.array[0];
    0++;
    if (s.body.e.constructorIndex == 4) {
      var el = s.body.e.0;
      while (el.length > 0) {
        if (el.length <= 0) {
          var e = null;
        }
        e = el.array[0];
        0++;
      }
    }
  }
  if (null.length == 0) {
  } else {
    if (null.length <= 0) {
    }
  }
  // alloc_array@333
  // <none>@334
  return {args: <none>(alloc_array([missing expr], 0)), expr: new hxsl.TExpr@506(TBlock(null), [unknown enum variant], null.array[0].p), kind: name, ref: v, ret: [unknown enum variant]};
}

