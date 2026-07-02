// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.$AttributeValue extends hl.Enum {

  dynamic function Code(): other {
    return Code(reg0);
  }

  dynamic function RawValue(): other {
    return RawValue(reg0);
  }
}

class domkit.$MarkupKind extends hl.Enum {

  dynamic function Node(): other {
    return Node(reg0);
  }

  dynamic function Text(): other {
    return Text(reg0);
  }

  dynamic function CodeBlock(): other {
    return CodeBlock(reg0);
  }

  dynamic function Macro(): other {
    return Macro(reg0);
  }

  dynamic function For(): other {
    return For(reg0);
  }
}

class domkit.$MarkupParser extends hl.Class {
  var escapes: haxe.ds.StringMap;

  dynamic function __constructor__() {
    this.allowRawText = false;
  }

  dynamic function markupToStringRec(buf: StringBuf, tabs: <none>) {
    if (buf == null) {
      buf = new StringBuf@3665();
    }
    switch (m.kind.constructorIndex) {
      case 0:
        if (m.kind.0 == null) {
          var first = true;
          while (m.children.length > 0) {
            if (m.children.length <= 0) {
              var c = null;
            }
            c = m.children.array[0];
            0++;
            if (first) {
              first = false;
            }
            // add@377
            buf.add("

");
            // markupToStringRec@18084
            markupToStringRec(c, buf, tabs);
          }
        } else {
          var name = m.kind.0;
          // add@377
          buf.add("<");
          // add@377
          buf.add(name);
          if (m.arguments != null) {
            if (m.arguments.length > 0) {
              // add@377
              buf.add("(");
              while (m.arguments.length > 0) {
                if (m.arguments.length <= 0) {
                }
                0++;
                if (true) {
                }
                // add@377
                buf.add(",");
                switch (m.arguments.array[0].value.constructorIndex) {
                  case 0:
                    // __add__@21
                    // __add__@21
                    // add@377
                    buf.add(""" + m.arguments.array[0].value.0 + """);
                  case 1:
                    // codeToString@18082
                    // add@377
                    buf.add(codeToString(m.arguments.array[0].value.0));
                }
              }
              // add@377
              buf.add(")");
            }
          }
          if (m.parent != null) {
            // add@377
            buf.add(":");
            // add@377
            buf.add(m.parent.name);
            if (m.parent.arguments != null) {
              if (m.parent.arguments.length > 0) {
                // add@377
                buf.add("(");
                while (m.parent.arguments.length > 0) {
                  if (m.parent.arguments.length <= 0) {
                  }
                  0++;
                  if (true) {
                  }
                  // add@377
                  buf.add(",");
                  switch (m.parent.arguments.array[0].value.constructorIndex) {
                    case 0:
                      // __add__@21
                      // __add__@21
                      // add@377
                      buf.add(""" + m.parent.arguments.array[0].value.0 + """);
                    case 1:
                      // codeToString@18082
                      // add@377
                      buf.add(codeToString(m.parent.arguments.array[0].value.0));
                  }
                }
                // add@377
                buf.add(")");
              }
            }
          }
          if (m.attributes != null) {
            while (m.attributes.length > 0) {
              if (m.attributes.length <= 0) {
                var a = null;
              }
              a = m.attributes.array[0];
              0++;
              // add@377
              buf.add(" ");
              // add@377
              buf.add(a.name);
              // type_enum_eq@16377
              if (type_enum_eq(a.value, RawValue("true"))) {
                continue;
              }
              // add@377
              buf.add("=");
              switch (a.value.constructorIndex) {
                case 0:
                  var v = a.value.0;
                  // __add__@21
                  // __add__@21
                  // add@377
                  buf.add(""" + v + """);
                case 1:
                  v = a.value.0;
                  // codeToString@18082
                  // __add__@21
                  // __add__@21
                  // add@377
                  buf.add("{" + codeToString(v) + "}");
              }
            }
          }
          if (m.condition != null) {
            // add@377
            buf.add(" if");
            // codeToString@18082
            // add@377
            buf.add(codeToString(m.condition.cond));
          }
          if (m.children != null) {
          }
          if (m.children.length > 0) {
            // add@377
            buf.add(">
");
            var prev = tabs;
            // __add__@21
            tabs = prev + "	";
            while (m.children.length > 0) {
              if (m.children.length <= 0) {
                c = null;
              }
              c = m.children.array[0];
              0++;
              // add@377
              buf.add(tabs);
              // markupToStringRec@18084
              markupToStringRec(c, buf, tabs);
              // add@377
              buf.add("
");
            }
            // split@7
            var part = if (name.split(":").length <= 0) {
              null;
            } else {
              name.split(":").array[0];
            };
            // __add__@21
            // __add__@21
            // __add__@21
            // __add__@21
            // add@377
            buf.add("" + prev + "</" + part + ">");
          } else {
            // add@377
            buf.add("/>");
          }
        }
      case 1:
        var text = m.kind.0;
        // htmlEscape@16268
        // add@377
        buf.add(htmlEscape(text, null));
      case 2:
        v = m.kind.0;
        // add@377
        buf.add(v);
      case 3:
        var id = m.kind.0;
        // __add__@21
        // add@377
        buf.add("@" + id);
        if (m.arguments != null) {
          // add@377
          buf.add("(");
          first = true;
          while (m.arguments.length > 0) {
            if (m.arguments.length <= 0) {
              a = null;
            }
            a = m.arguments.array[0];
            0++;
            if (first) {
              first = false;
            }
            // add@377
            buf.add(",");
            switch (a.value.constructorIndex) {
              case 0:
                v = a.value.0;
                // __add__@21
                // __add__@21
                // add@377
                buf.add(""" + v + """);
              case 1:
                v = a.value.0;
                // codeToString@18082
                // add@377
                buf.add(codeToString(v));
            }
          }
          // add@377
          buf.add(")");
        }
      case 4:
        var cond = m.kind.0;
        // add@377
        buf.add("for");
        // codeToString@18082
        // add@377
        buf.add(codeToString(cond));
        // __add__@21
        tabs = tabs + "	";
        while (m.children.length > 0) {
          if (m.children.length <= 0) {
            c = null;
          }
          c = m.children.array[0];
          0++;
          // __add__@21
          // add@377
          buf.add("
" + tabs);
          // markupToStringRec@18084
          markupToStringRec(c, buf, tabs);
        }
    }
  }

  dynamic function isValidChar(): Bool {
    if (97 <= c) {
    }
    if (c > 122) {
      if (65 <= c) {
      }
      if (c > 90) {
        if (48 <= c) {
        }
        if (c > 57) {
          if (c != 46) {
            if (c != 95) {
            }
          }
        }
      }
    }
    if (c != 45) {
    }
    return true;
  }

  dynamic function markupToString(): <none> {
    var buf = new StringBuf@3665();
    // markupToStringRec@18084
    markupToStringRec(m, buf, "");
    // toString@380
    return buf.toString();
  }

  dynamic function codeToString(): <none> {
    return v;
  }
}

// <failed to decompile class domkit.MarkupParser>

static function <none>(_: other) {
  if (reg0.3.length <= 0) {
  }
  // toString@380
  var fullText = reg0.3.array[0].toString();
  // trim@15799
  var text = trim(fullText);
  if (text.length == 0) {
    return;
  }
  if (reg0.1.length <= 0) {
    // __expand@332
    reg0.1.__expand(0);
  }
  // indexOf@5
  reg0.1.bytes[0 << 2] = reg0.1.bytes[0 << 2] + fullText.indexOf(text, null);
  // match@607
  if (reg0.6.match(text)) {
    // matched@608
    if (reg0.6.matched(1) == "for") {
      // matchedRight@610
      var cond = reg0.6.matchedRight();
      var isBlock = false;
      // endsWith@16270
      if (endsWith(cond, "{")) {
        isBlock = true;
        // substr@8
        cond = cond.substr(0, -1);
      }
      if (reg0.1.length <= 0) {
      }
      // parseCode@18079
      new dynobj@10325()["kind"] = For(reg0.5.parseCode(cond, reg0.1.bytes[0 << 2] + 3));
      if (reg0.1.length <= 0) {
      }
      new dynobj@10325()["pmin"] = reg0.1.bytes[0 << 2];
      if (reg0.1.length <= 0) {
      }
      new dynobj@10325()["pmax"] = reg0.1.bytes[0 << 2] + text.length;
      // alloc_array@333
      // <none>@334
      new dynobj@10325()["children"] = <none>(alloc_array([missing expr], 0));
      var obj = new dynobj@10325();
      obj.pmin = obj.pmin + reg0.5.filePos;
      obj.pmax = obj.pmax + reg0.5.filePos;
      if (reg0.4.length <= 0) {
      }
      if (reg0.4.array[0] != null) {
        if (reg0.4.length <= 0) {
        }
        // push@64
        if (reg0.4.length <= 0) {
        }
        if (!reg0.4.array[0].isBlock) {
          if (reg0.4.length <= 0) {
          }
          if (reg0.4.length <= 0) {
            // __expand@84
            reg0.4.__expand(0);
          }
          reg0.4.array[0] = reg0.4.array[0].prevLoop;
        }
      } else {
        // push@64
        if (reg0.2.length <= 0) {
          // __expand@332
          reg0.2.__expand(0);
        }
        reg0.2.bytes[0 << 2]++;
        reg0.2.bytes[0 << 2] = reg0.2.bytes[0 << 2];
      }
      if (reg0.4.length <= 0) {
      }
      if (reg0.4.length <= 0) {
        // __expand@84
        reg0.4.__expand(0);
      }
      reg0.4.array[0] = {isBlock: isBlock, obj: obj, prevLoop: reg0.4.array[0]};
      return;
    }
  } else {
    if (text == "}") {
      if (reg0.4.length <= 0) {
      }
      if (reg0.4.array[0] != null) {
        if (reg0.4.length <= 0) {
        }
        if (reg0.4.array[0].isBlock) {
          if (reg0.4.length <= 0) {
          }
          if (reg0.4.length <= 0) {
            // __expand@84
            reg0.4.__expand(0);
          }
          reg0.4.array[0] = reg0.4.array[0].prevLoop;
          return;
        }
      }
    }
  }
  if (!reg0.5.allowRawText) {
    if (reg0.1.length <= 0) {
    }
    if (reg0.1.length <= 0) {
    }
    // error@18077
    return;
  }
  new dynobj@10325()["kind"] = Text(text);
  if (reg0.1.length <= 0) {
  }
  new dynobj@10325()["pmin"] = reg0.1.bytes[0 << 2];
  if (reg0.1.length <= 0) {
  }
  new dynobj@10325()["pmax"] = reg0.1.bytes[0 << 2] + text.length;
  // alloc_array@333
  // <none>@334
  new dynobj@10325()["children"] = <none>(alloc_array([missing expr], 0));
  new dynobj@10325().pmin = new dynobj@10325().pmin + reg0.5.filePos;
  new dynobj@10325().pmax = new dynobj@10325().pmax + reg0.5.filePos;
  if (reg0.4.length <= 0) {
  }
  if (reg0.4.array[0] != null) {
    if (reg0.4.length <= 0) {
    }
    // push@64
    if (reg0.4.length <= 0) {
    }
    if (!reg0.4.array[0].isBlock) {
      if (reg0.4.length <= 0) {
      }
      if (reg0.4.length <= 0) {
        // __expand@84
        reg0.4.__expand(0);
      }
      reg0.4.array[0] = reg0.4.array[0].prevLoop;
    }
  } else {
    // push@64
    if (reg0.2.length <= 0) {
      // __expand@332
      reg0.2.__expand(0);
    }
    reg0.2.bytes[0 << 2]++;
    reg0.2.bytes[0 << 2] = reg0.2.bytes[0 << 2];
  }
}

static function <none>(): haxe.ds.StringMap {
  var h = new haxe.ds.StringMap@137();
  // set@533
  h.set("lt", "<");
  // set@533
  h.set("gt", ">");
  // set@533
  h.set("amp", "&");
  // set@533
  h.set("quot", """);
  // set@533
  h.set("apos", "'");
  return h;
}

