// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.format.$JsonPrinter extends hl.Class {

  dynamic function __constructor__(space: Function, _: <none>) {
    this.depth = 0;
    this.stack = new haxe.ds.ObjectMap@347();
    this.replacer = replacer;
    this.indent = space;
    if (space != null) {
    }
    this.pretty = false;
    this.nind = 0;
    this.buf = new StringBuf@3665();
  }

  dynamic function print(replacer: Function, space: <none>): <none> {
    var printer = new haxe.format.JsonPrinter@24662(replacer, space);
    // write@30866
    printer.write("", o);
    // toString@380
    return printer.buf.toString();
  }
}

class haxe.format.JsonPrinter {
  var buf: StringBuf;
  var replacer: Function;
  var indent: <none>;
  var pretty: Bool;
  var nind: Int;
  var stack: haxe.ds.ObjectMap;
  var depth: Int;

  static function __constructor__(replacer: haxe.format.JsonPrinter, space: Function, _: <none>) {
    this.depth = 0;
    this.stack = new haxe.ds.ObjectMap@347();
    this.replacer = replacer;
    this.indent = space;
    if (space != null) {
    }
    this.pretty = false;
    this.nind = 0;
    this.buf = new StringBuf@3665();
  }

  static function print(o: Dynamic, replacer: Function, space: <none>): <none> {
    var printer = new haxe.format.JsonPrinter@24662(replacer, space);
    // write@30866
    printer.write("", o);
    // toString@380
    return printer.buf.toString();
  }

  function write(v: Dynamic, _: Dynamic) {
    if (this.replacer != null) {
      v = this.replacer(k, v);
    }
    // typeof@15985
    switch (typeof(v).constructorIndex) {
      case 0:
        // add@377
        this.buf.add("null");
      case 1:
        // string@388
        // add@377
        this.buf.add(string(v));
      case 3:
        // math_isfinite@623
        if (math_isfinite(v)) {
          // string@388
        }
        // add@377
        this.buf.add("null");
      case 4:
        if (v) {
        }
        // add@377
        this.buf.add("false");
      case 5:
        // fields@15986
        // fieldsString@30868
        this.fieldsString(v, fields(v));
      case 6:
        // add@377
        this.buf.add(""<fun>"");
      case 7:
        var c = typeof(v).0;
        if (c == $String) {
          // quote@30869
          this.quote(v);
        } else {
          if (c == hl.types.$ArrayBase) {
            v = v;
            // addChar@379
            this.buf.addChar(91);
            // get_length@552
            var len = v.get_length();
            var last = len - 1;
            while (len > 0) {
              var i = 0;
              i++;
              if (i > 0) {
                // addChar@379
                this.buf.addChar(44);
              }
              this.nind++;
              this.nind = this.nind;
              if (this.pretty) {
                // addChar@379
                this.buf.addChar(10);
              }
              if (this.pretty) {
                // lpad@2504
                // add@377
                this.buf.add(lpad("", this.indent, this.nind * this.indent.length));
              }
              // write@30866
              this.write(i, v.array(i));
              if (i == last) {
                this.nind--;
                this.nind = this.nind;
                if (this.pretty) {
                  // addChar@379
                  this.buf.addChar(10);
                }
                if (this.pretty) {
                  // lpad@2504
                  // add@377
                  this.buf.add(lpad("", this.indent, this.nind * this.indent.length));
                }
              }
            }
            // addChar@379
            this.buf.addChar(93);
          } else {
            if (c == haxe.ds.$StringMap) {
              v = v;
              this.depth++;
              this.depth = this.depth;
              if (this.depth > 10) {
                // exists@2569
                if (this.stack.exists(v)) {
                  // thrown@23
                  throw thrown("Cannot stringify circular structure")
                }
                // set@2567
                this.stack.set(v, true);
              }
              var o = new dynobj@10325();
              // keys@536
              k = v.keys();
              while (k.hasNext()) {
                k = k.next();
                // get@532
                // setField@15989
                setField(o, k, v.get(k));
              }
              // fields@15986
              // fieldsString@30868
              this.fieldsString(o, fields(o));
              if (this.depth > 10) {
                // remove@2570
              }
              this.depth--;
              this.depth = this.depth;
            } else {
              if (c == $Date) {
                v = v;
                // toString@427
                // quote@30869
                this.quote(v.toString());
              } else {
                // classString@30867
                this.classString(v);
              }
            }
          }
        }
      case 8:
        // enumIndex@16379
        i = enumIndex(v);
        // string@388
        // add@377
        this.buf.add(string(i));
      case 9:
        // add@377
        this.buf.add(""???"");
    }
  }

  function classString(_: Dynamic) {
    // getClass@15771
    // getInstanceFields@16373
    // fieldsString@30868
    this.fieldsString(v, getInstanceFields(getClass(v)));
  }

  function fieldsString(fields: Dynamic, _: hl.types.ArrayObj) {
    this.depth++;
    this.depth = this.depth;
    if (this.depth > 10) {
      // exists@2569
      if (this.stack.exists(v)) {
        // thrown@23
        throw thrown("Cannot stringify circular structure")
      }
      // set@2567
      this.stack.set(v, true);
    }
    // addChar@379
    this.buf.addChar(123);
    var len = fields.length;
    var empty = true;
    while (len > 0) {
      var i = 0;
      i++;
      if (fields.length <= i) {
        var f = null;
      }
      f = fields.array[i];
      // field@15987
      var value = field(v, f);
      if ([missing expr] == 10) {
        continue;
      }
      if (empty) {
        this.nind++;
        this.nind = this.nind;
        empty = false;
      }
      // addChar@379
      this.buf.addChar(44);
      if (this.pretty) {
        // addChar@379
        this.buf.addChar(10);
      }
      if (this.pretty) {
        // lpad@2504
        // add@377
        this.buf.add(lpad("", this.indent, this.nind * this.indent.length));
      }
      // quote@30869
      this.quote(f);
      // addChar@379
      this.buf.addChar(58);
      if (this.pretty) {
        // addChar@379
        this.buf.addChar(32);
      }
      // write@30866
      this.write(f, value);
    }
    if (!empty) {
      this.nind--;
      this.nind = this.nind;
      if (this.pretty) {
        // addChar@379
        this.buf.addChar(10);
      }
      if (this.pretty) {
        // lpad@2504
        // add@377
        this.buf.add(lpad("", this.indent, this.nind * this.indent.length));
      }
    }
    // addChar@379
    this.buf.addChar(125);
    if (this.depth > 10) {
      // remove@2570
    }
    this.depth--;
    this.depth = this.depth;
  }

  function quote(_: <none>) {
    // addChar@379
    this.buf.addChar(34);
    var i = 0;
    var length = s.length;
    var prev = -1;
    while (length > i) {
      reg8++;
      switch (i << 1) {
        default:
          if (0 <= prev) {
            if (55296 <= i << 1) {
              if (i << 1 <= 57343) {
                // addChar@379
                this.buf.addChar(prev - 55296 << 10 || i << 1 - 56320 + 65536);
                prev = -1;
              }
            }
            // addChar@379
            this.buf.addChar(9633);
            prev = i << 1;
          }
          if (55296 <= prev) {
            if (prev <= 57343) {
              prev = prev;
            }
          }
          // addChar@379
          this.buf.addChar(prev);
        case 8:
          // add@377
          this.buf.add("\b");
        case 9:
          // add@377
          this.buf.add("\t");
        case 10:
          // add@377
          this.buf.add("\n");
        case 12:
          // add@377
          this.buf.add("\f");
        case 13:
          // add@377
          this.buf.add("\r");
        case 34:
          // add@377
          this.buf.add("\"");
        case 92:
          // add@377
          this.buf.add("\\");
      }
    }
    if (0 <= prev) {
      // addChar@379
      this.buf.addChar(9633);
    }
    // addChar@379
    this.buf.addChar(34);
  }
}

