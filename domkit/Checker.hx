// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.$Checker extends hl.Class {

  dynamic function __constructor__(_: hscript.CheckerTypes) {
    // __constructor__@17903
    __constructor__(this, types);
    this.allowPrivateAccess = true;
    this.allowNew = true;
    this.allowGlobalTypes = true;
    // initComponents@18046
    this.initComponents();
    this.t_string = types.t_string;
    if (this.t_string == null) {
      // thrown@23
      throw thrown("XML types API was not initialized")
    }
  }
}

class domkit.$PropParser extends hl.Enum {
  var PUnknown: other;

  dynamic function POpt(_: <none>): other {
    return POpt(reg0, reg1);
  }

  dynamic function PEnum(): other {
    return PEnum(reg0);
  }

  dynamic function PNamed(): other {
    return PNamed(reg0);
  }
}

class domkit.$DMLChecker extends hl.Class {
  var R_IDENT: EReg;

  dynamic function __constructor__(_: domkit.Checker) {
    this.definedIdents = new haxe.ds.StringMap@137();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = new domkit.ValueParser@1466();
    // <none>@334
    this.parsers = <none>(alloc_array([missing expr], 1));
    this.checker = checker;
  }
}

// <failed to decompile class domkit.Checker>

class domkit.DMLChecker {
  var filePath: <none>;
  var parser: hscript.Parser;
  var checker: domkit.Checker;
  var parsers: hl.types.ArrayObj;
  var definedIdents: haxe.ds.StringMap;
  static var R_IDENT: EReg;

  static function __constructor__(checker: domkit.DMLChecker, _: domkit.Checker) {
    this.definedIdents = new haxe.ds.StringMap@137();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = new domkit.ValueParser@1466();
    // <none>@334
    this.parsers = <none>(alloc_array([missing expr], 1));
    this.checker = checker;
  }

  function parse(filePath: <none>, filePos: <none>, locals: Int, _: Dynamic): other {
    var parser = new domkit.MarkupParser@11098();
    // parse@18076
    var dml = if (parser.parse(data, filePath, filePos).children.length <= 0) {
      null;
    } else {
      parser.parse(data, filePath, filePos).children.array[0];
    };
    this.filePath = filePath;
    this.parser = new hscript.Parser@5530();
    this.parser.allowJSON = true;
    this.parser.allowMetadata = true;
    this.parser.allowTypes = true;
    // closure : parseMarkup@18058
    // begin@18039
    this.checker.begin(this.parseMarkup);
    // alloc_array@333
    // <none>@334
    this.checker.imports = <none>(alloc_array([missing expr], 0));
    var pos = {e: null, line: 0, origin: filePath, pmax: dml.pmax, pmin: dml.pmin};
    // fields@15986
    while (fields(locals).length > 0) {
      if (fields(locals).length <= 0) {
        var l = null;
      }
      l = fields(locals).array[0];
      0++;
      // field@15987
      var lval = field(locals, l);
      if (lval["ctype"] != null) {
      }
      if (lval["type"] == null) {
        // __add__@21
      }
      // makeType@17916
      // set@533
      this.checker.locals.set(l, this.checker.makeType(lval["type"], pos));
    }
    if (dml.kind.constructorIndex == 0) {
      var name = dml.kind.0;
      // get@532
      var c = this.checker.components.get(name);
      if (c != null) {
        // alloc_array@333
        // <none>@334
        // set@533
        this.checker.locals.set("this", TInst(c.classDef, <none>(alloc_array([missing expr], 0))));
        // split@7
        var pack = c.classDef.name.split(".");
        // pop@63
        if (pack.length > 0) {
          // join@61
          // push@64
        }
      }
    }
    // checkRec@18063
    this.checkRec(dml, true);
    this.parser = null;
    // done@18040
    this.checker.done();
    return dml;
  }

  function parseMarkup(expr: <none>, _: other) {
    var parser = new domkit.MarkupParser@11098();
    // parse@18076
    var dml = if (parser.parse(data, this.filePath, expr.pmin).children.length <= 0) {
      null;
    } else {
      parser.parse(data, this.filePath, expr.pmin).children.array[0];
    };
    expr["dml"] = dml;
    // checkRec@18063
    this.checkRec(dml, null);
  }

  function typeCode(pos: <none>, with: other, _: other): other {
    // parseString@17967
    var expr = this.parser.parseString(code, this.filePath, pos.pmin);
    if (with == null) {
    }
    // typeExpr@17950
    var t = this.checker.typeExpr(expr, WithType(with));
    pos["__expr"] = expr;
    return t;
  }

  function unify(t2: other, comp: other, prop: other, pos: <none>, _: other) {
    // tryUnify@17920
    if (!this.checker.tryUnify(t1, t2)) {
      var e = pos["__expr"];
      if (e != null) {
        // abstractCast@17923
        if (this.checker.abstractCast(t1, t2, e)) {
          return;
        }
      }
      // thrown@23
      throw thrown(new domkit.Error@11104([missing expr], pos.pmin, pos.pmax))
    }
  }

  function typeStr(_: other): <none> {
    // typeStr@17888
    return typeStr(t);
  }

  function error(pos: <none>, _: other) {
    // thrown@23
    throw thrown(new domkit.Error@11104(msg, pos.pmin, pos.pmax))
  }

  function checkRec(isRoot: other, _: other) {
    isRoot = if (isRoot == null) {
      false;
    } else {
      isRoot;
    };
    switch (m.kind.constructorIndex) {
      case 0:
        var name = m.kind.0;
        // get@532
        var c = this.checker.components.get(name);
        // getGlobals@17908
        // get@532
        var prev = this.checker.getGlobals().get("__this__");
        if (c.classDef != null) {
          // setGlobal@17906
          this.checker.setGlobal("__this__", TInst(c.classDef, c.classDef.params));
        }
        if (c == null) {
          // thrown@23
          throw thrown(new domkit.Error@11104("Unknown component ", m.pmin, m.pmax))
        }
        if (isRoot) {
          if (m.arguments.length > 0) {
            if (m.arguments.length <= 0) {
            }
            // thrown@23
            throw thrown(new domkit.Error@11104("Invalid arguments", m.arguments.array[0].pmin, m.arguments.array[0].pmax))
          }
        } else {
          while (m.arguments.length > 0) {
            if (m.arguments.length <= 0) {
            }
            var i = 0;
            i++;
            var a = m.arguments.array[0];
            if (c.arguments.length <= i) {
              var arg = null;
            }
            arg = c.arguments.array[i];
            if (arg == null) {
              // alloc_array@333
              // <none>@334
              while (c.arguments.length > 0) {
                if (c.arguments.length <= 0) {
                  a = null;
                }
                a = c.arguments.array[0];
                0++;
                // push@64
              }
              // thrown@23
              throw thrown(new domkit.Error@11104("Too many arguments (require ", a.pmin, a.pmax))
            }
            switch (a.value.constructorIndex) {
              case 0:
                var t = this.checker.t_string;
              case 1:
                var code = a.value.0;
                // typeCode@18059
                t = this.typeCode(code, a, arg.t);
            }
            // unify@18060
            unify(this, t, arg.t, c, arg.name, a);
          }
          while (c.arguments.length > m.arguments.length) {
            i = m.arguments.length;
            i++;
            if (c.arguments.length <= i) {
            }
            if (!c.arguments.array[i].opt) {
              if (c.arguments.length <= i) {
              }
              // thrown@23
              throw thrown(new domkit.Error@11104("Missing required argument ", m.pmin, m.pmax))
            }
          }
        }
        while (m.attributes.length > 0) {
          if (m.attributes.length <= 0) {
            a = null;
          }
          a = m.attributes.array[0];
          0++;
          var vpos = {pmax: a.pmax, pmin: a.vmin};
          if (a.name != null) {
            if (a.name.length == 11) {
              // string_compare@2484
            }
          }
          if (string_compare(a.name.bytes, "__content__", a.name.length) != 0) {
            if (a.name != null) {
              if (a.name.length == 5) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(a.name.bytes, "class", a.name.length) != 0) {
            if (a.name != null) {
              if (a.name.length == 2) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(a.name.bytes, "id", a.name.length) != 0) {
            if (a.name != null) {
              if (a.name.length == 6) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(a.name.bytes, "public", a.name.length) != 0) {
            break;
            if (a.value.constructorIndex == 0) {
              if (a.value.0 == "true") {
                continue;
              }
            }
            break;
            switch (a.value.constructorIndex) {
              case 0:
                var str = a.value.0;
                // split@613
                while (new EReg@256("[ 	]+", "g").split(str).length > 0) {
                  if (new EReg@256("[ 	]+", "g").split(str).length <= 0) {
                    var cl = null;
                  }
                  cl = new EReg@256("[ 	]+", "g").split(str).array[0];
                  0++;
                  // defineIdent@18067
                  this.defineIdent(c, cl);
                }
              case 1:
                code = a.value.0;
                try {
                  // typeCode@18059
                  t = this.typeCode(code, vpos, this.checker.t_string);
                }
                // caught@2493
                // isOfType@387
                if (isOfType(caught(new EReg@256("[ 	]+", "g").split(str).array[0]).__exceptionMessage(), hscript.$Error)) {
                  vpos.pmin--;
                  vpos.pmin = vpos.pmin;
                  // __add__@21
                  // __add__@21
                  // typeCode@18059
                  var e = this.typeCode("{" + code + "}", vpos, null);
                  vpos.pmin++;
                  vpos.pmin = vpos.pmin;
                  t = e;
                }
                throw new EReg@256("[ 	]+", "g").split(str).array[0]
                if (t.constructorIndex == 14) {
                  var fl = t.0;
                  // alloc_array@333
                  // <none>@334
                  while (fl.length > 0) {
                    if (fl.length <= 0) {
                      var f = null;
                    }
                    f = fl.array[0];
                    0++;
                    // push@64
                  }
                  var texp = TAnon(<none>(alloc_array([missing expr], 0)));
                }
                texp = this.checker.t_string;
                a["__expr"] = vpos["__expr"];
                // unify@18060
                unify(this, t, texp, c, "class", vpos);
            }
            continue;
            switch (a.value.constructorIndex) {
              case 0:
                var id = a.value.0;
                if (id == "true") {
                  while (m.attributes.length > 0) {
                    if (m.attributes.length <= 0) {
                      var ca = null;
                    }
                    ca = m.attributes.array[0];
                    0++;
                    if (ca.name == "class") {
                      if (ca.value.constructorIndex == 0) {
                        str = ca.value.0;
                        // split@7
                        if (str.split(" ").length <= 0) {
                          id = null;
                        }
                        id = str.split(" ").array[0];
                        // match@607
                        if (domkit.$DMLChecker.R_IDENT.match(id)) {
                          // __add__@21
                          // defineIdent@18067
                          this.defineIdent(c, "#" + id);
                          break;
                        }
                      }
                      // thrown@23
                      throw thrown(new domkit.Error@11104("Auto-id reference invalid class", a.pmin, a.pmax))
                    }
                  }
                }
                // __add__@21
                // defineIdent@18067
                this.defineIdent(c, "#" + id);
              case 1:
                // thrown@23
                throw thrown(new domkit.Error@11104("Not constant id is not allowed", a.pmin, a.pmax))
            }
            continue;
          }
          continue;
          // haxeToCss@18041
          var pname = this.checker.haxeToCss(a.name);
          // resolveProperty@18043
          var p = this.checker.resolveProperty(c, pname);
          if (p == null) {
            // getField@17931
            t = getField(this.checker, TInst(c.classDef, c.classDef.params), a.name, {e: null, line: 1, origin: this.filePath, pmax: a.pmax, pmin: a.pmin}, true);
            if (reg47 == null) {
              // thrown@23
              throw thrown(new domkit.Error@11104(c.name, a.pmin, a.pmax))
            }
            switch (a.value.constructorIndex) {
              case 0:
                var pt = this.checker.t_string;
              case 1:
                code = a.value.0;
                // typeCode@18059
                pt = this.typeCode(code, vpos, reg47);
                a["__expr"] = vpos["__expr"];
                pt = pt;
            }
            // unify@18060
            unify(this, pt, reg47, c, a.name, vpos);
            continue;
          }
          switch (a.value.constructorIndex) {
            case 0:
              str = a.value.0;
              // parseValue@12426
              // typeProperty@18064
              typeProperty(this, pname, a.vmin, a.pmax, new domkit.CssParser@2221().parseValue(str), c);
            case 1:
              code = a.value.0;
              // typeCode@18059
              t = this.typeCode(code, vpos, p.type);
              a["__expr"] = vpos["__expr"];
              // unify@18060
              unify(this, t, p.type, c, pname, vpos);
          }
        }
        if (m.condition != null) {
          var cond = m.condition;
          // typeCode@18059
          t = this.typeCode(cond.cond, cond, [unknown enum variant]);
          // unify@18060
          unify(this, t, [unknown enum variant], c, "if", cond);
        }
        if (prev == null) {
          // removeGlobal@17905
          this.checker.removeGlobal("__this__");
        } else {
          // setGlobal@17906
          this.checker.setGlobal("__this__", prev);
        }
        while (m.children.length > 0) {
          if (m.children.length <= 0) {
            c = null;
          }
          c = m.children.array[0];
          0++;
          // checkRec@18063
          this.checkRec(c, null);
        }
      case 1:
      case 2:
        var v = m.kind.0;
        // typeCode@18059
      case 3:
      case 4:
        cond = m.kind.0;
        // __add__@21
        // __add__@21
        // parseString@17967
        var expr = this.parser.parseString("for" + cond + "{}", this.filePath, m.pmin);
        // copy@539
        var prevLocals = this.checker.locals.copy();
        switch (expr.e.constructorIndex) {
          default:
            // thrown@23
            throw thrown(new domkit.Error@11104("Invalid for loop", m.pmin, m.pmax))
            v = expr.e.0;
            var it = expr.e.1;
            // typeExpr@17950
            // getIteratorType@17952
            var et = this.checker.getIteratorType(this.checker.typeExpr(it, [unknown enum variant]), it);
            // set@533
            this.checker.locals.set(v, et);
          case 27:
            it = expr.e.0;
            if (reg84.e.constructorIndex == 6) {
              if (reg84.e.0 == "in") {
                if (reg84.e.1.e.constructorIndex == 6) {
                  if (reg84.e.1.e.0 == "=>") {
                    if (reg84.e.1.e.1.e.constructorIndex == 1) {
                      if (reg84.e.1.e.2.e.constructorIndex == 1) {
                      }
                    }
                  }
                }
              }
            }
            if (reg84.e.1.e.1.e.0 == null) {
              // thrown@23
              throw thrown(new domkit.Error@11104("Invalid for loop", m.pmin, m.pmax))
            }
            // typeExpr@17950
            // getKeyIteratorTypes@17953
            // set@533
            this.checker.locals.set(reg84.e.1.e.1.e.0, this.checker.getKeyIteratorTypes(this.checker.typeExpr(reg84.e.2, [unknown enum variant]), reg84.e.2).key);
            // set@533
            this.checker.locals.set(reg84.e.1.e.2.e.0, this.checker.getKeyIteratorTypes(this.checker.typeExpr(reg84.e.2, [unknown enum variant]), reg84.e.2).value);
        }
        while (m.children.length > 0) {
          if (m.children.length <= 0) {
            c = null;
          }
          c = m.children.array[0];
          0++;
          // checkRec@18063
          this.checkRec(c, null);
        }
        this.checker.locals = prevLocals;
        m["__expr"] = expr;
    }
  }

  function typeProperty(pmin: <none>, pmax: Int, value: Int, comp: other, _: other) {
    // alloc_array@333
    // <none>@334
    var pl = <none>(alloc_array([missing expr], 0));
    if (comp != null) {
      // resolveProperty@18043
      var p = this.checker.resolveProperty(comp, pname);
      if (p == null) {
        // thrown@23
        throw thrown(new domkit.Error@11104(comp.name, pmin, pmax))
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = p;
      // <none>@334
      pl = <none>(alloc_array([missing expr], 1));
    } else {
      // get@532
      pl = this.checker.properties.get(pname);
      if (pl == null) {
        // thrown@23
        throw thrown(new domkit.Error@11104("Unknown property ", reg7, reg19))
      }
    }
    var err = null;
    while (pl.length > 0) {
      if (pl.length <= 0) {
        p = null;
      }
      p = pl.array[0];
      0++;
      // checkParser@18066
      var msg = this.checkParser(p, p.parser, value);
      if (msg == null) {
        return;
      }
      if (err != null) {
      }
      if (msg.length > err.length) {
        err = msg;
      }
    }
    // thrown@23
    throw thrown(new domkit.Error@11104(err, reg22, reg24))
  }

  function haxeToCss(_: <none>): <none> {
    // charAt@2
    // toLowerCase@1
    // substr@8
    // closure : <none>@18089
    // map@615
    // __add__@21
    return name.charAt(0).toLowerCase() + new EReg@256("[A-Z]", "g").map(name.substr(1, null), (r: EReg) -> {
      // matched@608
      // toLowerCase@1
      // __add__@21
      return "-" + r.matched(0).toLowerCase();
    });
  }

  function checkParser(parser: other, value: other, _: other): <none> {
    switch (parser.constructorIndex) {
      case 0:
        return null;
        var name = parser.0;
        var err = null;
        while (this.parsers.length > 0) {
          if (this.parsers.length <= 0) {
            parser = null;
          }
          parser = this.parsers.array[0];
          0++;
          // __add__@21
          // field@15987
          var f = field(parser, "parse" + name);
          if (f != null) {
            try {
              // alloc_array@333
              alloc_array([missing expr], 1)[0] = value;
              // <none>@334
              // alloc@626
              // callMethod@16370
              return null;
            }
            // caught@2493
            // isOfType@387
            if (isOfType(caught(callMethod(parser, f, alloc(<none>(alloc_array([missing expr], 1)), true))).__exceptionMessage(), domkit.$InvalidProperty)) {
              var e = caught(callMethod(parser, f, alloc(<none>(alloc_array([missing expr], 1)), true))).__exceptionMessage();
              if (err != null) {
              }
              if (e.message != null) {
                if (err.length > e.message.length) {
                  if (e.message != null) {
                  }
                  // valueStr@12464
                  // __add__@21
                  // __add__@21
                  // __add__@21
                  // __add__@21
                  err = "Invalid property " + valueStr(value) + " (should be " + name + ")";
                }
              }
            }
            throw callMethod(parser, f, alloc(<none>(alloc_array([missing expr], 1)), true))
          }
        }
        if (err != null) {
          return err;
        }
        return "Could not find matching parser";
        var t = parser.0;
        var def = parser.1;
        if (value.constructorIndex == 0) {
          var n = value.0;
          if (n == def) {
            return null;
          }
          // checkParser@18066
          return this.checkParser(p, t, value);
        }
        // checkParser@18066
        return this.checkParser(p, t, value);
        e = parser.0;
        if (value.constructorIndex == 0) {
          var i = value.0;
          while (e.constructors.length > 0) {
            if (e.constructors.length <= 0) {
              var c = null;
            }
            c = e.constructors.array[0];
            0++;
            if (c.args != null) {
            }
            if (c.args.length == 0) {
              // haxeToCss@18065
              if (this.haxeToCss(c.name) == i) {
                return null;
              }
            }
          }
        }
        // valueStr@12464
        // __add__@21
        // alloc_array@333
        // <none>@334
        while (e.constructors.length > 0) {
          if (e.constructors.length <= 0) {
            c = null;
          }
          c = e.constructors.array[0];
          0++;
          if (c.args != null) {
          }
          if (c.args.length == 0) {
            // haxeToCss@18065
            // push@64
          }
        }
        // join@61
        // __add__@21
        return valueStr(value) + " should be " + <none>(alloc_array([missing expr], 0)).join("|");
    }
    return null;
  }

  function defineIdent(cl: other, _: <none>) {
    // get@532
    var comps = this.definedIdents.get(cl);
    if (comps == null) {
      // alloc_array@333
      // <none>@334
      comps = <none>(alloc_array([missing expr], 0));
      // set@533
      this.definedIdents.set(cl, comps);
    }
    // indexOf@75
    if (0 > comps.indexOf(c, null)) {
      // push@64
    }
  }

  function checkCSS(_: hl.types.ArrayObj) {
    while (rules.length > 0) {
      if (rules.length <= 0) {
        var r = null;
      }
      r = rules.array[0];
      0++;
      var comp = {r: null};
      while (r.classes.length > 0) {
        if (r.classes.length <= 0) {
          var c = null;
        }
        c = r.classes.array[0];
        0++;
        if (c.component == null) {
          if (c.id != 0) {
            // toString@18093
            // __add__@21
            // get@532
            var comps = this.definedIdents.get("#" + toString(c.id));
            if (comps != null) {
            }
            if (comps.length > 1) {
              comp = null;
            }
            if (comps.length <= 0) {
            }
            if (comp.r != null) {
            }
            if (comp.r == comps.array[0]) {
              comp.r = comps.array[0];
            }
            comp = null;
          }
          comp = null;
        }
        // get@532
        comp = this.checker.components.get(c.component.name);
        if (comp.r != null) {
        }
        if (comp.r == comp) {
          comp.r = comp;
        }
        comp = null;
        if (comp == null) {
          break;
        }
      }
      while (r.style.length > 0) {
        if (r.style.length <= 0) {
          var s = null;
        }
        s = r.style.array[0];
        0++;
        var value = s.value;
        if (s.value.constructorIndex == 9) {
          if (s.value.0 == "important") {
            var val = s.value.1;
            value = val;
          }
        }
        if (comp != null) {
        }
        // typeProperty@18064
        typeProperty(this, s.p.name, s.pmin, s.pmax, value, null);
      }
    }
  }
}

static function <none>(r: EReg): <none> {
  // matched@608
  // toLowerCase@1
  // __add__@21
  return "-" + r.matched(0).toLowerCase();
}

