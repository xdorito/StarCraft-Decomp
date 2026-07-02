// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.$Printer extends hl.Class {
  var SWIZ: hl.types.ArrayObj;

  dynamic function toString(varId: other): <none> {
    varId = if (varId == null) {
      false;
    } else {
      varId;
    };
    // exprString@36844
    return new hxsl.Printer@31346(varId).exprString(e);
  }

  dynamic function opStr(): <none> {
    switch (op.constructorIndex) {
      default:
        // string@388
        // __add__@21
        return "??" + string(op);
        return "+";
        return "*";
        return "/";
        return "-";
        return "=";
        return "==";
        return "!=";
        return ">";
        return ">=";
        return "<";
        return "<=";
        return "&";
        return "|";
        return "^";
        return "&&";
        return "||";
        return "<<";
        return ">>";
        return ">>>";
        return "%";
        op = op.0;
        // opStr@36850
        // string@388
        // __add__@21
        return string(opStr(op)) + "=";
        return "...";
        return "=>";
    }
  }

  dynamic function __constructor__(_: other) {
    varId = if (varId == null) {
      false;
    } else {
      varId;
    };
    this.varId = varId;
  }

  dynamic function shaderToString(varId: other): <none> {
    varId = if (varId == null) {
      false;
    } else {
      varId;
    };
    // shaderString@36841
    return new hxsl.Printer@31346(varId).shaderString(s);
  }

  dynamic function check(from: hl.types.ArrayObj) {
    try {
      var vars = new haxe.ds.IntMap@344();
      // alloc_array@333
      // alloc_array@333
      // <none>@334
      alloc_array([missing expr], 1)[0] = <none>(alloc_array([missing expr], 0));
      // <none>@334
      var regVars = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var regVar = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = vars;
      // closure capture
      <construct0>().1 = regVars;
      // closure capture
      <construct0>().2 = regVar;
      // closure : <none>@37014
      if (regVar.length <= 0) {
        // __expand@84
        regVar.__expand(0);
      }
      regVar.array[0] = (v: other, reg: hxsl.TVar, _: Bool) -> {
        if (reg2) {
          // exists@2581
          if (v.0.exists(reg.id)) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("Duplicate var " + reg.id)
          }
          // set@2579
          v.0.set(reg.id, reg);
          if (v.1.length <= 0) {
          }
          // push@64
        } else {
          // remove@2582
        }
        if (reg.type.constructorIndex == 13) {
          var vl = reg.type.0;
          while (vl.length > 0) {
            if (vl.length <= 0) {
              v = null;
            }
            v = vl.array[0];
            0++;
            if (v.2.length <= 0) {
            }
            v.2.array[0](v, reg2);
          }
        }
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var checkExpr = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = vars;
      // closure capture
      <construct0>().1 = regVars;
      // closure capture
      <construct0>().2 = regVar;
      // closure capture
      <construct0>().3 = checkExpr;
      // closure : <none>@37015
      if (checkExpr.length <= 0) {
        // __expand@84
        checkExpr.__expand(0);
      }
      checkExpr.array[0] = (e: other, _: hxsl.TExpr) -> {
        switch (reg1.e.constructorIndex) {
          default:
            if (e.3.length <= 0) {
            }
            // iter@26441
            iter(reg1, e.3.array[0]);
          case 1:
            var v = reg1.e.0;
            // exists@2581
            if (!e.0.exists(v.id)) {
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // thrown@23
              throw thrown("Unbound var " + v.name + "@" + v.id)
            }
          case 4:
            var el = reg1.e.0;
            var old = if (e.1.length <= 0) {
              null;
            } else {
              old.array[0];
            };
            // alloc_array@333
            // <none>@334
            if (e.1.length <= 0) {
              // __expand@84
              e.1.__expand(0);
            }
            e.1.array[0] = <none>(alloc_array([missing expr], 0));
            while (el.length > 0) {
              if (el.length <= 0) {
                e = null;
              }
              e = el.array[0];
              0++;
              if (e.3.length <= 0) {
              }
              e.3.array[0](e);
            }
            while (null.array[0].length > 0) {
              if (e.1.length <= 0) {
              }
              if (e.1.length <= 0) {
              }
              if (null.array[0].length <= 0) {
                v = null;
              }
              v = null.array[0].array[0];
              0++;
              if (e.2.length <= 0) {
              }
              e.2.array[0](v, false);
            }
            if (e.1.length <= 0) {
              // __expand@84
              e.1.__expand(0);
            }
            e.1.array[0] = old;
          case 7:
            v = reg1.e.0;
            var init = reg1.e.1;
            if (init != null) {
              if (e.3.length <= 0) {
              }
              e.3.array[0](init);
            }
            if (e.2.length <= 0) {
            }
            e.2.array[0](v, true);
          case 13:
            v = reg1.e.0;
            var it = reg1.e.1;
            var loop = reg1.e.2;
            if (e.3.length <= 0) {
            }
            e.3.array[0](it);
            if (e.2.length <= 0) {
            }
            e.2.array[0](v, true);
            if (e.3.length <= 0) {
            }
            e.3.array[0](loop);
            if (e.2.length <= 0) {
            }
            e.2.array[0](v, false);
        }
      };
      while (s.vars.length > 0) {
        if (s.vars.length <= 0) {
          var v = null;
        }
        v = s.vars.array[0];
        0++;
        if (regVar.length <= 0) {
        }
        regVar.array[0](v, true);
      }
      while (s.funs.length > 0) {
        if (s.funs.length <= 0) {
          var f = null;
        }
        f = s.funs.array[0];
        0++;
        while (f.args.length > 0) {
          if (f.args.length <= 0) {
            v = null;
          }
          v = f.args.array[0];
          0++;
          if (regVar.length <= 0) {
          }
          regVar.array[0](v, true);
        }
        if (checkExpr.length <= 0) {
        }
        checkExpr.array[0](f.expr);
        while (f.args.length > 0) {
          if (f.args.length <= 0) {
            v = null;
          }
          v = f.args.array[0];
          0++;
          if (regVar.length <= 0) {
          }
          regVar.array[0](v, false);
        }
      }
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught(regVar.array[0]).__exceptionMessage(), $String)) {
      var e = caught(regVar.array[0]).__exceptionMessage();
      // __add__@21
      // shaderToString@24948
      // __add__@21
      var msg = e + "
    in
" + shaderToString(s, true);
      if (from != null) {
        // alloc_array@333
        // <none>@334
        while (from.length > 0) {
          if (from.length <= 0) {
            s = null;
          }
          s = from.array[0];
          0++;
          // shaderToString@24948
          // push@64
        }
        // join@61
        // __add__@21
        // __add__@21
        msg = msg + "
    from

" + <none>(alloc_array([missing expr], 0)).join("

");
      }
      // thrown@23
      throw thrown(msg)
    }
    throw regVar.array[0]
  }
}

class hxsl.Printer {
  var buffer: StringBuf;
  var varId: Bool;
  static var SWIZ: hl.types.ArrayObj;

  static function toString(e: hxsl.TExpr, varId: other): <none> {
    varId = if (varId == null) {
      false;
    } else {
      varId;
    };
    // exprString@36844
    return new hxsl.Printer@31346(varId).exprString(e);
  }

  static function opStr(op: other): <none> {
    switch (op.constructorIndex) {
      default:
        // string@388
        // __add__@21
        return "??" + string(op);
        return "+";
        return "*";
        return "/";
        return "-";
        return "=";
        return "==";
        return "!=";
        return ">";
        return ">=";
        return "<";
        return "<=";
        return "&";
        return "|";
        return "^";
        return "&&";
        return "||";
        return "<<";
        return ">>";
        return ">>>";
        return "%";
        op = op.0;
        // opStr@36850
        // string@388
        // __add__@21
        return string(opStr(op)) + "=";
        return "...";
        return "=>";
    }
  }

  static function __constructor__(varId: hxsl.Printer, _: other) {
    varId = if (varId == null) {
      false;
    } else {
      varId;
    };
    this.varId = varId;
  }

  static function shaderToString(s: other, varId: other): <none> {
    varId = if (varId == null) {
      false;
    } else {
      varId;
    };
    // shaderString@36841
    return new hxsl.Printer@31346(varId).shaderString(s);
  }

  static function check(s: other, from: hl.types.ArrayObj) {
    try {
      var vars = new haxe.ds.IntMap@344();
      // alloc_array@333
      // alloc_array@333
      // <none>@334
      alloc_array([missing expr], 1)[0] = <none>(alloc_array([missing expr], 0));
      // <none>@334
      var regVars = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var regVar = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = vars;
      // closure capture
      <construct0>().1 = regVars;
      // closure capture
      <construct0>().2 = regVar;
      // closure : <none>@37014
      if (regVar.length <= 0) {
        // __expand@84
        regVar.__expand(0);
      }
      regVar.array[0] = (v: other, reg: hxsl.TVar, _: Bool) -> {
        if (reg2) {
          // exists@2581
          if (v.0.exists(reg.id)) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("Duplicate var " + reg.id)
          }
          // set@2579
          v.0.set(reg.id, reg);
          if (v.1.length <= 0) {
          }
          // push@64
        } else {
          // remove@2582
        }
        if (reg.type.constructorIndex == 13) {
          var vl = reg.type.0;
          while (vl.length > 0) {
            if (vl.length <= 0) {
              v = null;
            }
            v = vl.array[0];
            0++;
            if (v.2.length <= 0) {
            }
            v.2.array[0](v, reg2);
          }
        }
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var checkExpr = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = vars;
      // closure capture
      <construct0>().1 = regVars;
      // closure capture
      <construct0>().2 = regVar;
      // closure capture
      <construct0>().3 = checkExpr;
      // closure : <none>@37015
      if (checkExpr.length <= 0) {
        // __expand@84
        checkExpr.__expand(0);
      }
      checkExpr.array[0] = (e: other, _: hxsl.TExpr) -> {
        switch (reg1.e.constructorIndex) {
          default:
            if (e.3.length <= 0) {
            }
            // iter@26441
            iter(reg1, e.3.array[0]);
          case 1:
            var v = reg1.e.0;
            // exists@2581
            if (!e.0.exists(v.id)) {
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // thrown@23
              throw thrown("Unbound var " + v.name + "@" + v.id)
            }
          case 4:
            var el = reg1.e.0;
            var old = if (e.1.length <= 0) {
              null;
            } else {
              old.array[0];
            };
            // alloc_array@333
            // <none>@334
            if (e.1.length <= 0) {
              // __expand@84
              e.1.__expand(0);
            }
            e.1.array[0] = <none>(alloc_array([missing expr], 0));
            while (el.length > 0) {
              if (el.length <= 0) {
                e = null;
              }
              e = el.array[0];
              0++;
              if (e.3.length <= 0) {
              }
              e.3.array[0](e);
            }
            while (null.array[0].length > 0) {
              if (e.1.length <= 0) {
              }
              if (e.1.length <= 0) {
              }
              if (null.array[0].length <= 0) {
                v = null;
              }
              v = null.array[0].array[0];
              0++;
              if (e.2.length <= 0) {
              }
              e.2.array[0](v, false);
            }
            if (e.1.length <= 0) {
              // __expand@84
              e.1.__expand(0);
            }
            e.1.array[0] = old;
          case 7:
            v = reg1.e.0;
            var init = reg1.e.1;
            if (init != null) {
              if (e.3.length <= 0) {
              }
              e.3.array[0](init);
            }
            if (e.2.length <= 0) {
            }
            e.2.array[0](v, true);
          case 13:
            v = reg1.e.0;
            var it = reg1.e.1;
            var loop = reg1.e.2;
            if (e.3.length <= 0) {
            }
            e.3.array[0](it);
            if (e.2.length <= 0) {
            }
            e.2.array[0](v, true);
            if (e.3.length <= 0) {
            }
            e.3.array[0](loop);
            if (e.2.length <= 0) {
            }
            e.2.array[0](v, false);
        }
      };
      while (s.vars.length > 0) {
        if (s.vars.length <= 0) {
          var v = null;
        }
        v = s.vars.array[0];
        0++;
        if (regVar.length <= 0) {
        }
        regVar.array[0](v, true);
      }
      while (s.funs.length > 0) {
        if (s.funs.length <= 0) {
          var f = null;
        }
        f = s.funs.array[0];
        0++;
        while (f.args.length > 0) {
          if (f.args.length <= 0) {
            v = null;
          }
          v = f.args.array[0];
          0++;
          if (regVar.length <= 0) {
          }
          regVar.array[0](v, true);
        }
        if (checkExpr.length <= 0) {
        }
        checkExpr.array[0](f.expr);
        while (f.args.length > 0) {
          if (f.args.length <= 0) {
            v = null;
          }
          v = f.args.array[0];
          0++;
          if (regVar.length <= 0) {
          }
          regVar.array[0](v, false);
        }
      }
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught(regVar.array[0]).__exceptionMessage(), $String)) {
      var e = caught(regVar.array[0]).__exceptionMessage();
      // __add__@21
      // shaderToString@24948
      // __add__@21
      var msg = e + "
    in
" + shaderToString(s, true);
      if (from != null) {
        // alloc_array@333
        // <none>@334
        while (from.length > 0) {
          if (from.length <= 0) {
            s = null;
          }
          s = from.array[0];
          0++;
          // shaderToString@24948
          // push@64
        }
        // join@61
        // __add__@21
        // __add__@21
        msg = msg + "
    from

" + <none>(alloc_array([missing expr], 0)).join("

");
      }
      // thrown@23
      throw thrown(msg)
    }
    throw regVar.array[0]
  }

  function add(_: Dynamic) {
    // add@377
    this.buffer.add(v);
  }

  function shaderString(_: other): <none> {
    this.buffer = new StringBuf@3665();
    while (s.vars.length > 0) {
      if (s.vars.length <= 0) {
        var v = null;
      }
      v = s.vars.array[0];
      0++;
      if (v.kind == [unknown enum variant]) {
        continue;
      }
      // addVar@36845
      addVar(this, v, null, null, null);
      // add@377
      this.buffer.add(";
");
    }
    if (s.vars.length > 0) {
      // add@377
      this.buffer.add("
");
    }
    while (s.funs.length > 0) {
      if (s.funs.length <= 0) {
        var f = null;
      }
      f = s.funs.array[0];
      0++;
      // addFun@36846
      this.addFun(f);
      // add@377
      this.buffer.add("

");
    }
    // toString@380
    return this.buffer.toString();
  }

  function varString(_: hxsl.TVar): <none> {
    this.buffer = new StringBuf@3665();
    // addVar@36845
    addVar(this, v, null, null, null);
    // toString@380
    return this.buffer.toString();
  }

  function funString(_: other): <none> {
    this.buffer = new StringBuf@3665();
    // addFun@36846
    this.addFun(f);
    // toString@380
    return this.buffer.toString();
  }

  function exprString(_: hxsl.TExpr): <none> {
    this.buffer = new StringBuf@3665();
    // addExpr@36849
    this.addExpr(e, "");
    // toString@380
    return this.buffer.toString();
  }

  function addVar(defKind: hxsl.TVar, tabs: other, parent: <none>, _: hxsl.TVar) {
    if (tabs == null) {
    }
    if (v.qualifiers != null) {
      while (v.qualifiers.length > 0) {
        if (v.qualifiers.length <= 0) {
          var q = null;
        }
        q = v.qualifiers.array[0];
        0++;
        switch (q.constructorIndex) {
          case 0:
            var max = q.0;
            if (max == null) {
            }
            if (max == null) {
            }
            // string@388
            // __add__@21
            // __add__@21
            // __add__@21
          case 1:
          case 2:
          case 3:
          case 4:
            var n = q.0;
            // __add__@21
            // __add__@21
          case 5:
          case 6:
            var p = q.0;
            // enumConstructor@16378
            // toLowerCase@1
            // __add__@21
          case 7:
            var min = q.0;
            max = q.1;
            // ftos@618
            // __alloc__@16
            // __add__@21
            // __add__@21
            // ftos@618
            // __alloc__@16
            // __add__@21
            // __add__@21
          case 8:
          case 9:
            n = q.0;
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
          case 10:
            var s = q.0;
            // replace@490
            // __add__@21
            // __add__@21
          case 11:
            s = q.0;
            // __add__@21
            // __add__@21
          case 12:
            s = q.0;
            // __add__@21
            // __add__@21
          case 13:
          case 14:
          case 15:
        }
        // __add__@21
        // __add__@21
        // add@377
        this.buffer.add("@" + "noVar" + " ");
      }
    }
    if (v.kind != defKind) {
      switch (v.kind.constructorIndex) {
        case 0:
          // add@377
          this.buffer.add("@global ");
        case 1:
          // add@377
          this.buffer.add("@input ");
        case 2:
          // add@377
          this.buffer.add("@param ");
        case 3:
          // add@377
          this.buffer.add("@var ");
        case 4:
          // add@377
          this.buffer.add("@local ");
        case 5:
          // add@377
          this.buffer.add("@output ");
        case 6:
          // add@377
          this.buffer.add("@function ");
      }
    }
    if (parent != null) {
    }
    if (v.parent == parent) {
      if (this.varId) {
        // itos@24
        // __alloc__@16
        // __add__@21
      }
      // __add__@21
      // add@377
      this.buffer.add(v.name + "");
    } else {
      // add@377
      this.buffer.add("var ");
      // addVarName@36847
      this.addVarName(v);
    }
    // add@377
    this.buffer.add(" : ");
    if (v.type.constructorIndex == 13) {
      var vl = v.type.0;
      // add@377
      this.buffer.add("{");
      var first = true;
      while (vl.length > 0) {
        if (vl.length <= 0) {
          var childV = null;
        }
        childV = vl.array[0];
        0++;
        if (first) {
          first = false;
        }
        // add@377
        this.buffer.add(", ");
        // addVar@36845
        addVar(this, childV, v.kind, "", v);
      }
      // add@377
      this.buffer.add("}");
    } else {
      // toString@26438
      // add@377
      this.buffer.add(toString(v.type));
    }
  }

  function addFun(_: other) {
    // __add__@21
    // __add__@21
    // add@377
    this.buffer.add("function " + f.ref.name + "(");
    var first = true;
    while (f.args.length > 0) {
      if (f.args.length <= 0) {
        var a = null;
      }
      a = f.args.array[0];
      0++;
      if (first) {
        // add@377
        this.buffer.add(" ");
        first = false;
      }
      // add@377
      this.buffer.add(", ");
      // addVar@36845
      addVar(this, a, [unknown enum variant], null, null);
    }
    if (f.args.length > 0) {
      // add@377
      this.buffer.add(" ");
    }
    // toString@26438
    // __add__@21
    // __add__@21
    // add@377
    this.buffer.add(") : " + toString(f.ret) + " ");
    // addExpr@36849
    this.addExpr(f.expr, "");
  }

  function addVarName(_: hxsl.TVar) {
    if (v.parent != null) {
      // addVarName@36847
      this.addVarName(v.parent);
      // add@377
      this.buffer.add(".");
    }
    // add@377
    this.buffer.add(v.name);
    if (this.varId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // add@377
      this.buffer.add("@" + v.id);
    }
  }

  function addConst(_: other) {
    switch (c.constructorIndex) {
      case 0:
      case 1:
        var b = c.0;
      case 2:
        var i = c.0;
      case 3:
        var f = c.0;
      case 4:
        var s = c.0;
        // __add__@21
        // __add__@21
    }
    // add@377
    this.buffer.add(""" + s + """);
  }

  function addExpr(tabs: hxsl.TExpr, _: <none>) {
    switch (e.e.constructorIndex) {
      case 0:
        var c = e.e.0;
        // addConst@36848
        this.addConst(c);
      case 1:
        var v = e.e.0;
        // addVarName@36847
        this.addVarName(v);
      case 2:
        var g = e.e.0;
        // toString@36833
        // add@377
        this.buffer.add(toString(g));
      case 3:
        e = e.e.0;
        // add@377
        this.buffer.add("(");
        // addExpr@36849
        this.addExpr(e, tabs);
        // add@377
        this.buffer.add(")");
      case 4:
        var el = e.e.0;
        // add@377
        this.buffer.add("{");
        // __add__@21
        tabs = tabs + "	";
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          // __add__@21
          // add@377
          this.buffer.add("
" + tabs);
          // addExpr@36849
          this.addExpr(e, tabs);
          // add@377
          this.buffer.add(";");
        }
        // substr@8
        tabs = tabs.substr(1, null);
        if (el.length > 0) {
          // __add__@21
          // add@377
          this.buffer.add("
" + tabs);
        }
        // add@377
        this.buffer.add("}");
      case 5:
        var op = e.e.0;
        var e1 = e.e.1;
        var e2 = e.e.2;
        // addExpr@36849
        this.addExpr(e1, tabs);
        // opStr@36850
        // __add__@21
        // __add__@21
        // add@377
        this.buffer.add(" " + opStr(op) + " ");
        // addExpr@36849
        this.addExpr(e2, tabs);
      case 6:
        op = e.e.0;
        e = e.e.1;
        switch (op.constructorIndex) {
          default:
            // thrown@23
            throw thrown("assert")
          case 1:
          case 2:
          case 3:
          case 4:
        }
        // add@377
        this.buffer.add("~");
        // addExpr@36849
        this.addExpr(e, tabs);
      case 7:
        v = e.e.0;
        var init = e.e.1;
        // addVar@36845
        addVar(this, v, [unknown enum variant], tabs, null);
        if (init != null) {
          // add@377
          this.buffer.add(" = ");
          // addExpr@36849
          this.addExpr(init, tabs);
        }
      case 8:
        e = e.e.0;
        el = e.e.1;
        // addExpr@36849
        this.addExpr(e, tabs);
        // add@377
        this.buffer.add("(");
        var first = true;
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          if (first) {
            first = false;
          }
          // add@377
          this.buffer.add(", ");
          // addExpr@36849
          this.addExpr(e, tabs);
        }
        // add@377
        this.buffer.add(")");
      case 9:
        e = e.e.0;
        var regs = e.e.1;
        // addExpr@36849
        this.addExpr(e, tabs);
        // add@377
        this.buffer.add(".");
        while (regs.length > 0) {
          if (regs.length <= 0) {
            var r = null;
          }
          r = regs.array[0];
          0++;
          if (hxsl.$Printer.SWIZ.length <= r.constructorIndex) {
          }
          // add@377
          this.buffer.add(hxsl.$Printer.SWIZ.array[r.constructorIndex]);
        }
      case 10:
        var cond = e.e.0;
        var eif = e.e.1;
        var eelse = e.e.2;
        // add@377
        this.buffer.add("if( ");
        // addExpr@36849
        this.addExpr(cond, tabs);
        // add@377
        this.buffer.add(" ) ");
        // addExpr@36849
        this.addExpr(eif, tabs);
        if (eelse != null) {
          // add@377
          this.buffer.add(" else ");
          // addExpr@36849
          this.addExpr(eelse, tabs);
        }
      case 11:
        // add@377
        this.buffer.add("discard");
      case 12:
        e = e.e.0;
        // add@377
        this.buffer.add("return");
        if (e != null) {
          // add@377
          this.buffer.add(" ");
          // addExpr@36849
          this.addExpr(e, tabs);
        }
      case 13:
        v = e.e.0;
        var it = e.e.1;
        var loop = e.e.2;
        // add@377
        this.buffer.add("for( ");
        // addVarName@36847
        this.addVarName(v);
        // add@377
        this.buffer.add(" in ");
        // addExpr@36849
        this.addExpr(it, tabs);
        // add@377
        this.buffer.add(" ) ");
        // addExpr@36849
        this.addExpr(loop, tabs);
      case 14:
        // add@377
        this.buffer.add("continue");
      case 15:
        // add@377
        this.buffer.add("break");
      case 16:
        e1 = e.e.0;
        e2 = e.e.1;
        // addExpr@36849
        this.addExpr(e1, tabs);
        // add@377
        this.buffer.add("[");
        // addExpr@36849
        this.addExpr(e2, tabs);
        // add@377
        this.buffer.add("]");
      case 17:
        el = e.e.0;
        // add@377
        this.buffer.add("[");
        first = true;
        while (el.length > 0) {
          if (el.length <= 0) {
            e = null;
          }
          e = el.array[0];
          0++;
          if (first) {
            first = false;
          }
          // add@377
          this.buffer.add(", ");
          // addExpr@36849
          this.addExpr(e, tabs);
        }
        // add@377
        this.buffer.add("]");
      case 18:
        e = e.e.0;
        var cases = e.e.1;
        var def = e.e.2;
        // add@377
        this.buffer.add("switch( ");
        // addExpr@36849
        this.addExpr(e, tabs);
        // add@377
        this.buffer.add(") {");
        var old = tabs;
        while (cases.length > 0) {
          if (cases.length <= 0) {
            c = null;
          }
          c = cases.array[0];
          0++;
          // __add__@21
          // add@377
          this.buffer.add("
" + old);
          // add@377
          this.buffer.add("case ");
          first = true;
          while (c.values.length > 0) {
            if (c.values.length <= 0) {
              v = null;
            }
            v = c.values.array[0];
            0++;
            if (first) {
              first = false;
            }
            // add@377
            this.buffer.add(", ");
            // addExpr@36849
            this.addExpr(v, old);
          }
          // __add__@21
          tabs = old + "	";
          // __add__@21
          // add@377
          this.buffer.add(":
" + tabs);
          // addExpr@36849
          this.addExpr(c.expr, tabs);
          tabs = old;
        }
        if (def != null) {
          // __add__@21
          // add@377
          this.buffer.add("
" + tabs);
          // __add__@21
          tabs = tabs + "	";
          // __add__@21
          // add@377
          this.buffer.add("default:
" + tabs);
          // addExpr@36849
          this.addExpr(def, tabs);
          tabs = tabs;
        }
        // __add__@21
        // __add__@21
        // add@377
        this.buffer.add("
" + tabs + "}");
      case 19:
        e = e.e.0;
        loop = e.e.1;
        if (e.e.2 == false) {
          old = tabs;
          // __add__@21
          tabs = old + "	";
          // __add__@21
          // add@377
          this.buffer.add("do {
" + tabs);
          // addExpr@36849
          this.addExpr(loop, tabs);
          // __add__@21
          // __add__@21
          // add@377
          this.buffer.add("
" + old + "} while( ");
          // addExpr@36849
          this.addExpr(e, old);
          // add@377
          this.buffer.add(" )");
        } else {
          // add@377
          this.buffer.add("while( ");
          // addExpr@36849
          this.addExpr(e, tabs);
          old = tabs;
          // __add__@21
          tabs = old + "	";
          // __add__@21
          // add@377
          this.buffer.add(" ) {
" + tabs);
          // addExpr@36849
          this.addExpr(loop, tabs);
          // __add__@21
          // __add__@21
          // add@377
          this.buffer.add("
" + old + "}");
        }
      case 20:
        var m = e.e.0;
        var args = e.e.1;
        e = e.e.2;
        // add@377
        this.buffer.add("@");
        // add@377
        this.buffer.add(m);
        if (args.length > 0) {
          // add@377
          this.buffer.add("(");
          first = true;
          while (args.length > 0) {
            if (args.length <= 0) {
              c = null;
            }
            c = args.array[0];
            0++;
            if (first) {
              first = false;
            }
            // add@377
            this.buffer.add(", ");
            // addConst@36848
            this.addConst(c);
          }
          // add@377
          this.buffer.add(")");
        }
        // add@377
        this.buffer.add(" ");
        // addExpr@36849
        this.addExpr(e, tabs);
      case 21:
        e = e.e.0;
        var name = e.e.1;
        // addExpr@36849
        this.addExpr(e, tabs);
        // add@377
        this.buffer.add(".");
        // add@377
        this.buffer.add(name);
      case 22:
        var target = e.e.0;
        var code = e.e.1;
        args = e.e.2;
        // add@377
        this.buffer.add("Syntax.");
        // add@377
        this.buffer.add(target);
        // add@377
        this.buffer.add("(");
        // addConst@36848
        this.addConst(CString(code));
        while (args.length > 0) {
          if (args.length <= 0) {
            var arg = null;
          }
          arg = args.array[0];
          0++;
          switch (arg.access.constructorIndex) {
            case 0:
              // add@377
              this.buffer.add(", @r ");
            case 1:
              // add@377
              this.buffer.add(", @w ");
            case 2:
              // add@377
              this.buffer.add(", @rw ");
          }
          // addExpr@36849
          this.addExpr(arg.e, tabs);
        }
        // add@377
        this.buffer.add(")");
    }
  }
}

static function <none>(v: other, reg: hxsl.TVar, _: Bool) {
  if (reg2) {
    // exists@2581
    if (v.0.exists(reg.id)) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Duplicate var " + reg.id)
    }
    // set@2579
    v.0.set(reg.id, reg);
    if (v.1.length <= 0) {
    }
    // push@64
  } else {
    // remove@2582
  }
  if (reg.type.constructorIndex == 13) {
    var vl = reg.type.0;
    while (vl.length > 0) {
      if (vl.length <= 0) {
        v = null;
      }
      v = vl.array[0];
      0++;
      if (v.2.length <= 0) {
      }
      v.2.array[0](v, reg2);
    }
  }
}

static function <none>(e: other, _: hxsl.TExpr) {
  switch (reg1.e.constructorIndex) {
    default:
      if (e.3.length <= 0) {
      }
      // iter@26441
      iter(reg1, e.3.array[0]);
    case 1:
      var v = reg1.e.0;
      // exists@2581
      if (!e.0.exists(v.id)) {
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unbound var " + v.name + "@" + v.id)
      }
    case 4:
      var el = reg1.e.0;
      var old = if (e.1.length <= 0) {
        null;
      } else {
        old.array[0];
      };
      // alloc_array@333
      // <none>@334
      if (e.1.length <= 0) {
        // __expand@84
        e.1.__expand(0);
      }
      e.1.array[0] = <none>(alloc_array([missing expr], 0));
      while (el.length > 0) {
        if (el.length <= 0) {
          e = null;
        }
        e = el.array[0];
        0++;
        if (e.3.length <= 0) {
        }
        e.3.array[0](e);
      }
      while (null.array[0].length > 0) {
        if (e.1.length <= 0) {
        }
        if (e.1.length <= 0) {
        }
        if (null.array[0].length <= 0) {
          v = null;
        }
        v = null.array[0].array[0];
        0++;
        if (e.2.length <= 0) {
        }
        e.2.array[0](v, false);
      }
      if (e.1.length <= 0) {
        // __expand@84
        e.1.__expand(0);
      }
      e.1.array[0] = old;
    case 7:
      v = reg1.e.0;
      var init = reg1.e.1;
      if (init != null) {
        if (e.3.length <= 0) {
        }
        e.3.array[0](init);
      }
      if (e.2.length <= 0) {
      }
      e.2.array[0](v, true);
    case 13:
      v = reg1.e.0;
      var it = reg1.e.1;
      var loop = reg1.e.2;
      if (e.3.length <= 0) {
      }
      e.3.array[0](it);
      if (e.2.length <= 0) {
      }
      e.2.array[0](v, true);
      if (e.3.length <= 0) {
      }
      e.3.array[0](loop);
      if (e.2.length <= 0) {
      }
      e.2.array[0](v, false);
  }
}

