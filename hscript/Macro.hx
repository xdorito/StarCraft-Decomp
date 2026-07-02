// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hscript.$Macro extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.p = pos;
    this.binops = new haxe.ds.StringMap@137();
    this.unops = new haxe.ds.StringMap@137();
    // getEnumConstructs@16347
    while (getEnumConstructs(haxe.macro.$Binop).length > 0) {
      if (getEnumConstructs(haxe.macro.$Binop).length <= 0) {
        var c = null;
      }
      c = getEnumConstructs(haxe.macro.$Binop).array[0];
      0++;
      if (c == "OpAssignOp") {
        continue;
      }
      // createEnum@16345
      var op = createEnum(haxe.macro.$Binop, reg12, null);
      var assign = false;
      switch (op.constructorIndex) {
        case 0:
          assign = true;
          var str = "+";
        case 1:
          assign = true;
          str = "*";
        case 2:
          assign = true;
          str = "/";
        case 3:
          assign = true;
          str = "-";
        case 4:
          str = "=";
        case 5:
          str = "==";
        case 6:
          str = "!=";
        case 7:
          str = ">";
        case 8:
          str = ">=";
        case 9:
          str = "<";
        case 10:
          str = "<=";
        case 11:
          assign = true;
          str = "&";
        case 12:
          assign = true;
          str = "|";
        case 13:
          assign = true;
          str = "^";
        case 14:
          str = "&&";
        case 15:
          str = "||";
        case 16:
          assign = true;
          str = "<<";
        case 17:
          assign = true;
          str = ">>";
        case 18:
          assign = true;
          str = ">>>";
        case 19:
          assign = true;
          str = "%";
        case 20:
          str = "";
        case 21:
          str = "...";
        case 22:
          str = "=>";
        case 23:
          str = "in";
        case 24:
          str = "??";
      }
      // set@533
      this.binops.set(str, op);
      if (assign) {
        // __add__@21
        // set@533
        this.binops.set(str + "=", OpAssignOp(op));
      }
    }
    // getEnumConstructs@16347
    while (getEnumConstructs(haxe.macro.$Unop).length > 0) {
      if (getEnumConstructs(haxe.macro.$Unop).length <= 0) {
        c = null;
      }
      c = getEnumConstructs(haxe.macro.$Unop).array[0];
      0++;
      // createEnum@16345
      op = createEnum(haxe.macro.$Unop, reg12, null);
      switch (op.constructorIndex) {
        case 0:
          str = "++";
        case 1:
          str = "--";
        case 2:
          str = "!";
        case 3:
          str = "-";
        case 4:
          str = "~";
        case 5:
          continue;
      }
      // set@533
      this.unops.set(str, op);
    }
  }
}

class hscript.Macro {
  var p: other;
  var binops: haxe.ds.StringMap;
  var unops: haxe.ds.StringMap;

  static function __constructor__(pos: hscript.Macro, _: other) {
    this.p = pos;
    this.binops = new haxe.ds.StringMap@137();
    this.unops = new haxe.ds.StringMap@137();
    // getEnumConstructs@16347
    while (getEnumConstructs(haxe.macro.$Binop).length > 0) {
      if (getEnumConstructs(haxe.macro.$Binop).length <= 0) {
        var c = null;
      }
      c = getEnumConstructs(haxe.macro.$Binop).array[0];
      0++;
      if (c == "OpAssignOp") {
        continue;
      }
      // createEnum@16345
      var op = createEnum(haxe.macro.$Binop, reg12, null);
      var assign = false;
      switch (op.constructorIndex) {
        case 0:
          assign = true;
          var str = "+";
        case 1:
          assign = true;
          str = "*";
        case 2:
          assign = true;
          str = "/";
        case 3:
          assign = true;
          str = "-";
        case 4:
          str = "=";
        case 5:
          str = "==";
        case 6:
          str = "!=";
        case 7:
          str = ">";
        case 8:
          str = ">=";
        case 9:
          str = "<";
        case 10:
          str = "<=";
        case 11:
          assign = true;
          str = "&";
        case 12:
          assign = true;
          str = "|";
        case 13:
          assign = true;
          str = "^";
        case 14:
          str = "&&";
        case 15:
          str = "||";
        case 16:
          assign = true;
          str = "<<";
        case 17:
          assign = true;
          str = ">>";
        case 18:
          assign = true;
          str = ">>>";
        case 19:
          assign = true;
          str = "%";
        case 20:
          str = "";
        case 21:
          str = "...";
        case 22:
          str = "=>";
        case 23:
          str = "in";
        case 24:
          str = "??";
      }
      // set@533
      this.binops.set(str, op);
      if (assign) {
        // __add__@21
        // set@533
        this.binops.set(str + "=", OpAssignOp(op));
      }
    }
    // getEnumConstructs@16347
    while (getEnumConstructs(haxe.macro.$Unop).length > 0) {
      if (getEnumConstructs(haxe.macro.$Unop).length <= 0) {
        c = null;
      }
      c = getEnumConstructs(haxe.macro.$Unop).array[0];
      0++;
      // createEnum@16345
      op = createEnum(haxe.macro.$Unop, reg12, null);
      switch (op.constructorIndex) {
        case 0:
          str = "++";
        case 1:
          str = "--";
        case 2:
          str = "!";
        case 3:
          str = "-";
        case 4:
          str = "~";
        case 5:
          continue;
      }
      // set@533
      this.unops.set(str, op);
    }
  }

  function map(f: hl.types.ArrayDyn, _: Function): hl.types.ArrayDyn {
    var b = new hl.types.ArrayDyn@122();
    while (a.get_length() > 0) {
      // get_length@552
      var x = a.array(0);
      0++;
      // push@559
    }
    return b;
  }

  function convertType(_: other): other {
    switch (t.constructorIndex) {
      case 0:
        var pack = t.0;
        var args = t.1;
        // alloc_array@333
        // <none>@334
        var params = <none>(alloc_array([missing expr], 0));
        if (args != null) {
          while (args.length > 0) {
            if (args.length <= 0) {
              t = null;
            }
            t = args.array[0];
            0++;
            if (t.constructorIndex == 6) {
              var e = t.0;
              // convert@35983
            }
            // convertType@35982
            // push@64
          }
        }
        // copy@78
        pack = pack.copy();
        new dynobj@10325()["pack"] = pack;
        // pop@63
        new dynobj@10325()["name"] = pack.pop();
        new dynobj@10325()["params"] = params;
        new dynobj@10325()["sub"] = null;
        return TPath(new dynobj@10325());
        args = t.0;
        var ret = t.1;
        // closure : convertType@35982
        if (this.convertType == null) {
        } else {
          // closure : <none>@35985
        }
        // map@35981
        // convertType@35982
        return TFunction(this.map(args, this.convertType.<none>), this.convertType(ret));
        var fields = t.0;
        // alloc_array@333
        // <none>@334
        var tf = <none>(alloc_array([missing expr], 0));
        while (fields.length > 0) {
          if (fields.length <= 0) {
            var f = null;
          }
          f = fields.array[0];
          0++;
          if (f.meta == null) {
            // alloc_array@333
            // <none>@334
            var meta = <none>(alloc_array([missing expr], 0));
          }
          // alloc_array@333
          // <none>@334
          while (f.meta.length > 0) {
            if (f.meta.length <= 0) {
              var m = null;
            }
            m = f.meta.array[0];
            0++;
            if (m.params == null) {
              // alloc_array@333
              // <none>@334
            }
            // alloc_array@333
            // <none>@334
            while (m.params.length > 0) {
              if (m.params.length <= 0) {
                e = null;
              }
              e = m.params.array[0];
              0++;
              // convert@35983
              // push@64
            }
            // push@64
          }
          meta = <none>(alloc_array([missing expr], 0));
          // alloc_array@333
          // <none>@334
          // convertType@35982
          // push@64
        }
        return TAnonymous(tf);
        t = t.0;
        // convertType@35982
        return TParent(this.convertType(t));
        t = t.0;
        // convertType@35982
        return TOptional(this.convertType(t));
        var name = t.0;
        // convertType@35982
        var ct = this.convertType(t.1);
        return TNamed(name, ct);
        // thrown@23
        throw thrown("assert")
    }
    return null;
  }

  function convert(_: other): other {
    switch (e.e.constructorIndex) {
      case 0:
        var c = e.e.0;
        switch (c.constructorIndex) {
          case 0:
            var v = c.0;
            // string@388
          case 1:
            var f = c.0;
            // string@388
          case 2:
            var s = c.0;
        }
      case 1:
        v = e.e.0;
      case 2:
        var n = e.e.0;
        var t = e.e.1;
        e = e.e.2;
        // alloc_array@333
        new dynobj@10325()["name"] = n;
        if (e == null) {
        } else {
          // convert@35983
        }
        new dynobj@10325()["expr"] = this.convert(e);
        if (t == null) {
        } else {
          // convertType@35982
        }
        new dynobj@10325()["type"] = this.convertType(t);
        alloc_array([missing expr], 1)[0] = new dynobj@10325();
        // <none>@334
      case 3:
        e = e.e.0;
        // convert@35983
      case 4:
        var el = e.e.0;
        // closure : convert@35983
        if (this.convert == null) {
        } else {
          // closure : <none>@35986
        }
        // map@35981
      case 5:
        e = e.e.0;
        f = e.e.1;
        // convert@35983
      case 6:
        var op = e.e.0;
        var e1 = e.e.1;
        var e2 = e.e.2;
        // get@532
        var b = this.binops.get(op);
        if (b == null) {
          // thrown@23
          throw thrown(EInvalidOp(op))
        }
        // convert@35983
        // convert@35983
      case 7:
        op = e.e.0;
        var prefix = e.e.1;
        e = e.e.2;
        // get@532
        var u = this.unops.get(op);
        if (u == null) {
          // thrown@23
          throw thrown(EInvalidOp(op))
        }
        // convert@35983
      case 8:
        e = e.e.0;
        var params = e.e.1;
        // convert@35983
        // closure : convert@35983
        if (this.convert == null) {
        } else {
          // closure : <none>@35986
        }
        // map@35981
      case 9:
        c = e.e.0;
        e1 = e.e.1;
        e2 = e.e.2;
        // convert@35983
        // convert@35983
        if (e2 == null) {
        } else {
          // convert@35983
        }
      case 10:
        c = e.e.0;
        e = e.e.1;
        // convert@35983
        // convert@35983
      case 11:
        v = e.e.0;
        var it = e.e.1;
        var efor = e.e.2;
        var p = {file: e.origin, max: e.pmax, min: e.pmin};
        // convert@35983
        // convert@35983
      case 12:
      case 13:
      case 14:
        var args = e.e.0;
        e = e.e.1;
        var name = e.e.2;
        var ret = e.e.3;
        // alloc_array@333
        // <none>@334
        var targs = <none>(alloc_array([missing expr], 0));
        while (args.length > 0) {
          if (args.length <= 0) {
            var a = null;
          }
          a = args.array[0];
          0++;
          new dynobj@10325()["name"] = a.name;
          if (a.t == null) {
          }
          // convertType@35982
          new dynobj@10325()["type"] = this.convertType(a.t);
          new dynobj@10325()["opt"] = false;
          new dynobj@10325()["value"] = null;
          // push@64
        }
        // convert@35983
        if (ret == null) {
        } else {
          // convertType@35982
        }
        if (name != null) {
        }
        // alloc_array@333
        // <none>@334
      case 15:
        e = e.e.0;
        if (e == null) {
        } else {
          // convert@35983
        }
      case 16:
        e = e.e.0;
        var index = e.e.1;
        // convert@35983
        // convert@35983
      case 17:
        el = e.e.0;
        // closure : convert@35983
        if (this.convert == null) {
        } else {
          // closure : <none>@35986
        }
        // map@35981
      case 18:
        var cl = e.e.0;
        params = e.e.1;
        // split@7
        var pack = cl.split(".");
        new dynobj@10325()["pack"] = pack;
        // pop@63
        new dynobj@10325()["name"] = pack.pop();
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["params"] = <none>(alloc_array([missing expr], 0));
        new dynobj@10325()["sub"] = null;
        // closure : convert@35983
        if (this.convert == null) {
        } else {
          // closure : <none>@35986
        }
        // map@35981
      case 19:
        e = e.e.0;
        // convert@35983
      case 20:
        e = e.e.0;
        v = e.e.1;
        t = e.e.2;
        var ec = e.e.3;
        // convert@35983
        // alloc_array@333
        // convertType@35982
        // convert@35983
        alloc_array([missing expr], 1)[0] = {expr: this.convert(ec), name: v, type: this.convertType(t)};
        // <none>@334
      case 21:
        var fields = e.e.0;
        // alloc_array@333
        // <none>@334
        var tf = <none>(alloc_array([missing expr], 0));
        while (fields.length > 0) {
          if (fields.length <= 0) {
            f = null;
          }
          f = fields.array[0];
          0++;
          new dynobj@10325()["field"] = f.name;
          // convert@35983
          new dynobj@10325()["expr"] = this.convert(f.e);
          // push@64
        }
      case 22:
        var cond = e.e.0;
        e1 = e.e.1;
        e2 = e.e.2;
        // convert@35983
        // convert@35983
        // convert@35983
      case 23:
        e = e.e.0;
        var cases = e.e.1;
        var edef = e.e.2;
        // convert@35983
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
            // convert@35983
            // push@64
          }
          new dynobj@10325()["values"] = <none>(alloc_array([missing expr], 0));
          // convert@35983
          new dynobj@10325()["expr"] = this.convert(c.expr);
          // push@64
        }
        if (edef == null) {
        } else {
          // convert@35983
        }
      case 24:
        c = e.e.0;
        e = e.e.1;
        // convert@35983
        // convert@35983
      case 25:
        var m = e.e.0;
        params = e.e.1;
        var esub = e.e.2;
        var mpos = {file: e.origin, max: e.pmax, min: e.pmin};
        if (params == null) {
          // alloc_array@333
          // <none>@334
        } else {
          // alloc_array@333
          // <none>@334
          while (params.length > 0) {
            if (params.length <= 0) {
              p = null;
            }
            p = params.array[0];
            0++;
            // convert@35983
            // push@64
          }
        }
        // convert@35983
      case 26:
        e = e.e.0;
        t = e.e.1;
        // convert@35983
        // convertType@35982
      case 27:
        it = e.e.0;
        efor = e.e.1;
        // convert@35983
        // convert@35983
      case 28:
        e = e.e.0;
        t = e.e.1;
        // convert@35983
        if (t == null) {
        } else {
          // convertType@35982
        }
    }
    return {expr: ECast(this.convert(e), this.convertType(t)), pos: {file: e.origin, max: e.pmax, min: e.pmin}};
  }

  function typeEncode(_: other): other {
    switch (t.constructorIndex) {
      case 0:
        var p = t.0;
        // copy@78
        var path = p.pack.copy();
        // push@64
        if (p.sub != null) {
          // push@64
        }
        var params = null;
        if (p.params != null) {
          if (p.params.length > 0) {
            // alloc_array@333
            // <none>@334
            while (p.params.length > 0) {
              if (p.params.length <= 0) {
                p = null;
              }
              p = p.params.array[0];
              0++;
              switch (p.constructorIndex) {
                case 0:
                  t = p.0;
                  // typeEncode@35984
                case 1:
                  var e = p.0;
              }
              // push@64
            }
            params = <none>(alloc_array([missing expr], 0));
          }
        }
        return CTPath(path, params);
        var args = t.0;
        var ret = t.1;
        // alloc_array@333
        // <none>@334
        while (args.length > 0) {
          if (args.length <= 0) {
            var a = null;
          }
          a = args.array[0];
          0++;
          // typeEncode@35984
          // push@64
        }
        // typeEncode@35984
        return CTFun(<none>(alloc_array([missing expr], 0)), this.typeEncode(ret));
        var fields = t.0;
        // alloc_array@333
        // <none>@334
        while (fields.length > 0) {
          if (fields.length <= 0) {
            var f = null;
          }
          f = fields.array[0];
          0++;
          switch (f.kind.constructorIndex) {
            case 0:
              t = f.kind.0;
              // typeEncode@35984
            case 1:
              f = f.kind.0;
              // alloc_array@333
              // <none>@334
              while (f.args.length > 0) {
                if (f.args.length <= 0) {
                  a = null;
                }
                a = f.args.array[0];
                0++;
                // typeEncode@35984
                // push@64
              }
              // typeEncode@35984
            case 2:
              var get = f.kind.0;
              var set = f.kind.1;
              t = f.kind.2;
              // typeEncode@35984
          }
          new dynobj@10325()["name"] = f.name;
          new dynobj@10325()["t"] = this.typeEncode(t);
          // push@64
        }
        return CTAnon(<none>(alloc_array([missing expr], 0)));
        t = t.0;
        // typeEncode@35984
        return CTParent(this.typeEncode(t));
        // thrown@23
        throw thrown("assert")
        t = t.0;
        // typeEncode@35984
        return CTOpt(this.typeEncode(t));
        var n = t.0;
        t = t.1;
        // typeEncode@35984
        return CTNamed(n, this.typeEncode(t));
        // thrown@23
        throw thrown("assert")
    }
    return null;
  }
}

static function <none>(_: Function, _: Dynamic): Dynamic {
  return reg0(reg1);
}

static function <none>(_: Function, _: Dynamic): Dynamic {
  return reg0(reg1);
}

