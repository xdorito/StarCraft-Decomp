// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hscript.$TType extends hl.Enum {
  var TBool: other;
  var TDynamic: other;
  var TFloat: other;
  var TInt: other;
  var TVoid: other;

  dynamic function TAnon(): other {
    return TAnon(reg0);
  }

  dynamic function TUnresolved(): other {
    return TUnresolved(reg0);
  }

  dynamic function TType(_: hl.types.ArrayObj): other {
    return TType(reg0, reg1);
  }

  dynamic function TEnum(_: hl.types.ArrayObj): other {
    return TEnum(reg0, reg1);
  }

  dynamic function TMono(): other {
    return TMono(reg0);
  }

  dynamic function TLazy(): other {
    return TLazy(reg0);
  }

  dynamic function TAbstract(_: hl.types.ArrayObj): other {
    return TAbstract(reg0, reg1);
  }

  dynamic function TNull(): other {
    return TNull(reg0);
  }

  dynamic function TFun(_: other): other {
    return TFun(reg0, reg1);
  }

  dynamic function TInst(_: hl.types.ArrayObj): other {
    return TInst(reg0, reg1);
  }

  dynamic function TParam(): other {
    return TParam(reg0);
  }
}

class hscript.$CheckerTypes extends hl.Class {

  dynamic function __constructor__() {
    this.types = new haxe.ds.StringMap@137();
    this.types = new haxe.ds.StringMap@137();
    // set@533
    this.types.set("Void", CTAlias([unknown enum variant]));
    // set@533
    this.types.set("Int", CTAlias([unknown enum variant]));
    // set@533
    this.types.set("Float", CTAlias([unknown enum variant]));
    // set@533
    this.types.set("Bool", CTAlias([unknown enum variant]));
    // set@533
    this.types.set("Dynamic", CTAlias([unknown enum variant]));
    this.parser = new hscript.Parser@5530();
    this.parser.allowTypes = true;
    this.parser.allowMetadata = true;
    this.parser.allowJSON = true;
  }
}

class hscript.$Checker extends hl.Class {

  dynamic function stub_int(): Int {
    return v;
  }

  dynamic function typeIter(callb: Function) {
    switch (t.constructorIndex) {
      case 0:
        var r = t.0;
        if (r.r != null) {
          callb(r.r);
        }
      case 8:
        t = t.0;
        callb(t);
      case 9:
        var tl = t.1;
        while (tl.length > 0) {
          if (tl.length <= 0) {
            t = null;
          }
          t = tl.array[0];
          0++;
          callb(t);
        }
      case 10:
        tl = t.1;
        while (tl.length > 0) {
          if (tl.length <= 0) {
            t = null;
          }
          t = tl.array[0];
          0++;
          callb(t);
        }
      case 11:
        tl = t.1;
        while (tl.length > 0) {
          if (tl.length <= 0) {
            t = null;
          }
          t = tl.array[0];
          0++;
          callb(t);
        }
      case 12:
        tl = t.1;
        while (tl.length > 0) {
          if (tl.length <= 0) {
            t = null;
          }
          t = tl.array[0];
          0++;
          callb(t);
        }
      case 13:
        var args = t.0;
        var ret = t.1;
        while (args.length > 0) {
          if (args.length <= 0) {
            t = null;
          }
          t = args.array[0];
          0++;
          callb(t.t);
        }
        callb(ret);
      case 14:
        var fl = t.0;
        while (fl.length > 0) {
          if (fl.length <= 0) {
            var f = null;
          }
          f = fl.array[0];
          0++;
          callb(f.t);
        }
      case 15:
        f = t.0;
        callb(f());
    }
  }

  dynamic function typeStr(): <none> {
    switch (t.constructorIndex) {
      default:
        // enumConstructor@16378
        // substr@8
        return enumConstructor(t).substr(1, null);
        var r = t.0;
        if (r.r == null) {
          return "Unknown";
        }
        // typeStr@17888
        return typeStr(r.r);
        var name = t.0;
        return name;
        name = t.0;
        // __add__@21
        return "?" + name;
        t = t.0;
        // typeStr@17888
        // __add__@21
        // __add__@21
        return "Null<" + typeStr(t) + ">";
        var c = t.0;
        var args = t.1;
        if (args.length == 0) {
        } else {
          // alloc_array@333
          // <none>@334
          while (args.length > 0) {
            if (args.length <= 0) {
            }
            0++;
            // typeStr@17888
            // push@64
          }
          // join@61
          // __add__@21
          // __add__@21
        }
        // __add__@21
        return c.name + "<" + <none>(alloc_array([missing expr], 0)).join(",") + ">";
        var e = t.0;
        args = t.1;
        if (args.length == 0) {
        } else {
          // alloc_array@333
          // <none>@334
          while (args.length > 0) {
            if (args.length <= 0) {
            }
            0++;
            // typeStr@17888
            // push@64
          }
          // join@61
          // __add__@21
          // __add__@21
        }
        // __add__@21
        return e.name + "<" + <none>(alloc_array([missing expr], 0)).join(",") + ">";
        t = t.0;
        args = t.1;
        if (t.name == "hscript.TypeCheck") {
          if (args.length <= 1) {
          }
          // typeStr@17888
          return typeStr(args.array[1]);
        }
        if (args.length == 0) {
        } else {
          // alloc_array@333
          // <none>@334
          while (args.length > 0) {
            if (args.length <= 0) {
            }
            0++;
            // typeStr@17888
            // push@64
          }
          // join@61
          // __add__@21
          // __add__@21
        }
        // __add__@21
        return t.name + "<" + <none>(alloc_array([missing expr], 0)).join(",") + ">";
        var a = t.0;
        args = t.1;
        if (args.length == 0) {
        } else {
          // alloc_array@333
          // <none>@334
          while (args.length > 0) {
            if (args.length <= 0) {
            }
            0++;
            // typeStr@17888
            // push@64
          }
          // join@61
          // __add__@21
          // __add__@21
        }
        // __add__@21
        return a.name + "<" + <none>(alloc_array([missing expr], 0)).join(",") + ">";
        args = t.0;
        var ret = t.1;
        // alloc_array@333
        // <none>@334
        while (args.length > 0) {
          if (args.length <= 0) {
            a = null;
          }
          a = args.array[0];
          0++;
          if (a.opt) {
          }
          if (a.name == "") {
          }
          // __add__@21
          // __add__@21
          // typeStr@17888
          // __add__@21
          // push@64
        }
        // join@61
        // __add__@21
        // __add__@21
        // typeStr@17888
        // __add__@21
        return "(" + <none>(alloc_array([missing expr], 0)).join(", ") + ") -> " + typeStr(ret);
        var fields = t.0;
        // alloc_array@333
        // <none>@334
        while (fields.length > 0) {
          if (fields.length <= 0) {
            var f = null;
          }
          f = fields.array[0];
          0++;
          if (f.opt) {
          }
          // __add__@21
          // __add__@21
          // typeStr@17888
          // __add__@21
          // push@64
        }
        // join@61
        // __add__@21
        // __add__@21
        return "{" + <none>(alloc_array([missing expr], 0)).join(", ") + "}";
    }
  }

  dynamic function stub_downcast(cl: Dynamic): Dynamic {
    // check@14
    if (cl.check(v)) {
    }
    return null;
  }

  dynamic function __constructor__(_: hscript.CheckerTypes) {
    this.checkPrivate = true;
    // alloc_array@333
    // <none>@334
    this.imports = <none>(alloc_array([missing expr], 0));
    this.events = new haxe.ds.StringMap@137();
    this.globals = new haxe.ds.StringMap@137();
    if (types == null) {
      types = new hscript.CheckerTypes@5529();
    }
    this.types = types;
  }
}

class hscript._Checker.$WithType extends hl.Enum {
  var NoValue: other;
  var Value: other;

  dynamic function WithType(): other {
    return WithType(reg0);
  }
}

class hscript.$Completion extends hl.Class {

  dynamic function __constructor__(t: other, _: other) {
    this.expr = expr;
    this.t = t;
  }
}

class hscript.$CTypedecl extends hl.Enum {

  dynamic function CTAbstract(): other {
    return CTAbstract(reg0);
  }

  dynamic function CTClass(): other {
    return CTClass(reg0);
  }

  dynamic function CTAlias(): other {
    return CTAlias(reg0);
  }

  dynamic function CTEnum(): other {
    return CTEnum(reg0);
  }

  dynamic function CTTypedef(): other {
    return CTTypedef(reg0);
  }
}

// <failed to decompile class hscript.Checker>

class hscript.CheckerTypes {
  var types: haxe.ds.StringMap;
  var t_string: other;
  var localParams: haxe.ds.StringMap;
  var parser: hscript.Parser;

  static function __constructor__(_: hscript.CheckerTypes) {
    this.types = new haxe.ds.StringMap@137();
    this.types = new haxe.ds.StringMap@137();
    // set@533
    this.types.set("Void", CTAlias([unknown enum variant]));
    // set@533
    this.types.set("Int", CTAlias([unknown enum variant]));
    // set@533
    this.types.set("Float", CTAlias([unknown enum variant]));
    // set@533
    this.types.set("Bool", CTAlias([unknown enum variant]));
    // set@533
    this.types.set("Dynamic", CTAlias([unknown enum variant]));
    this.parser = new hscript.Parser@5530();
    this.parser.allowTypes = true;
    this.parser.allowMetadata = true;
    this.parser.allowJSON = true;
  }

  function addXmlApi(_: Xml) {
    var types = new haxe.rtti.XmlParser@24760();
    // process@30978
    types.process(api, "");
    // alloc_array@333
    // <none>@334
    var todo = <none>(alloc_array([missing expr], 0));
    while (types.root.length > 0) {
      if (types.root.length <= 0) {
        var v = null;
      }
      v = types.root.array[0];
      0++;
      // addXmlType@17957
      this.addXmlType(v, todo);
    }
    var i = 0;
    while (todo.length > i) {
      reg11++;
      if (todo.length <= i) {
      }
      todo.array[i]();
    }
    // getType@17961
    this.t_string = this.getType("String", null);
  }

  function defineClass(ct: <none>, _: other): other {
    if (ct == null) {
      new dynobj@10325()["name"] = name;
      new dynobj@10325()["fields"] = new haxe.ds.StringMap@137();
      new dynobj@10325()["statics"] = new haxe.ds.StringMap@137();
      // alloc_array@333
      // <none>@334
      new dynobj@10325()["params"] = <none>(alloc_array([missing expr], 0));
      ct = new dynobj@10325();
    }
    // set@533
    this.types.set(name, CTClass(ct));
    return ct;
  }

  function addField(_: other): other {
    if (!f.isOverride) {
      // substr@8
      if (f.name.substr(0, 4) != "get_") {
        // substr@8
      }
    }
    if (f.name.substr(0, 4) == "set_") {
      return null;
    }
    // startsWith@15800
    var complete = !startsWith(f.name, "__");
    while (f.meta.length > 0) {
      if (f.meta.length <= 0) {
        var m = null;
      }
      m = f.meta.array[0];
      0++;
      if (m.name == ":noScript") {
        return null;
      }
      if (m.name == ":noCompletion") {
        complete = false;
      }
    }
    // alloc_array@333
    // <none>@334
    var pkeys = <none>(alloc_array([missing expr], 0));
    switch (f.set.constructorIndex) {
      case 2:
      case 0:
    }
    new dynobj@10325()["isPublic"] = f.isPublic;
    new dynobj@10325()["canWrite"] = true;
    if (f.set != [unknown enum variant]) {
      if (f.set != [unknown enum variant]) {
      }
    }
    if (f.get != [unknown enum variant]) {
    }
    new dynobj@10325()["isMethod"] = true;
    new dynobj@10325()["complete"] = complete;
    // alloc_array@333
    // <none>@334
    new dynobj@10325()["params"] = <none>(alloc_array([missing expr], 0));
    new dynobj@10325()["name"] = f.name;
    new dynobj@10325()["t"] = null;
    var fl = new dynobj@10325();
    while (f.params.length > 0) {
      if (f.params.length <= 0) {
        var p = null;
      }
      p = f.params.array[0];
      0++;
      var pt = TParam(p);
      // __add__@21
      // __add__@21
      var key = f.name + "." + p;
      // push@64
      // push@64
      // set@533
      this.localParams.set(key, pt);
    }
    // makeXmlType@17960
    fl.t = this.makeXmlType(f.type);
    if (f.meta != null) {
      if (f.meta.length > 0) {
        // alloc_array@333
        // <none>@334
        fl.meta = <none>(alloc_array([missing expr], 0));
        while (f.meta.length > 0) {
          if (f.meta.length <= 0) {
            m = null;
          }
          m = f.meta.array[0];
          0++;
          // alloc_array@333
          // <none>@334
          while (m.params.length > 0) {
            if (m.params.length <= 0) {
              p = null;
            }
            p = m.params.array[0];
            0++;
            // parseMeta@17958
            // push@64
          }
          // push@64
        }
      }
    }
    while (pkeys.length > 0) {
      // pop@63
      // remove@535
    }
    return fl;
  }

  function addXmlType(todo: other, _: hl.types.ArrayObj) {
    switch (x.constructorIndex) {
      case 0:
        var name = x.0;
        var full = x.1;
        var subs = x.2;
        while (subs.length > 0) {
          if (subs.length <= 0) {
            var s = null;
          }
          s = subs.array[0];
          0++;
          // addXmlType@17957
          reg3.addXmlType(s, todo);
        }
      case 1:
        var c = x.0;
        // exists@534
        if (this.types.exists(c.path)) {
          return;
        }
        new dynobj@10325()["name"] = c.path;
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["params"] = <none>(alloc_array([missing expr], 0));
        new dynobj@10325()["fields"] = new haxe.ds.StringMap@137();
        new dynobj@10325()["statics"] = new haxe.ds.StringMap@137();
        var cl = new dynobj@10325();
        // addMeta@17959
        reg3.addMeta(c, cl);
        if (c.isInterface) {
          cl.isInterface = true;
        }
        while (c.params.length > 0) {
          if (c.params.length <= 0) {
            var p = null;
          }
          p = c.params.array[0];
          0++;
          // push@64
        }
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = c;
        // closure capture
        <construct0>().2 = cl;
        // closure : <none>@35955
        // push@64
        // set@533
        this.types.set(cl.name, CTClass(cl));
      case 2:
        var e = x.0;
        // exists@534
        if (this.types.exists(e.path)) {
          return;
        }
        new dynobj@10325()["name"] = e.path;
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["params"] = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["constructors"] = <none>(alloc_array([missing expr], 0));
        new dynobj@10325()["enumClass"] = null;
        var en = new dynobj@10325();
        // addMeta@17959
        reg3.addMeta(e, en);
        while (e.params.length > 0) {
          if (e.params.length <= 0) {
            p = null;
          }
          p = e.params.array[0];
          0++;
          // push@64
        }
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = e;
        // closure capture
        <construct0>().2 = en;
        // closure : <none>@35956
        // push@64
        // set@533
        this.types.set(en.name, CTEnum(en));
      case 3:
        var t = x.0;
        // exists@534
        if (this.types.exists(t.path)) {
          return;
        }
        new dynobj@10325()["name"] = t.path;
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["params"] = <none>(alloc_array([missing expr], 0));
        new dynobj@10325()["t"] = null;
        var td = new dynobj@10325();
        while (t.params.length > 0) {
          if (t.params.length <= 0) {
            p = null;
          }
          p = t.params.array[0];
          0++;
          // push@64
        }
        if (t.path == "hscript.TypeCheck") {
          // reverse@65
          td.params.reverse();
        }
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = t;
        // closure capture
        <construct0>().2 = td;
        // closure : <none>@35957
        // push@64
        // set@533
        this.types.set(t.path, CTTypedef(td));
      case 4:
        var a = x.0;
        // exists@534
        if (this.types.exists(a.path)) {
          return;
        }
        new dynobj@10325()["name"] = a.path;
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["params"] = <none>(alloc_array([missing expr], 0));
        new dynobj@10325()["t"] = null;
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["from"] = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["to"] = <none>(alloc_array([missing expr], 0));
        new dynobj@10325()["forwards"] = new haxe.ds.StringMap@137();
        new dynobj@10325()["impl"] = null;
        new dynobj@10325()["ops"] = new haxe.ds.StringMap@137();
        var ta = new dynobj@10325();
        // addMeta@17959
        reg3.addMeta(a, ta);
        while (a.params.length > 0) {
          if (a.params.length <= 0) {
            p = null;
          }
          p = a.params.array[0];
          0++;
          // push@64
        }
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = a;
        // closure capture
        <construct0>().2 = ta;
        // closure : <none>@35958
        // push@64
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = ta;
        // closure : <none>@35959
        var extractFields = (_: other) -> {
          // iterator@537
          var f = reg0.1.impl.statics.iterator();
          while (f.hasNext()) {
            f = f.next();
            if (f.name == "_hx_new") {
              new dynobj@10325()["name"] = f.name;
              new dynobj@10325()["t"] = f.t;
              new dynobj@10325()["params"] = f.params;
              new dynobj@10325()["isPublic"] = false;
              new dynobj@10325()["complete"] = false;
              new dynobj@10325()["canWrite"] = false;
              reg0.1.constructor = new dynobj@10325();
            }
            if (f.meta == null) {
              continue;
            }
            while (f.meta.length > 0) {
              if (f.meta.length <= 0) {
                var m = null;
              }
              m = f.meta.array[0];
              0++;
              var op = null;
              if (m.name == ":op") {
                if (m.params != null) {
                  if (m.params.length == 1) {
                    if (m.params.length <= 0) {
                    }
                    if (m.params.array[0] != null) {
                      if (m.params.length <= 0) {
                      }
                      switch (m.params.array[0].e.constructorIndex) {
                        default:
                          op = null;
                        case 5:
                          op = ".";
                        case 6:
                          op = m.params.array[0].e.0;
                          op = op;
                        case 17:
                          if (m.params.array[0].e.0.length == 0) {
                          }
                          op = null;
                      }
                    }
                  }
                }
              }
              if (m.name == ":arrayAccess") {
                op = "[]";
              }
              if (op != null) {
                // get@532
                var ops = reg0.1.ops.get(op);
                if (ops == null) {
                  // alloc_array@333
                  // <none>@334
                  ops = <none>(alloc_array([missing expr], 0));
                  // set@533
                  reg0.1.ops.set(op, ops);
                }
                // push@64
              }
            }
          }
          var c = reg0.1.impl;
          // split@7
          var path = c.name.split(".");
          var p = path.length - 1;
          if (path.length <= p) {
          }
          // endsWith@16270
          if (endsWith(path.array[p], "_Impl_")) {
            if (path.length <= p) {
            }
            // substr@8
            if (path.length <= p) {
              // __expand@84
              path.__expand(p);
            }
            path.array[p] = path.array[p].substr(0, -6);
          }
          if (2 <= p) {
            if (path.length <= p - 1) {
            }
            // charCodeAt@3
            if (path.array[p - 1].charCodeAt(0) != null) {
              if (path.array[p - 1].charCodeAt(0) == 95) {
                // splice@69
              }
            }
          }
          // remove@535
          c.runtimePath = c.name;
          // join@61
          c.name = path.join(".");
          // set@533
          reg0.0.types.set(c.name, CTClass(c));
        };
        // closure capture
        <construct0>().0 = todo;
        // closure capture
        <construct0>().1 = this;
        // closure capture
        <construct0>().2 = a;
        // closure capture
        <construct0>().3 = ta;
        // closure capture
        <construct0>().4 = extractFields;
        // closure : <none>@35960
        // unshift@71
        todo.unshift((_: other) -> {
          if (reg0.2.impl != null) {
            // resolve@17962
            var t = reg0.1.resolve(reg0.2.impl.path, null);
            if (t != null) {
              if (t.constructorIndex == 9) {
                var c = t.0;
                reg0.3.impl = c;
                // push@64
              }
            }
          }
        });
        // set@533
        this.types.set(a.path, CTAbstract(ta));
    }
  }

  function parseMeta(_: <none>): other {
    // startsWith@15800
    if (startsWith(p, "<![CDATA[")) {
      // substr@8
      p = p.substr(9, p.length - 12);
    }
    try {
      // parseString@17967
      return this.parser.parseString(p, null, null);
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), hscript.$Error)) {
      return null;
    }
    throw [missing expr]
  }

  function addMeta(to: other, _: other) {
    if (src.meta != null) {
    }
    if (src.meta.length == 0) {
      return;
    }
    // alloc_array@333
    // <none>@334
    to.meta = <none>(alloc_array([missing expr], 0));
    while (src.meta.length > 0) {
      if (src.meta.length <= 0) {
        var m = null;
      }
      m = src.meta.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      while (m.params.length > 0) {
        if (m.params.length <= 0) {
          var p = null;
        }
        p = m.params.array[0];
        0++;
        // parseMeta@17958
        // push@64
      }
      // push@64
    }
  }

  function makeXmlType(_: other): other {
    switch (t.constructorIndex) {
      case 0:
        return TUnresolved("Unknown");
        var name = t.0;
        var params = t.1;
        // alloc_array@333
        // <none>@334
        while (params.length > 0) {
          if (params.length <= 0) {
            t = null;
          }
          t = params.array[0];
          0++;
          // makeXmlType@17960
          // push@64
        }
        // getType@17961
        return this.getType(name, <none>(alloc_array([missing expr], 0)));
        name = t.0;
        params = t.1;
        // alloc_array@333
        // <none>@334
        while (params.length > 0) {
          if (params.length <= 0) {
            t = null;
          }
          t = params.array[0];
          0++;
          // makeXmlType@17960
          // push@64
        }
        // getType@17961
        return this.getType(name, <none>(alloc_array([missing expr], 0)));
        name = t.0;
        params = t.1;
        // alloc_array@333
        // <none>@334
        while (params.length > 0) {
          if (params.length <= 0) {
            t = null;
          }
          t = params.array[0];
          0++;
          // makeXmlType@17960
          // push@64
        }
        // getType@17961
        return this.getType(name, <none>(alloc_array([missing expr], 0)));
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
          // makeXmlType@17960
          // push@64
        }
        // makeXmlType@17960
        return TFun(<none>(alloc_array([missing expr], 0)), this.makeXmlType(ret));
        var fields = t.0;
        // alloc_array@333
        // <none>@334
        while (fields.length > 0) {
          if (fields.length <= 0) {
            var f = null;
          }
          f = fields.array[0];
          0++;
          // makeXmlType@17960
          if (f.meta == null) {
            break;
          }
          while (f.meta.length > 0) {
            if (f.meta.length <= 0) {
            }
            0++;
            if (f.meta.array[0].name == ":optional") {
              break;
            }
          }
          // push@64
        }
        return TAnon(<none>(alloc_array([missing expr], 0)));
        t = t.0;
        return [unknown enum variant];
        name = t.0;
        params = t.1;
        // alloc_array@333
        // <none>@334
        while (params.length > 0) {
          if (params.length <= 0) {
            t = null;
          }
          t = params.array[0];
          0++;
          // makeXmlType@17960
          // push@64
        }
        // getType@17961
        return this.getType(name, <none>(alloc_array([missing expr], 0)));
    }
    return null;
  }

  function getType(args: <none>, _: hl.types.ArrayObj): other {
    if (this.localParams != null) {
      // get@532
      var t = this.localParams.get(name);
      if (t != null) {
        return t;
      }
    }
    // resolve@17962
    t = this.resolve(name, args);
    if (t == null) {
      // split@7
      var pack = name.split(".");
      if (pack.length > 1) {
        var priv = if (pack.length <= pack.length - 2) {
          null;
        } else {
          pack.array[pack.length - 2];
        };
        // charCodeAt@3
        if (priv.charCodeAt(0) != null) {
          if (priv.charCodeAt(0) == 95) {
            // remove@74
            // join@61
            // getType@17961
            return this.getType(pack.join("."), args);
          }
        }
      }
      return TUnresolved(name);
    }
    return t;
  }

  function resolve(args: <none>, _: hl.types.ArrayObj): other {
    if (name == "Null") {
      if (args != null) {
      }
      if (args.length != 1) {
        // thrown@23
        throw thrown("Missing Null<T> parameter")
      }
      if (args.length <= 0) {
      }
      return TNull(args.array[0]);
    }
    // get@532
    var t = this.types.get(name);
    if (t == null) {
      return null;
    }
    switch (t.constructorIndex) {
      case 0:
        var c = t.0;
        if (args == null) {
        } else {
          if (args.length != reg14.length) {
            // __add__@21
            // thrown@23
            throw thrown("Invalid type params for " + name)
          }
        }
        return TInst(c, args);
        var e = t.0;
        if (reg14 == null) {
        } else {
          if (reg14.length != reg14.length) {
            // __add__@21
            // thrown@23
            throw thrown("Invalid type params for " + name)
          }
        }
        return TEnum(e, reg14);
        t = t.0;
        if (reg14 == null) {
        } else {
          if (reg14.length != reg14.length) {
            // __add__@21
            // thrown@23
            throw thrown("Invalid type params for " + name)
          }
        }
        return TType(t, reg14);
        t = t.0;
        return t;
        var a = t.0;
        if (reg14 == null) {
        } else {
          if (reg14.length != reg14.length) {
            // __add__@21
            // thrown@23
            throw thrown("Invalid type params for " + name)
          }
        }
        return TAbstract(a, reg14);
    }
    return null;
  }
}

static function <none>(_: other): other {
  // alloc_array@333
  // <none>@334
  var i = 0;
  while (reg0.2.params.length > i) {
    i++;
    // makeMono@17934
    // push@64
  }
  // apply@17925
  var t = reg0.3.apply(reg0.2.t, reg0.2.params, <none>(alloc_array([missing expr], 0)));
  if (reg0.0.length <= 0) {
  }
  if (reg0.1.length <= 0) {
  }
  // apply@17925
  return reg0.3.apply(t, reg0.0.array[0].params, null.array[0]);
}

static function <none>(_: Function, _: other) {}

// <failed to decompile function <none>@18017>

static function <none>(_: other): other {
  reg0.0.currentFunType = reg0.2;
  // typeExpr@17950
  return reg0.2;
}

static function <none>(v1: other, v2: other): Int {
  // dyn_compare@16406
  return dyn_compare(v1.name, v2.name);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(t: other, _: other): other {
  // get@13570
  var st = t.0.get(reg1);
  if (st != null) {
    return st;
  }
  if (t.1.length <= 0) {
  }
  // mapType@17926
  return t.2.mapType(reg1, t.1.array[0]);
}

static function <none>(t: other, _: other): other {
  if (t.1.length <= 0) {
  }
  // apply@17925
  return t.0.apply(reg1, t.1.array[0].params, t.2);
}

static function <none>(t: other, _: other): other {
  // apply@17925
  return t.3(t.0.apply(reg1, t.1.params, t.2));
}

static function <none>(_: other) {
  var params = reg0.2.params;
  while (reg0.2.params.length > 0) {
    if (reg0.2.params.length <= 0) {
      var t = null;
    }
    t = reg0.2.params.array[0];
    0++;
    // __add__@21
    // typeStr@17888
    // __add__@21
    // set@533
    new haxe.ds.StringMap@137().set(reg0.1.path + "." + typeStr(t), t);
  }
  reg0.0.localParams = new haxe.ds.StringMap@137();
  // endsWith@16270
  if (endsWith(reg0.2.name, "_Impl_")) {
    // iterator@537
    var a = reg0.0.types.iterator();
    while (a.hasNext()) {
      a = a.next();
      if (a.constructorIndex == 4) {
        a = a.0;
        if (a.impl == reg0.2) {
          while (a.params.length > 0) {
            if (a.params.length <= 0) {
              t = null;
            }
            t = a.params.array[0];
            0++;
            // __add__@21
            // typeStr@17888
            // __add__@21
            // set@533
            reg0.0.localParams.set(a.name + "." + typeStr(t), t);
          }
          break;
        }
      }
    }
  }
  if (reg0.1.superClass != null) {
    // alloc_array@333
    // <none>@334
    while (reg0.1.superClass.params.length > 0) {
      if (reg0.1.superClass.params.length <= 0) {
        t = null;
      }
      t = reg0.1.superClass.params.array[0];
      0++;
      // makeXmlType@17960
      // push@64
    }
    // getType@17961
    reg0.2.superClass = reg0.0.getType(reg0.1.superClass.path, <none>(alloc_array([missing expr], 0)));
  }
  if (reg0.1.interfaces != null) {
    // alloc_array@333
    // <none>@334
    reg0.2.interfaces = <none>(alloc_array([missing expr], 0));
    while (reg0.1.interfaces.length > 0) {
      if (reg0.1.interfaces.length <= 0) {
        var i = null;
      }
      i = reg0.1.interfaces.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      while (i.params.length > 0) {
        if (i.params.length <= 0) {
          t = null;
        }
        t = i.params.array[0];
        0++;
        // makeXmlType@17960
        // push@64
      }
      // getType@17961
      // push@64
    }
  }
  while (reg0.1.fields.length > 0) {
    if (reg0.1.fields.length <= 0) {
      var f = null;
    }
    f = reg0.1.fields.array[0];
    0++;
    // addField@17956
    f = reg0.0.addField(f);
    if (f != null) {
      if (f.name == "new") {
        reg0.2.constructor = f;
      }
      // set@533
      reg0.2.fields.set(f.name, f);
    }
  }
  // __add__@21
  new dynobj@10325()["name"] = "#" + reg0.2.name;
  new dynobj@10325()["fields"] = new haxe.ds.StringMap@137();
  new dynobj@10325()["statics"] = new haxe.ds.StringMap@137();
  // alloc_array@333
  // <none>@334
  new dynobj@10325()["params"] = <none>(alloc_array([missing expr], 0));
  var stc = new dynobj@10325();
  // alloc_array@333
  // <none>@334
  reg0.2.staticClass = TInst(stc, <none>(alloc_array([missing expr], 0)));
  while (reg0.1.statics.length > 0) {
    if (reg0.1.statics.length <= 0) {
      f = null;
    }
    f = reg0.1.statics.array[0];
    0++;
    // addField@17956
    f = reg0.0.addField(f);
    if (f != null) {
      // set@533
      reg0.2.statics.set(f.name, f);
      // set@533
      stc.fields.set(f.name, f);
    }
  }
  reg0.0.localParams = null;
}

static function <none>(_: other) {
  while (reg0.2.params.length > 0) {
    if (reg0.2.params.length <= 0) {
      var t = null;
    }
    t = reg0.2.params.array[0];
    0++;
    // __add__@21
    // typeStr@17888
    // __add__@21
    // set@533
    new haxe.ds.StringMap@137().set(reg0.1.path + "." + typeStr(t), t);
  }
  reg0.0.localParams = new haxe.ds.StringMap@137();
  while (reg0.1.constructors.length > 0) {
    if (reg0.1.constructors.length <= 0) {
      var c = null;
    }
    c = reg0.1.constructors.array[0];
    0++;
    if (c.args == null) {
    }
    // alloc_array@333
    // <none>@334
    while (c.args.length > 0) {
      if (c.args.length <= 0) {
        var a = null;
      }
      a = c.args.array[0];
      0++;
      // makeXmlType@17960
      // push@64
    }
    // push@64
  }
  reg0.0.localParams = null;
  var ent = TEnum(reg0.2, reg0.2.params);
  // __add__@21
  // alloc_array@333
  // <none>@334
  while (reg0.2.constructors.length > 0) {
    if (reg0.2.constructors.length <= 0) {
      var f = null;
    }
    f = reg0.2.constructors.array[0];
    0++;
    if (f.args == null) {
    }
    // push@64
  }
  new dynobj@10325()["name"] = "#" + reg0.2.name;
  // alloc_array@333
  // <none>@334
  new dynobj@10325()["params"] = <none>(alloc_array([missing expr], 0));
  new dynobj@10325()["t"] = TAnon(<none>(alloc_array([missing expr], 0)));
  // alloc_array@333
  // <none>@334
  reg0.2.enumClass = TType(new dynobj@10325(), <none>(alloc_array([missing expr], 0)));
}

static function <none>(_: other) {
  while (reg0.2.params.length > 0) {
    if (reg0.2.params.length <= 0) {
      var pt = null;
    }
    pt = reg0.2.params.array[0];
    0++;
    // __add__@21
    // typeStr@17888
    // __add__@21
    // set@533
    new haxe.ds.StringMap@137().set(reg0.1.path + "." + typeStr(pt), pt);
  }
  reg0.0.localParams = new haxe.ds.StringMap@137();
  // makeXmlType@17960
  reg0.2.t = reg0.0.makeXmlType(reg0.1.type);
  reg0.0.localParams = null;
}

static function <none>(_: other) {
  while (reg0.2.params.length > 0) {
    if (reg0.2.params.length <= 0) {
      var t = null;
    }
    t = reg0.2.params.array[0];
    0++;
    // __add__@21
    // typeStr@17888
    // __add__@21
    // set@533
    new haxe.ds.StringMap@137().set(reg0.1.path + "." + typeStr(t), t);
  }
  reg0.0.localParams = new haxe.ds.StringMap@137();
  // makeXmlType@17960
  reg0.2.t = reg0.0.makeXmlType(reg0.1.athis);
  while (reg0.1.from.length > 0) {
    if (reg0.1.from.length <= 0) {
      var f = null;
    }
    f = reg0.1.from.array[0];
    0++;
    if (f.field == null) {
      // makeXmlType@17960
      // push@64
    }
  }
  while (reg0.1.to.length > 0) {
    if (reg0.1.to.length <= 0) {
      t = null;
    }
    t = reg0.1.to.array[0];
    0++;
    if (t.field == null) {
      // makeXmlType@17960
      // push@64
    }
  }
  while (reg0.1.meta.length > 0) {
    if (reg0.1.meta.length <= 0) {
      var m = null;
    }
    m = reg0.1.meta.array[0];
    0++;
    if (m.name == ":forward") {
      if (m.params != null) {
        if (m.params.length == 0) {
          // set@533
          reg0.2.forwards.set("*", true);
        }
        while (m.params.length > 0) {
          if (m.params.length <= 0) {
            var i = null;
          }
          i = m.params.array[0];
          0++;
          // set@533
          reg0.2.forwards.set(i, true);
        }
      }
    }
  }
  reg0.0.localParams = null;
}

static function <none>(_: other) {
  // iterator@537
  var f = reg0.1.impl.statics.iterator();
  while (f.hasNext()) {
    f = f.next();
    if (f.name == "_hx_new") {
      new dynobj@10325()["name"] = f.name;
      new dynobj@10325()["t"] = f.t;
      new dynobj@10325()["params"] = f.params;
      new dynobj@10325()["isPublic"] = false;
      new dynobj@10325()["complete"] = false;
      new dynobj@10325()["canWrite"] = false;
      reg0.1.constructor = new dynobj@10325();
    }
    if (f.meta == null) {
      continue;
    }
    while (f.meta.length > 0) {
      if (f.meta.length <= 0) {
        var m = null;
      }
      m = f.meta.array[0];
      0++;
      var op = null;
      if (m.name == ":op") {
        if (m.params != null) {
          if (m.params.length == 1) {
            if (m.params.length <= 0) {
            }
            if (m.params.array[0] != null) {
              if (m.params.length <= 0) {
              }
              switch (m.params.array[0].e.constructorIndex) {
                default:
                  op = null;
                case 5:
                  op = ".";
                case 6:
                  op = m.params.array[0].e.0;
                  op = op;
                case 17:
                  if (m.params.array[0].e.0.length == 0) {
                  }
                  op = null;
              }
            }
          }
        }
      }
      if (m.name == ":arrayAccess") {
        op = "[]";
      }
      if (op != null) {
        // get@532
        var ops = reg0.1.ops.get(op);
        if (ops == null) {
          // alloc_array@333
          // <none>@334
          ops = <none>(alloc_array([missing expr], 0));
          // set@533
          reg0.1.ops.set(op, ops);
        }
        // push@64
      }
    }
  }
  var c = reg0.1.impl;
  // split@7
  var path = c.name.split(".");
  var p = path.length - 1;
  if (path.length <= p) {
  }
  // endsWith@16270
  if (endsWith(path.array[p], "_Impl_")) {
    if (path.length <= p) {
    }
    // substr@8
    if (path.length <= p) {
      // __expand@84
      path.__expand(p);
    }
    path.array[p] = path.array[p].substr(0, -6);
  }
  if (2 <= p) {
    if (path.length <= p - 1) {
    }
    // charCodeAt@3
    if (path.array[p - 1].charCodeAt(0) != null) {
      if (path.array[p - 1].charCodeAt(0) == 95) {
        // splice@69
      }
    }
  }
  // remove@535
  c.runtimePath = c.name;
  // join@61
  c.name = path.join(".");
  // set@533
  reg0.0.types.set(c.name, CTClass(c));
}

static function <none>(_: other) {
  if (reg0.2.impl != null) {
    // resolve@17962
    var t = reg0.1.resolve(reg0.2.impl.path, null);
    if (t != null) {
      if (t.constructorIndex == 9) {
        var c = t.0;
        reg0.3.impl = c;
        // push@64
      }
    }
  }
}

