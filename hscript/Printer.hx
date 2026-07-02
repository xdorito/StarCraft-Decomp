// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hscript.$Printer extends hl.Class {

  dynamic function errorToString(): <none> {
    switch (e.e.constructorIndex) {
      case 0:
        var c = e.e.0;
        if (c == 0) {
        } else {
          // fromCharCode@15
        }
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        var message = "Invalid character: '" + fromCharCode(c) + "' (" + c + ")";
      case 1:
        var s = e.e.0;
        // __add__@21
        // __add__@21
        message = "Unexpected token: "" + s + """;
      case 2:
        message = "Unterminated string";
      case 3:
        message = "Unterminated comment";
      case 4:
        var str = e.e.0;
        // __add__@21
        // __add__@21
        message = "Invalid preprocessor (" + str + ")";
      case 5:
        var v = e.e.0;
        // __add__@21
        message = "Unknown variable: " + v;
      case 6:
        v = e.e.0;
        // __add__@21
        message = "Invalid iterator: " + v;
      case 7:
        var op = e.e.0;
        // __add__@21
        message = "Invalid operator: " + op;
      case 8:
        var f = e.e.0;
        // __add__@21
        message = "Invalid access to field " + f;
      case 9:
        var msg = e.e.0;
        message = msg;
    }
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    return e.origin + ":" + e.line + ": " + message;
  }

  dynamic function toString(): <none> {
    // exprToString@35993
    return new hscript.Printer@30169().exprToString(e);
  }

  dynamic function __constructor__() {}
}

class hscript.Printer {
  var buf: StringBuf;
  var tabs: <none>;

  static function errorToString(e: hscript.Error): <none> {
    switch (e.e.constructorIndex) {
      case 0:
        var c = e.e.0;
        if (c == 0) {
        } else {
          // fromCharCode@15
        }
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        var message = "Invalid character: '" + fromCharCode(c) + "' (" + c + ")";
      case 1:
        var s = e.e.0;
        // __add__@21
        // __add__@21
        message = "Unexpected token: "" + s + """;
      case 2:
        message = "Unterminated string";
      case 3:
        message = "Unterminated comment";
      case 4:
        var str = e.e.0;
        // __add__@21
        // __add__@21
        message = "Invalid preprocessor (" + str + ")";
      case 5:
        var v = e.e.0;
        // __add__@21
        message = "Unknown variable: " + v;
      case 6:
        v = e.e.0;
        // __add__@21
        message = "Invalid iterator: " + v;
      case 7:
        var op = e.e.0;
        // __add__@21
        message = "Invalid operator: " + op;
      case 8:
        var f = e.e.0;
        // __add__@21
        message = "Invalid access to field " + f;
      case 9:
        var msg = e.e.0;
        message = msg;
    }
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    return e.origin + ":" + e.line + ": " + message;
  }

  static function toString(e: other): <none> {
    // exprToString@35993
    return new hscript.Printer@30169().exprToString(e);
  }

  static function __constructor__(_: hscript.Printer) {}

  function exprToString(_: other): <none> {
    this.buf = new StringBuf@3665();
    this.tabs = "";
    // expr@35999
    this.expr(e);
    // toString@380
    return this.buf.toString();
  }

  function typeToString(_: other): <none> {
    this.buf = new StringBuf@3665();
    this.tabs = "";
    // type@35996
    this.type(t);
    // toString@380
    return this.buf.toString();
  }

  function add(_: Dynamic) {
    // add@377
    this.buf.add(s);
  }

  function type(_: other) {
    switch (t.constructorIndex) {
      case 0:
        var path = t.0;
        var params = t.1;
        // join@61
        // add@377
        this.buf.add(path.join("."));
        if (params != null) {
          // add@377
          this.buf.add("<");
          var first = true;
          while (params.length > 0) {
            if (params.length <= 0) {
              var p = null;
            }
            p = params.array[0];
            0++;
            if (first) {
              first = false;
            }
            // add@377
            this.buf.add(", ");
            // type@35996
            this.type(p);
          }
          // add@377
          this.buf.add(">");
        }
      case 1:
        var args = t.0;
        var ret = t.1;
        // closure : <none>@36001
        if ((a: other) -> {
          if (a.constructorIndex == 5) {
          }
          return false;
        } == null) {
        } else {
          // closure : <none>@36002
        }
        // exists@15955
        if (exists(args, (a: other) -> {
          if (a.constructorIndex == 5) {
          }
          return false;
        }.<none>)) {
          // add@377
          this.buf.add("(");
          while (args.length > 0) {
            if (args.length <= 0) {
              var a = null;
            }
            a = args.array[0];
            0++;
            if (a.constructorIndex == 5) {
              // type@35996
              this.type(a);
            }
            // type@35996
            this.type(CTNamed("_", a));
          }
          // add@377
          this.buf.add(")->");
          // type@35996
          this.type(ret);
        } else {
          args = args;
          ret = ret;
          if (args.length == 0) {
            // add@377
            this.buf.add("Void -> ");
          } else {
            while (args.length > 0) {
              if (args.length <= 0) {
                a = null;
              }
              a = args.array[0];
              0++;
              // type@35996
              this.type(a);
              // add@377
              this.buf.add(" -> ");
            }
          }
          // type@35996
          this.type(ret);
        }
      case 2:
        var fields = t.0;
        // add@377
        this.buf.add("{");
        first = true;
        while (fields.length > 0) {
          if (fields.length <= 0) {
            var f = null;
          }
          f = fields.array[0];
          0++;
          if (first) {
            first = false;
            // add@377
            this.buf.add(" ");
          }
          // add@377
          this.buf.add(", ");
          // __add__@21
          // add@377
          this.buf.add(f.name + " : ");
          // type@35996
          this.type(f.t);
        }
        if (first) {
        }
        // add@377
        this.buf.add(" }");
      case 3:
        t = t.0;
        // add@377
        this.buf.add("(");
        // type@35996
        this.type(t);
        // add@377
        this.buf.add(")");
      case 4:
        t = t.0;
        // add@377
        this.buf.add("?");
        // type@35996
        this.type(t);
      case 5:
        var name = t.0;
        t = t.1;
        // add@377
        this.buf.add(name);
        // add@377
        this.buf.add(":");
        // type@35996
        this.type(t);
      case 6:
        var e = t.0;
        // expr@35999
        this.expr(e);
    }
  }

  function addType(_: other) {
    if (t != null) {
      // add@377
      this.buf.add(" : ");
      // type@35996
      this.type(t);
    }
  }

  function addConst(_: other) {
    switch (c.constructorIndex) {
      case 0:
        var i = c.0;
        // add@377
        this.buf.add(i);
      case 1:
        var f = c.0;
        // add@377
        this.buf.add(f);
      case 2:
        var s = c.0;
        // add@377
        this.buf.add(""");
        // split@7
        // join@61
        // split@7
        // join@61
        // split@7
        // join@61
        // split@7
        // join@61
        // add@377
        this.buf.add(s.split(""").join("\"").split("
").join("\n").split("").join("\r").split("	").join("\t"));
        // add@377
        this.buf.add(""");
    }
  }

  function expr(_: other) {
    if (e == null) {
      // add@377
      this.buf.add("??NULL??");
      return;
    }
    switch (e.e.constructorIndex) {
      case 0:
        var c = e.e.0;
        // addConst@35998
        this.addConst(c);
      case 1:
        var v = e.e.0;
        // add@377
        this.buf.add(v);
      case 2:
        var n = e.e.0;
        var t = e.e.1;
        e = e.e.2;
        // __add__@21
        // add@377
        this.buf.add("var " + n);
        // addType@35997
        this.addType(t);
        if (e != null) {
          // add@377
          this.buf.add(" = ");
          // expr@35999
          this.expr(e);
        }
      case 3:
        e = e.e.0;
        // add@377
        this.buf.add("(");
        // expr@35999
        this.expr(e);
        // add@377
        this.buf.add(")");
      case 4:
        var el = e.e.0;
        if (el.length == 0) {
          // add@377
          this.buf.add("{}");
        } else {
          // __add__@21
          this.tabs = this.tabs + "	";
          // add@377
          this.buf.add("{
");
          while (el.length > 0) {
            if (el.length <= 0) {
              e = null;
            }
            e = el.array[0];
            0++;
            // add@377
            this.buf.add(this.tabs);
            // expr@35999
            this.expr(e);
            // add@377
            this.buf.add(";
");
          }
          // substr@8
          this.tabs = this.tabs.substr(1, null);
          // add@377
          this.buf.add("}");
        }
      case 5:
        e = e.e.0;
        var f = e.e.1;
        // expr@35999
        this.expr(e);
        // __add__@21
        // add@377
        this.buf.add("." + f);
      case 6:
        var op = e.e.0;
        var e1 = e.e.1;
        var e2 = e.e.2;
        // expr@35999
        this.expr(e1);
        // __add__@21
        // __add__@21
        // add@377
        this.buf.add(" " + op + " ");
        // expr@35999
        this.expr(e2);
      case 7:
        op = e.e.0;
        var pre = e.e.1;
        e = e.e.2;
        if (pre) {
          // add@377
          this.buf.add(op);
          // expr@35999
          this.expr(e);
        } else {
          // expr@35999
          this.expr(e);
          // add@377
          this.buf.add(op);
        }
      case 8:
        e = e.e.0;
        var args = e.e.1;
        if (e == null) {
          // expr@35999
          this.expr(e);
        } else {
          switch (e.e.constructorIndex) {
            default:
              // add@377
              this.buf.add("(");
              // expr@35999
              this.expr(e);
              // add@377
              this.buf.add(")");
            case 0:
              // expr@35999
              this.expr(e);
            case 1:
              // expr@35999
              this.expr(e);
            case 5:
              // expr@35999
              this.expr(e);
          }
        }
        // add@377
        this.buf.add("(");
        var first = true;
        while (args.length > 0) {
          if (args.length <= 0) {
            var a = null;
          }
          a = args.array[0];
          0++;
          if (first) {
            first = false;
          }
          // add@377
          this.buf.add(", ");
          // expr@35999
          this.expr(a);
        }
        // add@377
        this.buf.add(")");
      case 9:
        var cond = e.e.0;
        e1 = e.e.1;
        e2 = e.e.2;
        // add@377
        this.buf.add("if( ");
        // expr@35999
        this.expr(cond);
        // add@377
        this.buf.add(" ) ");
        // expr@35999
        this.expr(e1);
        if (e2 != null) {
          // add@377
          this.buf.add(" else ");
          // expr@35999
          this.expr(e2);
        }
      case 10:
        cond = e.e.0;
        e = e.e.1;
        // add@377
        this.buf.add("while( ");
        // expr@35999
        this.expr(cond);
        // add@377
        this.buf.add(" ) ");
        // expr@35999
        this.expr(e);
      case 11:
        v = e.e.0;
        var it = e.e.1;
        e = e.e.2;
        // __add__@21
        // __add__@21
        // add@377
        this.buf.add("for( " + v + " in ");
        // expr@35999
        this.expr(it);
        // add@377
        this.buf.add(" ) ");
        // expr@35999
        this.expr(e);
      case 12:
        // add@377
        this.buf.add("break");
      case 13:
        // add@377
        this.buf.add("continue");
      case 14:
        var params = e.e.0;
        e = e.e.1;
        var name = e.e.2;
        var ret = e.e.3;
        // add@377
        this.buf.add("function");
        if (name != null) {
          // __add__@21
          // add@377
          this.buf.add(" " + name);
        }
        // add@377
        this.buf.add("(");
        first = true;
        while (params.length > 0) {
          if (params.length <= 0) {
            a = null;
          }
          a = params.array[0];
          0++;
          if (first) {
            first = false;
          }
          // add@377
          this.buf.add(", ");
          if (a.opt) {
            // add@377
            this.buf.add("?");
          }
          // add@377
          this.buf.add(a.name);
          // addType@35997
          this.addType(a.t);
        }
        // add@377
        this.buf.add(")");
        // addType@35997
        this.addType(ret);
        // add@377
        this.buf.add(" ");
        // expr@35999
        this.expr(e);
      case 15:
        e = e.e.0;
        // add@377
        this.buf.add("return");
        if (e != null) {
          // add@377
          this.buf.add(" ");
          // expr@35999
          this.expr(e);
        }
      case 16:
        e = e.e.0;
        var index = e.e.1;
        // expr@35999
        this.expr(e);
        // add@377
        this.buf.add("[");
        // expr@35999
        this.expr(index);
        // add@377
        this.buf.add("]");
      case 17:
        el = e.e.0;
        // add@377
        this.buf.add("[");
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
          this.buf.add(", ");
          // expr@35999
          this.expr(e);
        }
        // add@377
        this.buf.add("]");
      case 18:
        var cl = e.e.0;
        args = e.e.1;
        var targs = e.e.2;
        // __add__@21
        // add@377
        this.buf.add("new " + cl);
        if (targs != null) {
          // add@377
          this.buf.add("<");
          first = true;
          while (targs.length > 0) {
            if (targs.length <= 0) {
              t = null;
            }
            t = targs.array[0];
            0++;
            if (first) {
              first = false;
            }
            // add@377
            this.buf.add(",");
            // addType@35997
            this.addType(t);
          }
          // add@377
          this.buf.add(">");
        }
        first = true;
        while (args.length > 0) {
          if (args.length <= 0) {
            e = null;
          }
          e = args.array[0];
          0++;
          if (first) {
            first = false;
          }
          // add@377
          this.buf.add(", ");
          // expr@35999
          this.expr(e);
        }
        // add@377
        this.buf.add(")");
      case 19:
        e = e.e.0;
        // add@377
        this.buf.add("throw ");
        // expr@35999
        this.expr(e);
      case 20:
        e = e.e.0;
        v = e.e.1;
        t = e.e.2;
        var ecatch = e.e.3;
        // add@377
        this.buf.add("try ");
        // expr@35999
        this.expr(e);
        // __add__@21
        // add@377
        this.buf.add(" catch( " + v);
        // addType@35997
        this.addType(t);
        // add@377
        this.buf.add(") ");
        // expr@35999
        this.expr(ecatch);
      case 21:
        var fl = e.e.0;
        if (fl.length == 0) {
          // add@377
          this.buf.add("{}");
        } else {
          // __add__@21
          this.tabs = this.tabs + "	";
          // add@377
          this.buf.add("{
");
          while (fl.length > 0) {
            if (fl.length <= 0) {
              f = null;
            }
            f = fl.array[0];
            0++;
            // add@377
            this.buf.add(this.tabs);
            // __add__@21
            // add@377
            this.buf.add(f.name + " : ");
            // expr@35999
            this.expr(f.e);
            // add@377
            this.buf.add(",
");
          }
          // substr@8
          this.tabs = this.tabs.substr(1, null);
          // add@377
          this.buf.add("}");
        }
      case 22:
        c = e.e.0;
        e1 = e.e.1;
        e2 = e.e.2;
        // expr@35999
        this.expr(c);
        // add@377
        this.buf.add(" ? ");
        // expr@35999
        this.expr(e1);
        // add@377
        this.buf.add(" : ");
        // expr@35999
        this.expr(e2);
      case 23:
        e = e.e.0;
        var cases = e.e.1;
        var def = e.e.2;
        // add@377
        this.buf.add("switch( ");
        // expr@35999
        this.expr(e);
        // add@377
        this.buf.add(") {");
        while (cases.length > 0) {
          if (cases.length <= 0) {
            c = null;
          }
          c = cases.array[0];
          0++;
          // add@377
          this.buf.add("case ");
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
            this.buf.add(", ");
            // expr@35999
            this.expr(v);
          }
          // add@377
          this.buf.add(": ");
          // expr@35999
          this.expr(c.expr);
          // add@377
          this.buf.add(";
");
        }
        if (def != null) {
          // add@377
          this.buf.add("default: ");
          // expr@35999
          this.expr(def);
          // add@377
          this.buf.add(";
");
        }
        // add@377
        this.buf.add("}");
      case 24:
        cond = e.e.0;
        e = e.e.1;
        // add@377
        this.buf.add("do ");
        // expr@35999
        this.expr(e);
        // add@377
        this.buf.add(" while ( ");
        // expr@35999
        this.expr(cond);
        // add@377
        this.buf.add(" )");
      case 25:
        name = e.e.0;
        args = e.e.1;
        e = e.e.2;
        // add@377
        this.buf.add("@");
        // add@377
        this.buf.add(name);
        if (args != null) {
          if (args.length > 0) {
            // add@377
            this.buf.add("(");
            first = true;
            while (args.length > 0) {
              if (args.length <= 0) {
                a = null;
              }
              a = args.array[0];
              0++;
              if (first) {
                first = false;
              }
              // add@377
              this.buf.add(", ");
              // expr@35999
              this.expr(e);
            }
            // add@377
            this.buf.add(")");
          }
        }
        // add@377
        this.buf.add(" ");
        // expr@35999
        this.expr(e);
      case 26:
        e = e.e.0;
        t = e.e.1;
        // add@377
        this.buf.add("(");
        // expr@35999
        this.expr(e);
        // add@377
        this.buf.add(" : ");
        // addType@35997
        this.addType(t);
        // add@377
        this.buf.add(")");
      case 27:
        it = e.e.0;
        e = e.e.1;
        // add@377
        this.buf.add("for( ");
        // expr@35999
        this.expr(it);
        // add@377
        this.buf.add(" ) ");
        // expr@35999
        this.expr(e);
      case 28:
        e = e.e.0;
        t = e.e.1;
        if (t == null) {
          // add@377
          this.buf.add("cast ");
          // expr@35999
          this.expr(e);
        } else {
          // add@377
          this.buf.add("cast(");
          // expr@35999
          this.expr(e);
          // add@377
          this.buf.add(",");
          // addType@35997
          this.addType(t);
          // add@377
          this.buf.add(")");
        }
    }
  }
}

static function <none>(a: other): Bool {
  if (a.constructorIndex == 5) {
  }
  return false;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

