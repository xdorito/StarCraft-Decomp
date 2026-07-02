// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hscript.Interp {
  var variables: haxe.ds.StringMap;
  var locals: haxe.ds.StringMap;
  var binops: haxe.ds.StringMap;
  var depth: Int;
  var inTry: Bool;
  var declared: hl.types.ArrayObj;
  var returnValue: Dynamic;
  var curExpr: other;

  static function __constructor__(_: hscript.Interp) {
    this.locals = new haxe.ds.StringMap@137();
    this.declared = new hl.types.ArrayObj@45();
    // resetVariables@9967
    this.resetVariables();
    // initOps@9969
    this.initOps();
  }

  function allowTypeResolve() {
    // closure : resolveType@9966
    // set@533
    this.variables.set("$resolve", this.resolveType);
  }

  function resolveType(_: <none>): Dynamic {
    // resolveClass@16335
    var c = resolveClass(path);
    if (c != null) {
      return c;
    }
    // resolveEnum@16336
    var e = resolveEnum(path);
    if (e != null) {
      return e;
    }
    // __add__@21
    // thrown@23
    throw thrown("Invalid type " + path)
  }

  function resetVariables() {
    this.variables = new haxe.ds.StringMap@137();
    // set@533
    this.variables.set("null", null);
    // set@533
    this.variables.set("true", true);
    // set@533
    this.variables.set("false", false);
    // closure : <none>@27649
    if (this.<none> == null) {
    } else {
      // closure : <none>@27650
    }
    // _makeVarArgs@16412
    // set@533
    this.variables.set("trace", _makeVarArgs(this.<none>.<none>));
  }

  function posInfos(): other {
    if (this.curExpr != null) {
      return {fileName: this.curExpr.origin, lineNumber: this.curExpr.line};
    }
    return {fileName: "hscript", lineNumber: 0};
  }

  function initOps() {
    this.binops = new haxe.ds.StringMap@137();
    // closure : <none>@27651
    // set@533
    this.binops.set("+", this.<none>);
    // closure : <none>@27652
    if (this.<none> == null) {
    } else {
      // closure : <none>@27653
    }
    // set@533
    this.binops.set("-", this.<none>.<none>);
    // closure : <none>@27654
    if (this.<none> == null) {
    } else {
      // closure : <none>@27653
    }
    // set@533
    this.binops.set("*", this.<none>.<none>);
    // closure : <none>@27655
    if (this.<none> == null) {
    } else {
      // closure : <none>@27653
    }
    // set@533
    this.binops.set("/", this.<none>.<none>);
    // closure : <none>@27656
    if (this.<none> == null) {
    } else {
      // closure : <none>@27653
    }
    // set@533
    this.binops.set("%", this.<none>.<none>);
    // closure : <none>@27657
    if (this.<none> == null) {
    } else {
      // closure : <none>@27658
    }
    // set@533
    this.binops.set("&", this.<none>.<none>);
    // closure : <none>@27659
    if (this.<none> == null) {
    } else {
      // closure : <none>@27658
    }
    // set@533
    this.binops.set("|", this.<none>.<none>);
    // closure : <none>@27660
    if (this.<none> == null) {
    } else {
      // closure : <none>@27658
    }
    // set@533
    this.binops.set("^", this.<none>.<none>);
    // closure : <none>@27661
    if (this.<none> == null) {
    } else {
      // closure : <none>@27658
    }
    // set@533
    this.binops.set("<<", this.<none>.<none>);
    // closure : <none>@27662
    if (this.<none> == null) {
    } else {
      // closure : <none>@27658
    }
    // set@533
    this.binops.set(">>", this.<none>.<none>);
    // closure : <none>@27663
    if (this.<none> == null) {
    } else {
      // closure : <none>@27658
    }
    // set@533
    this.binops.set(">>>", this.<none>.<none>);
    // closure : <none>@27664
    if (this.<none> == null) {
    } else {
      // closure : <none>@27665
    }
    // set@533
    this.binops.set("==", this.<none>.<none>);
    // closure : <none>@27666
    if (this.<none> == null) {
    } else {
      // closure : <none>@27665
    }
    // set@533
    this.binops.set("!=", this.<none>.<none>);
    // closure : <none>@27667
    if (this.<none> == null) {
    } else {
      // closure : <none>@27665
    }
    // set@533
    this.binops.set(">=", this.<none>.<none>);
    // closure : <none>@27668
    if (this.<none> == null) {
    } else {
      // closure : <none>@27665
    }
    // set@533
    this.binops.set("<=", this.<none>.<none>);
    // closure : <none>@27669
    if (this.<none> == null) {
    } else {
      // closure : <none>@27665
    }
    // set@533
    this.binops.set(">", this.<none>.<none>);
    // closure : <none>@27670
    if (this.<none> == null) {
    } else {
      // closure : <none>@27665
    }
    // set@533
    this.binops.set("<", this.<none>.<none>);
    // closure : <none>@27671
    if (this.<none> == null) {
    } else {
      // closure : <none>@27665
    }
    // set@533
    this.binops.set("||", this.<none>.<none>);
    // closure : <none>@27672
    if (this.<none> == null) {
    } else {
      // closure : <none>@27665
    }
    // set@533
    this.binops.set("&&", this.<none>.<none>);
    // closure : assign@9971
    // set@533
    this.binops.set("=", this.assign);
    // closure : <none>@27673
    // set@533
    this.binops.set("...", this.<none>);
    // closure : <none>@27674
    if (this.<none> == null) {
    } else {
      // closure : <none>@27665
    }
    // set@533
    this.binops.set("is", this.<none>.<none>);
    // closure : <none>@27675
    // set@533
    this.binops.set("??", this.<none>);
    // closure : <none>@27676
    // assignOp@9972
    this.assignOp("+=", (v1: Dynamic, v2: Dynamic) -> {
      // __add__@391
      return v1 + v2;
    });
    // closure : <none>@27677
    if ((v1: Float, v2: Float) -> {
      return v1 - v2;
    } == null) {
    } else {
      // closure : <none>@27678
    }
    // assignOp@9972
    this.assignOp("-=", (v1: Float, v2: Float) -> {
      return v1 - v2;
    }.<none>);
    // closure : <none>@27679
    if ((v1: Float, v2: Float) -> {
      return v1 * v2;
    } == null) {
    } else {
      // closure : <none>@27678
    }
    // assignOp@9972
    this.assignOp("*=", (v1: Float, v2: Float) -> {
      return v1 * v2;
    }.<none>);
    // closure : <none>@27680
    if ((v1: Float, v2: Float) -> {
      return v1 / v2;
    } == null) {
    } else {
      // closure : <none>@27678
    }
    // assignOp@9972
    this.assignOp("/=", (v1: Float, v2: Float) -> {
      return v1 / v2;
    }.<none>);
    // closure : <none>@27681
    if ((v1: Float, v2: Float) -> {
      return v1 % v2;
    } == null) {
    } else {
      // closure : <none>@27678
    }
    // assignOp@9972
    this.assignOp("%=", (v1: Float, v2: Float) -> {
      return v1 % v2;
    }.<none>);
    // closure : <none>@27682
    if ((v1: Int, v2: Int) -> {
      return v1 && v2;
    } == null) {
    } else {
      // closure : <none>@27683
    }
    // assignOp@9972
    this.assignOp("&=", (v1: Int, v2: Int) -> {
      return v1 && v2;
    }.<none>);
    // closure : <none>@27684
    if ((v1: Int, v2: Int) -> {
      return v1 || v2;
    } == null) {
    } else {
      // closure : <none>@27683
    }
    // assignOp@9972
    this.assignOp("|=", (v1: Int, v2: Int) -> {
      return v1 || v2;
    }.<none>);
    // closure : <none>@27685
    if ((v1: Int, v2: Int) -> {
      return v1 ^ v2;
    } == null) {
    } else {
      // closure : <none>@27683
    }
    // assignOp@9972
    this.assignOp("^=", (v1: Int, v2: Int) -> {
      return v1 ^ v2;
    }.<none>);
    // closure : <none>@27686
    if ((v1: Int, v2: Int) -> {
      return v1 << v2;
    } == null) {
    } else {
      // closure : <none>@27683
    }
    // assignOp@9972
    this.assignOp("<<=", (v1: Int, v2: Int) -> {
      return v1 << v2;
    }.<none>);
    // closure : <none>@27687
    if ((v1: Int, v2: Int) -> {
      return v1 >> v2;
    } == null) {
    } else {
      // closure : <none>@27683
    }
    // assignOp@9972
    this.assignOp(">>=", (v1: Int, v2: Int) -> {
      return v1 >> v2;
    }.<none>);
    // closure : <none>@27688
    if ((v1: Int, v2: Int) -> {
      return v1 >> v2;
    } == null) {
    } else {
      // closure : <none>@27683
    }
    // assignOp@9972
    this.assignOp(">>>=", (v1: Int, v2: Int) -> {
      return v1 >> v2;
    }.<none>);
  }

  function setVar(v: <none>, _: Dynamic): Dynamic {
    // set@533
    this.variables.set(name, v);
    return v;
  }

  function assign(e2: other, _: other): Dynamic {
    // expr@9982
    var v = this.expr(e2);
    switch (e1.e.constructorIndex) {
      default:
        throw [missing expr]
        var id = e1.e.0;
        // get@532
        var l = this.locals.get(id);
        if (l == null) {
          // setVar@9970
        } else {
          l.r = v;
        }
      case 5:
        var e = e1.e.0;
        var f = e1.e.1;
        // expr@9982
        v = this.set(this.expr(e), f, v);
      case 16:
        e = e1.e.0;
        var index = e1.e.1;
        // expr@9982
        var arr = this.expr(e);
        // expr@9982
        index = this.expr(index);
        // isOfType@387
        if (isOfType(arr, haxe.$IMap)) {
          // check@14
          if (!haxe.$IMap.check(arr)) {
            if (arr != null) {
              throw "Cast error"
            }
          }
        } else {
          arr.allowReinterpret(index, v);
        }
    }
    return v;
  }

  function assignOp(fop: <none>, _: Function) {
    // closure capture
    <construct0>().0 = op;
    // closure capture
    <construct0>().1 = fop;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@27689
    // set@533
    this.binops.set(op, (e1: other, e2: other, _: other) -> {
      // evalAssignOp@9973
      return evalAssignOp(e1.2, e1.0, e1.1, e2, reg2);
    });
  }

  function evalAssignOp(fop: <none>, e1: Function, e2: other, _: other): Dynamic {
    switch (e1.e.constructorIndex) {
      default:
        throw [missing expr]
        var id = e1.e.0;
        // get@532
        var l = this.locals.get(id);
        // expr@9982
        // expr@9982
        var v = fop(this.expr(e1), this.expr(e2));
        if (l == null) {
          // setVar@9970
        } else {
          l.r = this.setVar(id, v);
        }
      case 5:
        var e = e1.e.0;
        var f = e1.e.1;
        // expr@9982
        var obj = this.expr(e);
        // expr@9982
        v = fop(this.get(obj, f), this.expr(e2));
        v = this.set(obj, f, v);
      case 16:
        e = e1.e.0;
        var index = e1.e.1;
        // expr@9982
        var arr = this.expr(e);
        // expr@9982
        index = this.expr(index);
        // isOfType@387
        if (isOfType(arr, haxe.$IMap)) {
          // check@14
          if (!haxe.$IMap.check(arr)) {
            if (arr != null) {
              throw "Cast error"
            }
          }
          // expr@9982
          v = fop(arr.get(index), this.expr(e2));
          // check@14
          if (!haxe.$IMap.check(arr)) {
            if (arr != null) {
              throw "Cast error"
            }
          }
        } else {
          // expr@9982
          v = fop(arr.array(index), this.expr(e2));
          arr.allowReinterpret(index, v);
        }
    }
    return v;
  }

  function increment(prefix: other, delta: Bool, _: Int): Dynamic {
    this.curExpr = e;
    e = e.e;
    switch (e.constructorIndex) {
      default:
        if (delta > 0) {
        }
        throw [missing expr]
        var id = e.0;
        // get@532
        var l = this.locals.get(id);
        var v = if (l == null) {
          this.resolve(id);
        } else {
          l.r;
        };
        if (prefix) {
          // __add__@391
          v = v + delta;
          if (l == null) {
            // setVar@9970
          } else {
            l.r = this.setVar(id, v);
          }
        } else {
          if (l == null) {
            // __add__@391
            // setVar@9970
          } else {
            // __add__@391
            l.r = v + delta;
          }
        }
        return v;
        e = e.0;
        var f = e.1;
        // expr@9982
        var obj = this.expr(e);
        v = this.get(obj, f);
        if (prefix) {
          // __add__@391
          v = v + delta;
        } else {
          // __add__@391
        }
        return v;
        e = e.0;
        var index = e.1;
        // expr@9982
        var arr = this.expr(e);
        // expr@9982
        index = this.expr(index);
        // isOfType@387
        if (isOfType(arr, haxe.$IMap)) {
          // check@14
          if (!haxe.$IMap.check(arr)) {
            if (arr != null) {
              throw "Cast error"
            }
          }
          v = arr.get(index);
          if (prefix) {
            v = v + delta;
            // check@14
            if (!haxe.$IMap.check(arr)) {
              if (arr != null) {
                throw "Cast error"
              }
            }
          } else {
            // check@14
            if (!haxe.$IMap.check(arr)) {
              if (arr != null) {
                throw "Cast error"
              }
            }
          }
          return v;
        }
        v = arr.array(index);
        if (prefix) {
          v = v + delta;
          arr.allowReinterpret(index, v);
        } else {
          arr.allowReinterpret(index, v + delta);
        }
        return v;
    }
  }

  function execute(_: other): Dynamic {
    this.depth = 0;
    this.locals = new haxe.ds.StringMap@137();
    this.declared = new hl.types.ArrayObj@45();
    // exprReturn@9976
    return this.exprReturn(expr);
  }

  function exprReturn(_: other): Dynamic {
    try {
      // expr@9982
      return this.expr(e);
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught(this.expr(e)).__exceptionMessage(), hscript._Interp.$Stop)) {
      e = caught(this.expr(e)).__exceptionMessage();
      switch (e.constructorIndex) {
        case 0:
          // thrown@23
          throw thrown("Invalid break")
          // thrown@23
          throw thrown("Invalid continue")
          var v = this.returnValue;
          this.returnValue = null;
          return v;
      }
    } else {
      throw this.expr(e)
    }
    return null;
  }

  function duplicate(_: haxe.ds.StringMap): haxe.ds.StringMap {
    var h2 = new haxe.ds.StringMap@137();
    // keys@536
    var k = h.keys();
    while (k.hasNext()) {
      k = k.next();
      // get@532
      // set@533
      h2.set(k, h.get(k));
    }
    return h2;
  }

  function restore(_: Int) {
    while (this.declared.length > old) {
      // pop@63
      var d = this.declared.pop();
      // set@533
      this.locals.set(d.n, d.old);
    }
  }

  function error(rethrow: other, _: other): Dynamic {
    rethrow = if (rethrow == null) {
      false;
    } else {
      rethrow;
    };
    e = new hscript.Error@6817(e, this.curExpr.pmin, this.curExpr.pmax, this.curExpr.origin, this.curExpr.line);
    if (rethrow) {
      throw e
    }
    e = new hscript.Error@6817();
    throw [missing expr]
  }

  function rethrow(_: Dynamic) {
    throw e
  }

  function resolve(_: <none>): Dynamic {
    // get@532
    var v = this.variables.get(id);
    if (v == null) {
      // exists@534
      if (!this.variables.exists(id)) {
        throw [missing expr]
      }
    }
    return v;
  }

  function expr(_: other): Dynamic {
    this.curExpr = e;
    e = e.e;
    switch (e.constructorIndex) {
      case 0:
        var c = e.0;
        switch (c.constructorIndex) {
          case 0:
            var v = c.0;
            return v;
            var f = c.0;
            return f;
            var s = c.0;
            return s;
        }
      case 1:
        var id = e.0;
        // get@532
        var l = this.locals.get(id);
        if (l != null) {
          return l.r;
        }
        return this.resolve(id);
        var n = e.0;
        e = e.2;
        // get@532
        // push@64
        if (e == null) {
        } else {
          // expr@9982
        }
        // set@533
        this.locals.set(n, {r: reg2.expr(e)});
        return null;
        e = e.0;
        // expr@9982
        return reg2.expr(e);
        var exprs = e.0;
        var old = this.declared.length;
        v = null;
        while (exprs.length > 0) {
          if (exprs.length <= 0) {
            e = null;
          }
          e = exprs.array[0];
          0++;
          // expr@9982
          v = reg2.expr(e);
        }
        // restore@9978
        reg2.restore(old);
        return v;
        e = e.0;
        f = e.1;
        // expr@9982
        return this.get(reg2.expr(e), f);
        var op = e.0;
        var e1 = e.1;
        var e2 = e.2;
        // get@532
        var fop = this.binops.get(op);
        if (fop == null) {
          throw this.binops.get(op)
        }
        return fop(e1, e2);
        op = e.0;
        var prefix = e.1;
        e = e.2;
        if (op != null) {
          if (op.length == 1) {
            // string_compare@2484
          }
        }
        if (string_compare(op.bytes, "!", op.length) != 0) {
          if (op != null) {
            if (op.length == 2) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(op.bytes, "++", op.length) != 0) {
          if (op != null) {
            if (op.length == 1) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(op.bytes, "-", op.length) != 0) {
          if (op != null) {
            if (op.length == 2) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(op.bytes, "--", op.length) != 0) {
          if (op != null) {
            if (op.length == 1) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(op.bytes, "~", op.length) != 0) {
          throw fop(e1, e2)
          // expr@9982
          if (reg2.expr(e) != true) {
          }
          return false;
          // increment@9974
          return reg2.increment(e, prefix, 1);
          // expr@9982
          return -reg2.expr(e);
          // increment@9974
          return reg2.increment(e, prefix, -1);
        }
        // expr@9982
        return reg2.expr(e) ^ -1;
        e = e.0;
        var params = e.1;
        var args = new hl.types.ArrayDyn@122();
        while (params.length > 0) {
          if (params.length <= 0) {
            var p = null;
          }
          p = params.array[0];
          0++;
          // expr@9982
          // push@559
        }
        if (e.e.constructorIndex == 5) {
          e = e.e.0;
          f = e.e.1;
          // expr@9982
          var obj = reg2.expr(e);
          if (obj == null) {
            throw true
          }
          // fcall@9997
          return reg2.fcall(obj, f, args);
        }
        // expr@9982
        // call@9998
        return reg2.call(null, reg2.expr(e), args);
        var econd = e.0;
        e1 = e.1;
        e2 = e.2;
        // expr@9982
        if (reg2.expr(econd) == true) {
          // expr@9982
          return reg2.expr(e1);
        }
        if (e2 == null) {
          return null;
        }
        // expr@9982
        return reg2.expr(e2);
        econd = e.0;
        e = e.1;
        // whileLoop@9985
        reg2.whileLoop(econd, e);
        return null;
        v = e.0;
        var it = e.1;
        e = e.2;
        // forLoop@9988
        reg2.forLoop(v, it, e);
        return null;
        // thrown@23
        throw thrown([unknown enum variant])
        // thrown@23
        throw thrown([unknown enum variant])
        params = e.0;
        var fexpr = e.1;
        var name = e.2;
        // duplicate@9977
        var capturedLocals = reg2.duplicate(this.locals);
        var me = reg2;
        var hasOpt = false;
        var minParams = 0;
        while (params.length > 0) {
          if (params.length <= 0) {
            p = null;
          }
          p = params.array[0];
          0++;
          if (p.opt) {
            hasOpt = true;
          }
          minParams = minParams + 1;
        }
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = params;
        // closure capture
        <construct0>().2 = fexpr;
        // closure capture
        <construct0>().3 = name;
        // closure capture
        <construct0>().4 = capturedLocals;
        // closure capture
        <construct0>().5 = me;
        // closure capture
        <construct0>().6 = minParams;
        // closure : <none>@27690
        f = (args: other, _: hl.types.ArrayDyn) -> {
          if (reg1 == null) {
          } else {
            // get_length@552
          }
          if (reg1.get_length() != args.1.length) {
            // get_length@552
            if (args.6 > reg1.get_length()) {
              // get_length@552
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              var str = "Invalid number of parameters. Got " + reg1.get_length() + ", required " + args.6;
              if (args.3 != null) {
                // __add__@21
                // __add__@21
                // __add__@21
                str = str + " for function '" + args.3 + "'";
              }
              throw [missing expr]
            }
            // alloc_array@333
            // <none>@334
            // alloc@626
            var args2 = alloc(<none>(alloc_array([missing expr], 0)), true);
            // get_length@552
            var extraParams = reg1.get_length() - args.6;
            var pos = 0;
            while (args.1.length > 0) {
              if (args.1.length <= 0) {
                var p = null;
              }
              p = args.1.array[0];
              0++;
              if (p.opt) {
                if (extraParams > 0) {
                  reg23++;
                  // push@559
                  extraParams--;
                }
                // push@559
              }
              reg23++;
              // push@559
            }
            args = args2;
          }
          var old = args.5.locals;
          var depth = args.5.depth;
          args.5.depth++;
          args.5.depth = args.5.depth;
          // duplicate@9977
          args.5.locals = args.5.duplicate(args.4);
          while (args.1.length > 0) {
            var i = 0;
            i++;
            if (args.1.length <= i) {
            }
            // set@533
            args.5.locals.set(args.1.array[i].name, {r: args.array(i)});
          }
          var r = null;
          var oldDecl = args.0.declared.length;
          if (args.0.inTry) {
            try {
              // exprReturn@9976
              r = args.5.exprReturn(args.2);
            }
            // caught@2493
            var e = caught(r).__exceptionMessage();
            // restore@9978
            args.0.restore(oldDecl);
            args.5.locals = old;
            args.5.depth = depth;
            // thrown@23
            throw thrown(e)
          } else {
            // exprReturn@9976
            r = args.5.exprReturn(args.2);
          }
          // restore@9978
          args.0.restore(oldDecl);
          args.5.locals = old;
          args.5.depth = depth;
          return r;
        };
        // _makeVarArgs@16412
        f = _makeVarArgs(f);
        if (name != null) {
          if (this.depth == 0) {
            // set@533
            this.variables.set(name, f);
          } else {
            // get@532
            // push@64
            var ref = {r: f};
            // set@533
            this.locals.set(name, ref);
            // set@533
            capturedLocals.set(name, ref);
          }
        }
        return f;
        e = e.0;
        if (e == null) {
        } else {
          // expr@9982
        }
        this.returnValue = me.expr(e);
        // thrown@23
        throw thrown([unknown enum variant])
        e = e.0;
        var index = e.1;
        // expr@9982
        var arr = me.expr(e);
        // expr@9982
        index = me.expr(index);
        // isOfType@387
        if (isOfType(arr, haxe.$IMap)) {
          // check@14
          if (!haxe.$IMap.check(arr)) {
            if (arr != null) {
              throw "Cast error"
            }
          }
          return arr.get(index);
        }
        return arr.array(index);
        arr = e.0;
        if (arr.length > 0) {
          if (arr.length <= 0) {
          }
          if (arr.array[0].e.constructorIndex == 6) {
          }
          if (arr.array[0].e.0 == "=>") {
          }
        }
        if (false) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          var keys = alloc(<none>(alloc_array([missing expr], 0)), true);
          // alloc_array@333
          // <none>@334
          // alloc@626
          var values = alloc(<none>(alloc_array([missing expr], 0)), true);
          while (arr.length > 0) {
            if (arr.length <= 0) {
              e = null;
            }
            e = arr.array[0];
            0++;
            if (e.e.constructorIndex == 6) {
              if (e.e.0 == "=>") {
                var eKey = e.e.1;
                var eValue = e.e.2;
                // expr@9982
                // push@559
                // expr@9982
                // push@559
              }
              this.curExpr = e;
              throw me.expr(eValue)
            }
            this.curExpr = e;
            throw me.expr(eValue)
          }
          // makeMap@9994
          return me.makeMap(keys, values);
        }
        var a = new hl.types.ArrayDyn@122();
        while (arr.length > 0) {
          if (arr.length <= 0) {
            e = null;
          }
          e = arr.array[0];
          0++;
          // expr@9982
          // push@559
        }
        return a;
        var cl = e.0;
        params = e.1;
        a = new hl.types.ArrayDyn@122();
        while (params.length > 0) {
          if (params.length <= 0) {
            e = null;
          }
          e = params.array[0];
          0++;
          // expr@9982
          // push@559
        }
        // cnew@9999
        return me.cnew(cl, a);
        e = e.0;
        // expr@9982
        // thrown@23
        throw thrown(me.expr(e))
        e = e.0;
        n = e.1;
        var ecatch = e.3;
        old = this.declared.length;
        var oldTry = this.inTry;
        try {
          this.inTry = true;
          // expr@9982
          v = me.expr(e);
          // restore@9978
          me.restore(old);
          this.inTry = oldTry;
          return v;
        }
        // caught@2493
        var err = caught(v).__exceptionMessage();
        // isOfType@387
        if (isOfType(err, hscript._Interp.$Stop)) {
          err = err;
          this.inTry = oldTry;
          // thrown@23
          throw thrown(err)
        }
        // restore@9978
        me.restore(old);
        this.inTry = oldTry;
        // get@532
        // push@64
        // set@533
        this.locals.set(n, {r: err});
        // expr@9982
        v = me.expr(ecatch);
        // restore@9978
        me.restore(old);
        return v;
        var fl = e.0;
        var o = new dynobj@10325();
        while (fl.length > 0) {
          if (fl.length <= 0) {
            f = null;
          }
          f = fl.array[0];
          0++;
          // expr@9982
        }
        return o;
        econd = e.0;
        e1 = e.1;
        e2 = e.2;
        // expr@9982
        if (me.expr(econd) == true) {
          // expr@9982
          return me.expr(e1);
        }
        // expr@9982
        return me.expr(e2);
        e = e.0;
        var cases = e.1;
        var def = e.2;
        // expr@9982
        var val = me.expr(e);
        var match = false;
        while (cases.length > 0) {
          if (cases.length <= 0) {
            c = null;
          }
          c = cases.array[0];
          0++;
          while (c.values.length > 0) {
            if (c.values.length <= 0) {
              v = null;
            }
            v = c.values.array[0];
            0++;
            // expr@9982
            if (me.expr(v) == val) {
              match = true;
              break;
            }
          }
          if (match) {
            // expr@9982
            val = me.expr(c.expr);
            break;
          }
        }
        if (!match) {
          if (def == null) {
          } else {
            // expr@9982
          }
          val = me.expr(def);
        }
        return val;
        econd = e.0;
        e = e.1;
        // doWhileLoop@9984
        me.doWhileLoop(econd, e);
        return null;
        var meta = e.0;
        args = e.1;
        e = e.2;
        return this.exprMeta(meta, args, e);
        e = e.0;
        // expr@9982
        return me.expr(e);
        it = e.0;
        e = e.1;
        if (reg27.e.constructorIndex == 6) {
          if (reg27.e.0 == "in") {
            if (reg27.e.1.e.constructorIndex == 6) {
              if (reg27.e.1.e.0 == "=>") {
                if (reg27.e.1.e.1.e.constructorIndex == 1) {
                  if (reg27.e.1.e.2.e.constructorIndex == 1) {
                  }
                }
              }
            }
          }
        }
        if (reg27.e.1.e.1.e.0 == null) {
          me.curExpr = reg27.e.2;
          throw me.expr(e)
        }
        // forKeyValueLoop@9989
        forKeyValueLoop(me, reg27.e.1.e.1.e.0, reg27.e.1.e.2.e.0, reg27.e.2, e);
        return null;
        e = e.0;
        // expr@9982
        return me.expr(e);
    }
    return null;
  }

  function exprMeta(args: <none>, e: hl.types.ArrayObj, _: other): Dynamic {
    // expr@9982
    return this.expr(e);
  }

  function doWhileLoop(e: other, _: other) {
    var old = this.declared.length;
    while (reg3.expr(econd) == true) {
      try {
        // expr@9982
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught(this.expr(e)).__exceptionMessage(), hscript._Interp.$Stop)) {
        switch (caught(this.expr(e)).__exceptionMessage().constructorIndex) {
          case 0:
          case 1:
          case 2:
            // thrown@23
            throw thrown(caught(this.expr(e)).__exceptionMessage())
        }
      }
      throw this.expr(e)
      if (!false) {
        break;
      }
      // expr@9982
    }
    // restore@9978
    reg3.restore(old);
  }

  function whileLoop(e: other, _: other) {
    var old = this.declared.length;
    while (reg3.expr(econd) == true) {
      // expr@9982
      try {
        // expr@9982
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught(this.expr(e)).__exceptionMessage(), hscript._Interp.$Stop)) {
        switch (caught(this.expr(e)).__exceptionMessage().constructorIndex) {
          case 0:
          case 1:
          case 2:
            // thrown@23
            throw thrown(caught(this.expr(e)).__exceptionMessage())
        }
      }
      throw this.expr(e)
      if (!false) {
        break;
      }
    }
    // restore@9978
    reg3.restore(old);
  }

  function makeIterator(_: Dynamic): other {
    try {
      v = v["iterator"]();
    }
    if (v["hasNext"] != null) {
    }
    if (v["next"] == null) {
      throw v["next"]
    }
    return v;
  }

  function makeKeyValueIterator(_: Dynamic): other {
    try {
      v = v["keyValueIterator"]();
    }
    if (v["hasNext"] != null) {
    }
    if (v["next"] == null) {
      throw v["next"]
    }
    return v;
  }

  function forLoop(it: <none>, e: other, _: other) {
    var old = this.declared.length;
    // get@532
    // push@64
    // expr@9982
    // makeIterator@9986
    it = reg4.makeIterator(reg4.expr(it));
    while (it.hasNext()) {
      // set@533
      this.locals.set(n, {r: it.next()});
      try {
        // expr@9982
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught(this.expr(e)).__exceptionMessage(), hscript._Interp.$Stop)) {
        switch (caught(this.expr(e)).__exceptionMessage().constructorIndex) {
          case 0:
          case 1:
          case 2:
            // thrown@23
            throw thrown(caught(this.expr(e)).__exceptionMessage())
        }
      }
      throw this.expr(e)
      if (!false) {
        break;
      }
    }
    // restore@9978
    reg4.restore(old);
  }

  function forKeyValueLoop(vv: <none>, it: <none>, e: other, _: other) {
    var old = this.declared.length;
    // get@532
    // push@64
    // get@532
    // push@64
    // expr@9982
    // makeKeyValueIterator@9987
    it = reg5.makeKeyValueIterator(reg5.expr(it));
    while (it.hasNext()) {
      var v = it.next();
      // set@533
      this.locals.set(vk, {r: v.key});
      // set@533
      this.locals.set(vv, {r: v.value});
      try {
        // expr@9982
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught(this.expr(e)).__exceptionMessage(), hscript._Interp.$Stop)) {
        switch (caught(this.expr(e)).__exceptionMessage().constructorIndex) {
          case 0:
          case 1:
          case 2:
            // thrown@23
            throw thrown(caught(this.expr(e)).__exceptionMessage())
        }
      }
      throw this.expr(e)
      if (!false) {
        break;
      }
    }
    // restore@9978
    reg5.restore(old);
  }

  function loopRun(_: Function): Bool {
    var cont = true;
    try {
      f();
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), hscript._Interp.$Stop)) {
      var err = caught([missing expr]).__exceptionMessage();
      switch (err.constructorIndex) {
        case 0:
          cont = false;
        case 1:
        case 2:
          // thrown@23
          throw thrown(err)
      }
    } else {
      throw [missing expr]
    }
    return cont;
  }

  function isMap(_: Dynamic): Bool {
    // isOfType@387
    return isOfType(o, haxe.$IMap);
  }

  function getMapValue(key: Dynamic, _: Dynamic): Dynamic {
    // check@14
    if (!haxe.$IMap.check(map)) {
      if (map != null) {
        throw "Cast error"
      }
    }
    return map.get(key);
  }

  function setMapValue(key: Dynamic, value: Dynamic, _: Dynamic) {
    // check@14
    if (!haxe.$IMap.check(map)) {
      if (map != null) {
        throw "Cast error"
      }
    }
  }

  function makeMap(values: hl.types.ArrayDyn, _: hl.types.ArrayDyn): Dynamic {
    var isAllString = true;
    var isAllInt = true;
    var isAllObject = true;
    var isAllEnum = true;
    while (keys.get_length() > 0) {
      // get_length@552
      var key = keys.array(0);
      0++;
      if (isAllString) {
        // isOfType@387
        if (isOfType(key, $String)) {
        }
      }
      isAllString = false;
      if (isAllInt) {
        // isOfType@387
        if (isOfType(key, hl.BaseType)) {
        }
      }
      isAllInt = false;
      if (isAllObject) {
        // isObject@16408
        if (isObject(key)) {
        }
      }
      isAllObject = false;
      if (isAllEnum) {
        // isEnumValue@16409
        if (isEnumValue(key)) {
        }
      }
      isAllEnum = false;
    }
    if (isAllInt) {
      var m = new haxe.ds.IntMap@344();
      while (keys.get_length() > 0) {
        // get_length@552
        key = keys.array(0);
        var i = 0;
        i++;
        // set@2579
        m.set(key, values.array(i));
      }
      return m;
    }
    if (isAllString) {
      m = new haxe.ds.StringMap@137();
      while (reg11.get_length() > 0) {
        // get_length@552
        key = reg11.array(0);
        i = 0;
        i++;
        // set@533
        m.set(key, values.array(i));
      }
      return m;
    }
    if (isAllEnum) {
      m = new haxe.ds.EnumValueMap@2251();
      while (reg11.get_length() > 0) {
        // get_length@552
        key = reg11.array(0);
        i = 0;
        i++;
        // set@13569
        m.set(key, values.array(i));
      }
      return m;
    }
    if (isAllObject) {
      m = new haxe.ds.ObjectMap@347();
      while (reg11.get_length() > 0) {
        // get_length@552
        key = reg11.array(0);
        i = 0;
        i++;
        // set@2567
        m.set(key, values.array(i));
      }
      return m;
    }
    throw key
  }

  function get(f: Dynamic, _: <none>): Dynamic {
    if (o == null) {
      throw [missing expr]
    }
    // getProperty@16404
    return getProperty(o, f);
  }

  function set(f: Dynamic, v: <none>, _: Dynamic): Dynamic {
    if (o == null) {
      throw [missing expr]
    }
    // setProperty@16405
    setProperty(o, f, v);
    return v;
  }

  function fcall(f: Dynamic, args: <none>, _: hl.types.ArrayDyn): Dynamic {
    // call@9998
    return this.call(o, this.get(o, f), args);
  }

  function call(f: Dynamic, args: Dynamic, _: hl.types.ArrayDyn): Dynamic {
    // callMethod@16370
    return callMethod(o, f, args);
  }

  function cnew(args: <none>, _: hl.types.ArrayDyn): Dynamic {
    // resolveClass@16335
    var c = resolveClass(cl);
    if (c == null) {
      c = this.resolve(cl);
    }
    // createInstance@16368
    return createInstance(c, args);
  }
}

class hscript.$Interp extends hl.Class {

  dynamic function __constructor__() {
    this.locals = new haxe.ds.StringMap@137();
    this.declared = new hl.types.ArrayObj@45();
    // resetVariables@9967
    this.resetVariables();
    // initOps@9969
    this.initOps();
  }
}

static function <none>(el: hscript.Interp, _: hl.types.ArrayDyn) {
  // posInfos@9968
  var inf = el.posInfos();
  // shift@562
  var v = reg1.shift();
  // get_length@552
  if (reg1.get_length() > 0) {
    inf.customParams = reg1;
  }
  // string@388
  trace(string(v));
}

static function <none>(_: Function, _: hl.types.ArrayDyn): Dynamic {
  reg0(reg1);
  return null;
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Dynamic {
  // expr@9982
  // expr@9982
  // __add__@391
  return e1.expr(e2) + e1.expr(reg2);
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Float {
  // expr@9982
  // expr@9982
  return e1.expr(e2) - e1.expr(reg2);
}

static function <none>(_: Function, _: other, _: other): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Float {
  // expr@9982
  // expr@9982
  return e1.expr(e2) * e1.expr(reg2);
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Float {
  // expr@9982
  // expr@9982
  return e1.expr(e2) / e1.expr(reg2);
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Float {
  // expr@9982
  // expr@9982
  return e1.expr(e2) % e1.expr(reg2);
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Int {
  // expr@9982
  // expr@9982
  return e1.expr(e2) && e1.expr(reg2);
}

static function <none>(_: Function, _: other, _: other): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Int {
  // expr@9982
  // expr@9982
  return e1.expr(e2) || e1.expr(reg2);
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Int {
  // expr@9982
  // expr@9982
  return e1.expr(e2) ^ e1.expr(reg2);
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Int {
  // expr@9982
  // expr@9982
  return e1.expr(e2) << e1.expr(reg2);
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Int {
  // expr@9982
  // expr@9982
  return e1.expr(e2) >> e1.expr(reg2);
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Int {
  // expr@9982
  // expr@9982
  return e1.expr(e2) >> e1.expr(reg2);
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Bool {
  // expr@9982
  // expr@9982
  if (e1.expr(e2) == e1.expr(reg2)) {
  }
  return false;
}

static function <none>(_: Function, _: other, _: other): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Bool {
  // expr@9982
  // expr@9982
  if (e1.expr(e2) != e1.expr(reg2)) {
  }
  return false;
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Bool {
  // expr@9982
  // expr@9982
  if (e1.expr(reg2) <= e1.expr(e2)) {
  }
  return false;
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Bool {
  // expr@9982
  // expr@9982
  if (e1.expr(e2) <= e1.expr(reg2)) {
  }
  return false;
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Bool {
  // expr@9982
  // expr@9982
  if (e1.expr(e2) > e1.expr(reg2)) {
  }
  return false;
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Bool {
  // expr@9982
  // expr@9982
  if (e1.expr(reg2) > e1.expr(e2)) {
  }
  return false;
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Bool {
  // expr@9982
  if (e1.expr(e2) != true) {
    // expr@9982
  }
  if (e1.expr(reg2) != true) {
  }
  return true;
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Bool {
  // expr@9982
  if (e1.expr(e2) == true) {
    // expr@9982
  }
  if (e1.expr(reg2) == true) {
  }
  return false;
}

static function <none>(e1: hscript.Interp, e2: other, _: other): IntIterator {
  return new IntIterator@10514([missing expr], [missing expr]);
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Bool {
  // expr@9982
  // expr@9982
  // isOfType@387
  return isOfType(e1.expr(e2), e1.expr(reg2));
}

static function <none>(e1: hscript.Interp, e2: other, _: other): Dynamic {
  // expr@9982
  var v1 = e1.expr(e2);
  if (v1 != null) {
    return v1;
  }
  // expr@9982
  return e1.expr(reg2);
}

static function <none>(v1: Dynamic, v2: Dynamic): Dynamic {
  // __add__@391
  return v1 + v2;
}

static function <none>(v1: Float, v2: Float): Float {
  return v1 - v2;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(v1: Float, v2: Float): Float {
  return v1 * v2;
}

static function <none>(v1: Float, v2: Float): Float {
  return v1 / v2;
}

static function <none>(v1: Float, v2: Float): Float {
  return v1 % v2;
}

static function <none>(v1: Int, v2: Int): Int {
  return v1 && v2;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(v1: Int, v2: Int): Int {
  return v1 || v2;
}

static function <none>(v1: Int, v2: Int): Int {
  return v1 ^ v2;
}

static function <none>(v1: Int, v2: Int): Int {
  return v1 << v2;
}

static function <none>(v1: Int, v2: Int): Int {
  return v1 >> v2;
}

static function <none>(v1: Int, v2: Int): Int {
  return v1 >> v2;
}

static function <none>(e1: other, e2: other, _: other): Dynamic {
  // evalAssignOp@9973
  return evalAssignOp(e1.2, e1.0, e1.1, e2, reg2);
}

static function <none>(args: other, _: hl.types.ArrayDyn): Dynamic {
  if (reg1 == null) {
  } else {
    // get_length@552
  }
  if (reg1.get_length() != args.1.length) {
    // get_length@552
    if (args.6 > reg1.get_length()) {
      // get_length@552
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      var str = "Invalid number of parameters. Got " + reg1.get_length() + ", required " + args.6;
      if (args.3 != null) {
        // __add__@21
        // __add__@21
        // __add__@21
        str = str + " for function '" + args.3 + "'";
      }
      throw [missing expr]
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    var args2 = alloc(<none>(alloc_array([missing expr], 0)), true);
    // get_length@552
    var extraParams = reg1.get_length() - args.6;
    var pos = 0;
    while (args.1.length > 0) {
      if (args.1.length <= 0) {
        var p = null;
      }
      p = args.1.array[0];
      0++;
      if (p.opt) {
        if (extraParams > 0) {
          reg23++;
          // push@559
          extraParams--;
        }
        // push@559
      }
      reg23++;
      // push@559
    }
    args = args2;
  }
  var old = args.5.locals;
  var depth = args.5.depth;
  args.5.depth++;
  args.5.depth = args.5.depth;
  // duplicate@9977
  args.5.locals = args.5.duplicate(args.4);
  while (args.1.length > 0) {
    var i = 0;
    i++;
    if (args.1.length <= i) {
    }
    // set@533
    args.5.locals.set(args.1.array[i].name, {r: args.array(i)});
  }
  var r = null;
  var oldDecl = args.0.declared.length;
  if (args.0.inTry) {
    try {
      // exprReturn@9976
      r = args.5.exprReturn(args.2);
    }
    // caught@2493
    var e = caught(r).__exceptionMessage();
    // restore@9978
    args.0.restore(oldDecl);
    args.5.locals = old;
    args.5.depth = depth;
    // thrown@23
    throw thrown(e)
  } else {
    // exprReturn@9976
    r = args.5.exprReturn(args.2);
  }
  // restore@9978
  args.0.restore(oldDecl);
  args.5.locals = old;
  args.5.depth = depth;
  return r;
}

