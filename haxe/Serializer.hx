// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.$Serializer extends hl.Class {
  var USE_CACHE: Bool;
  var USE_ENUM_INDEX: Bool;
  var BASE64: <none>;
  var BASE64_CODES: hl.types.ArrayObj;

  dynamic function run(): <none> {
    var s = new haxe.Serializer@10563();
    // serialize@16328
    s.serialize(v);
    // toString@16324
    return s.toString();
  }

  dynamic function __constructor__() {
    this.buf = new StringBuf@3665();
    this.cache = new hl.types.ArrayDyn@122();
    this.useCache = haxe.$Serializer.USE_CACHE;
    this.useEnumIndex = haxe.$Serializer.USE_ENUM_INDEX;
    this.shash = new haxe.ds.StringMap@137();
    this.scount = 0;
  }
}

class haxe.Serializer {
  var buf: StringBuf;
  var cache: hl.types.ArrayDyn;
  var shash: haxe.ds.StringMap;
  var scount: Int;
  var useCache: Bool;
  var useEnumIndex: Bool;
  static var USE_CACHE: Bool;
  static var USE_ENUM_INDEX: Bool;
  static var BASE64: <none>;
  static var BASE64_CODES: hl.types.ArrayObj;

  static function run(v: Dynamic): <none> {
    var s = new haxe.Serializer@10563();
    // serialize@16328
    s.serialize(v);
    // toString@16324
    return s.toString();
  }

  static function __constructor__(_: haxe.Serializer) {
    this.buf = new StringBuf@3665();
    this.cache = new hl.types.ArrayDyn@122();
    this.useCache = haxe.$Serializer.USE_CACHE;
    this.useEnumIndex = haxe.$Serializer.USE_ENUM_INDEX;
    this.shash = new haxe.ds.StringMap@137();
    this.scount = 0;
  }

  function toString(): <none> {
    // toString@380
    return this.buf.toString();
  }

  function serializeString(_: <none>) {
    // get@532
    var x = this.shash.get(s);
    if (x != null) {
      // add@377
      this.buf.add("R");
      // add@377
      this.buf.add(x);
      return;
    }
    reg10++;
    this.scount = reg10;
    // set@533
    this.shash.set(s, this.scount);
    // add@377
    this.buf.add("y");
    // url_encode@347
  }

  function serializeRef(_: Dynamic): Bool {
    // get_length@552
    while (this.cache.get_length() > 0) {
      var i = 0;
      i++;
      if (this.cache.array(i) == v) {
        // add@377
        this.buf.add("r");
        // add@377
        this.buf.add(i);
        return true;
      }
    }
    // push@559
    return false;
  }

  function serializeFields(_: Dynamic) {
    // fields@15986
    while (fields(v).length > 0) {
      if (fields(v).length <= 0) {
        var f = null;
      }
      f = fields(v).array[0];
      0++;
      // serializeString@16325
      this.serializeString(f);
      // field@15987
      // serialize@16328
      this.serialize(field(v, f));
    }
    // add@377
    this.buf.add("g");
  }

  function serialize(_: Dynamic) {
    // typeof@15985
    switch (typeof(v).constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Cannot serialize " + string(v))
        // add@377
        this.buf.add("n");
      case 1:
        v = v;
        if (v == 0) {
          // add@377
          this.buf.add("z");
          return;
        }
        // add@377
        this.buf.add("i");
        // add@377
        this.buf.add(v);
      case 2:
        v = v;
        // add@377
        this.buf.add("I");
        // string@388
        // add@377
        this.buf.add(string(v));
      case 3:
        v = v;
        // math_isnan@622
        if (math_isnan(v)) {
          // add@377
          this.buf.add("k");
        } else {
          // math_isfinite@623
          if (!math_isfinite(v)) {
          }
          // add@377
          this.buf.add("p");
          // add@377
          this.buf.add("d");
          // add@377
          this.buf.add(v);
        }
      case 4:
        if (v) {
        }
        // add@377
        this.buf.add("f");
      case 5:
        // isOfType@387
        if (isOfType(v, hl.BaseType)) {
          // getClassName@15770
          var className = getClassName(v);
          // add@377
          this.buf.add("A");
          // serializeString@16325
          this.serializeString(className);
        } else {
          // isOfType@387
          if (isOfType(v, hl.BaseType)) {
            // add@377
            this.buf.add("B");
            // getEnumName@16366
            // serializeString@16325
            this.serializeString(getEnumName(v));
          } else {
            if (this.useCache) {
              // serializeRef@16326
              if (this.serializeRef(v)) {
                return;
              }
            }
            // add@377
            this.buf.add("o");
            this.serializeFields(v);
          }
        }
      case 6:
        // thrown@23
        throw thrown("Cannot serialize function")
        var c = typeof(v).0;
        if (hl.types.$ArrayBase != c) {
        }
        if ($Date != c) {
        }
        if ($String != c) {
        }
        if (haxe.ds.$IntMap != c) {
        }
        if (haxe.ds.$List != c) {
        }
        if (haxe.ds.$ObjectMap != c) {
        }
        if (haxe.ds.$StringMap != c) {
        }
        if (haxe.io.$Bytes != c) {
          if (this.useCache) {
            // serializeRef@16326
          }
          if (!this.serializeRef(v)) {
            if (v["hxSerialize"] != null) {
              // add@377
              this.buf.add("C");
              // getClassName@15770
              // serializeString@16325
              this.serializeString(getClassName(c));
              // add@377
              this.buf.add("g");
            } else {
              // add@377
              this.buf.add("c");
              // getClassName@15770
              // serializeString@16325
              this.serializeString(getClassName(c));
              this.serializeFields(v);
            }
          }
        } else {
          if (this.useCache) {
            // serializeRef@16326
          }
          if (!this.serializeRef(v)) {
            var ucount = 0;
            // add@377
            this.buf.add("a");
            v = v;
            // get_length@552
            var l = v.get_length();
            while (l > 0) {
              var i = 0;
              i++;
              if (v.array(i) == null) {
                ucount++;
              }
              if (ucount > 0) {
                if (ucount == 1) {
                  // add@377
                  this.buf.add("n");
                }
                // add@377
                this.buf.add("u");
                // add@377
                this.buf.add(ucount);
                ucount = 0;
              }
              // serialize@16328
              this.serialize(v.array(i));
            }
            if (ucount > 0) {
              if (ucount == 1) {
                // add@377
                this.buf.add("n");
              } else {
                // add@377
                this.buf.add("u");
                // add@377
                this.buf.add(ucount);
              }
            }
            // add@377
            this.buf.add("h");
          }
          if (this.useCache) {
            // serializeRef@16326
          }
          if (!this.serializeRef(v)) {
            var d = v;
            // add@377
            this.buf.add("v");
            // getTime@418
            // add@377
            this.buf.add(d.getTime());
          }
          // serializeString@16325
          this.serializeString(v);
          if (this.useCache) {
            // serializeRef@16326
          }
          if (!this.serializeRef(v)) {
            // add@377
            this.buf.add("q");
            v = v;
            // keys@2583
            var k = v.keys();
            while (k.hasNext()) {
              k = k.next();
              // add@377
              this.buf.add(":");
              // add@377
              this.buf.add(k);
              // get@2580
              // serialize@16328
              this.serialize(v.get(k));
            }
            // add@377
            this.buf.add("h");
          }
          if (this.useCache) {
            // serializeRef@16326
          }
          if (!this.serializeRef(v)) {
            // add@377
            this.buf.add("l");
            v = v;
            while (v.h != null) {
              i = v.h.item;
              // serialize@16328
              this.serialize(i);
            }
            // add@377
            this.buf.add("h");
          }
          if (this.useCache) {
            // serializeRef@16326
          }
          if (!this.serializeRef(v)) {
            // add@377
            this.buf.add("M");
            v = v;
            // keys@2571
            k = v.keys();
            while (k.hasNext()) {
              k = k.next();
              // serialize@16328
              this.serialize(k);
              // get@2568
              // serialize@16328
              this.serialize(v.get(k));
            }
            // add@377
            this.buf.add("h");
          }
          if (this.useCache) {
            // serializeRef@16326
          }
          if (!this.serializeRef(v)) {
            // add@377
            this.buf.add("b");
            v = v;
            // keys@536
            k = v.keys();
            while (k.hasNext()) {
              k = k.next();
              // serializeString@16325
              this.serializeString(k);
              // get@532
              // serialize@16328
              this.serialize(v.get(k));
            }
            // add@377
            this.buf.add("h");
          }
          if (this.useCache) {
            // serializeRef@16326
          }
          if (!this.serializeRef(v)) {
            v = v;
            // add@377
            this.buf.add("s");
            // math_ceil@621
            // add@377
            this.buf.add(math_ceil(v.length * 8 / 6));
            // add@377
            this.buf.add(":");
            i = 0;
            var max = v.length - 2;
            var b64 = haxe.$Serializer.BASE64_CODES;
            if (b64 == null) {
              // alloc_array@333
              // <none>@334
              if (haxe.$Serializer.BASE64.length > 0) {
                if (<none>(alloc_array([missing expr], 0)).length <= haxe.$Serializer.BASE64.length - 1) {
                  // __expand@84
                  <none>(alloc_array([missing expr], 0)).__expand(haxe.$Serializer.BASE64.length - 1);
                }
                <none>(alloc_array([missing expr], 0)).array[haxe.$Serializer.BASE64.length - 1] = null;
              }
              b64 = <none>(alloc_array([missing expr], 0));
              while (haxe.$Serializer.BASE64.length > 0) {
                i = 0;
                i++;
                // charCodeAt@3
                if (b64.length <= i) {
                  // __expand@84
                  b64.__expand(i);
                }
                b64.array[i] = haxe.$Serializer.BASE64.charCodeAt(i);
              }
              haxe.$Serializer.BASE64_CODES = b64;
            }
            while (max > i) {
              reg10++;
              // get@351
              var b1 = v.get(i);
              reg30++;
              // get@351
              var b2 = v.get(reg10);
              reg31++;
              // get@351
              var b3 = v.get(reg30);
              if (b64.length <= b1 >> 2) {
              }
              // addChar@379
              this.buf.addChar(b64.array[b1 >> 2]);
              if (b64.length <= b1 << 4 || b2 >> 4 && 63) {
              }
              // addChar@379
              this.buf.addChar(b64.array[b1 << 4 || b2 >> 4 && 63]);
              if (b64.length <= b2 << 2 || b3 >> 6 && 63) {
              }
              // addChar@379
              this.buf.addChar(b64.array[b2 << 2 || b3 >> 6 && 63]);
              if (b64.length <= b3 && 63) {
              }
              // addChar@379
              this.buf.addChar(b64.array[b3 && 63]);
            }
            if (reg31 == max) {
              reg10++;
              // get@351
              b1 = v.get(reg31);
              reg30++;
              // get@351
              b2 = v.get(reg10);
              if (b64.length <= b1 >> 2) {
              }
              // addChar@379
              this.buf.addChar(b64.array[b1 >> 2]);
              if (b64.length <= b1 << 4 || b2 >> 4 && 63) {
              }
              // addChar@379
              this.buf.addChar(b64.array[b1 << 4 || b2 >> 4 && 63]);
              if (b64.length <= b2 << 2 && 63) {
              }
              // addChar@379
              this.buf.addChar(b64.array[b2 << 2 && 63]);
            } else {
              if (reg30 == max + 1) {
                reg10++;
                // get@351
                b1 = v.get(reg30);
                if (b64.length <= b1 >> 2) {
                }
                // addChar@379
                this.buf.addChar(b64.array[b1 >> 2]);
                if (b64.length <= b1 << 4 && 63) {
                }
                // addChar@379
                this.buf.addChar(b64.array[b1 << 4 && 63]);
              }
            }
          }
        }
      case 8:
        var e = typeof(v).0;
        if (this.useCache) {
          // serializeRef@16326
          if (this.serializeRef(v)) {
            return;
          }
          // pop@558
        }
        if (this.useEnumIndex) {
        }
        // add@377
        this.buf.add("w");
        // getEnumName@16366
        // serializeString@16325
        this.serializeString(getEnumName(e));
        if (this.useEnumIndex) {
          // add@377
          this.buf.add(":");
          // enumIndex@16379
          // add@377
          this.buf.add(enumIndex(v));
        } else {
          // enumConstructor@16378
          // serializeString@16325
          this.serializeString(enumConstructor(v));
        }
        // add@377
        this.buf.add(":");
        // enumParameters@16381
        var arr = enumParameters(v);
        if (arr != null) {
          // get_length@552
          // add@377
          this.buf.add(arr.get_length());
          while (arr.get_length() > 0) {
            // get_length@552
            v = arr.array(0);
            0++;
            // serialize@16328
            this.serialize(v);
          }
        } else {
          // add@377
          this.buf.add("0");
        }
        if (this.useCache) {
          // push@559
        }
    }
  }

  function __string(): hl.Bytes {
    // toString@16324
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

