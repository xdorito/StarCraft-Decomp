// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe._Unserializer.$DefaultResolver extends hl.Class {

  dynamic function __constructor__() {}
}

class haxe.$Unserializer extends hl.Class {
  var DEFAULT_RESOLVER: other;
  var BASE64: <none>;
  var CODES: hl.types.ArrayBytes_Int;

  dynamic function __constructor__(_: <none>) {
    this.buf = buf;
    this.length = this.buf.length;
    this.pos = 0;
    this.scache = new hl.types.ArrayObj@45();
    this.cache = new hl.types.ArrayDyn@122();
    var r = haxe.$Unserializer.DEFAULT_RESOLVER;
    if (r == null) {
      r = new haxe._Unserializer.DefaultResolver@10565();
      haxe.$Unserializer.DEFAULT_RESOLVER = r;
    }
    this.resolver = r;
  }

  dynamic function run(): Dynamic {
    // unserialize@16339
    return new haxe.Unserializer@10568(v).unserialize();
  }

  dynamic function initCodes(): hl.types.ArrayBytes_Int {
    var codes = new hl.types.ArrayBytes_Int@28();
    while (haxe.$Unserializer.BASE64.length > 0) {
      var i = 0;
      i++;
      if (codes.length <= i << 1) {
        // __expand@332
        codes.__expand(i << 1);
      }
      codes.bytes[i << 1 << 2] = i;
    }
    return codes;
  }
}

class haxe._Unserializer.DefaultResolver {

  static function __constructor__(_: haxe._Unserializer.DefaultResolver) {}

  function resolveClass(_: <none>): hl.Class {
    // resolveClass@16335
    return resolveClass(name);
  }

  function resolveEnum(_: <none>): hl.BaseType {
    // resolveEnum@16336
    return resolveEnum(name);
  }
}

class haxe.Unserializer {
  var buf: <none>;
  var pos: Int;
  var length: Int;
  var cache: hl.types.ArrayDyn;
  var scache: hl.types.ArrayObj;
  var resolver: other;
  static var DEFAULT_RESOLVER: other;
  static var BASE64: <none>;
  static var CODES: hl.types.ArrayBytes_Int;

  static function __constructor__(buf: haxe.Unserializer, _: <none>) {
    this.buf = buf;
    this.length = this.buf.length;
    this.pos = 0;
    this.scache = new hl.types.ArrayObj@45();
    this.cache = new hl.types.ArrayDyn@122();
    var r = haxe.$Unserializer.DEFAULT_RESOLVER;
    if (r == null) {
      r = new haxe._Unserializer.DefaultResolver@10565();
      haxe.$Unserializer.DEFAULT_RESOLVER = r;
    }
    this.resolver = r;
  }

  static function run(v: <none>): Dynamic {
    // unserialize@16339
    return new haxe.Unserializer@10568(v).unserialize();
  }

  static function initCodes(): hl.types.ArrayBytes_Int {
    var codes = new hl.types.ArrayBytes_Int@28();
    while (haxe.$Unserializer.BASE64.length > 0) {
      var i = 0;
      i++;
      if (codes.length <= i << 1) {
        // __expand@332
        codes.__expand(i << 1);
      }
      codes.bytes[i << 1 << 2] = i;
    }
    return codes;
  }

  function readDigits(): Int {
    var k = 0;
    var s = false;
    var fpos = this.pos;
    while (true) {
      if (this.pos << 1 == 0) {
        break;
      }
      if (this.pos << 1 == 45) {
        if (this.pos != fpos) {
          break;
        }
        s = true;
        this.pos++;
        this.pos = this.pos;
        continue;
      }
      if (48 <= this.pos << 1) {
      }
      if (this.pos << 1 > 57) {
        break;
      }
      k = k * 10 + this.pos << 1 - 48;
      this.pos++;
      this.pos = this.pos;
    }
    if (s) {
      k = k * -1;
    }
    return k;
  }

  function readDigits64(): other {
    var k = 0;
    var s = false;
    var fpos = this.pos;
    while (true) {
      if (this.pos << 1 == 0) {
        break;
      }
      if (this.pos << 1 == 45) {
        if (this.pos != fpos) {
          break;
        }
        s = true;
        this.pos++;
        this.pos = this.pos;
        continue;
      }
      if (48 <= this.pos << 1) {
      }
      if (this.pos << 1 > 57) {
        break;
      }
      k = k * 10 + this.pos << 1 - 48;
      this.pos++;
      this.pos = this.pos;
    }
    if (s) {
      k = k * -1;
    }
    return k;
  }

  function readFloat(): Float {
    var p1 = this.pos;
    while (true) {
      if (this.pos << 1 == 0) {
        break;
      }
      if (43 <= this.pos << 1) {
      }
      if (58 <= this.pos << 1) {
        if (this.pos << 1 != 101) {
        }
      }
      if (this.pos << 1 == 69) {
        this.pos++;
        this.pos = this.pos;
      }
      break;
    }
    // substr@8
    // parseFloat@390
    return parseFloat(this.buf.substr(p1, this.pos - p1));
  }

  function unserializeObject(_: Dynamic) {
    while (true) {
      if (this.length <= this.pos) {
        // thrown@23
        throw thrown("Invalid object")
      }
      if (this.pos << 1 == 103) {
        break;
      }
      // unserialize@16339
      var k = this.unserialize();
      // isOfType@387
      if (!isOfType(k, $String)) {
        // thrown@23
        throw thrown("Invalid object key")
      }
      // unserialize@16339
      var v = this.unserialize();
      // setField@15989
      setField(o, k, v);
    }
    this.pos++;
    this.pos = this.pos;
  }

  function unserializeEnum(tag: hl.BaseType, _: <none>): Dynamic {
    reg4++;
    this.pos = reg4;
    if (this.pos << 1 != 58) {
      // thrown@23
      throw thrown("Invalid enum format")
    }
    // readDigits@16340
    var nargs = this.readDigits();
    if (nargs == 0) {
      // createEnum@16345
      return createEnum(edecl, tag, null);
    }
    var args = new hl.types.ArrayDyn@122();
    while (nargs > 0) {
      reg8--;
      // unserialize@16339
      // push@559
    }
    // createEnum@16345
    return createEnum(edecl, tag, args);
  }

  function unserialize(): Dynamic {
    reg2++;
    this.pos = reg2;
    switch (this.pos << 1) {
      case 65:
        // unserialize@16339
        var name = this.unserialize();
        var cl = this.resolver.resolveClass(name);
        if (cl == null) {
          // __add__@21
          // thrown@23
          throw thrown("Class not found " + name)
        }
        return cl;
        // unserialize@16339
        name = this.unserialize();
        var e = this.resolver.resolveEnum(name);
        if (e == null) {
          // __add__@21
          // thrown@23
          throw thrown("Enum not found " + name)
        }
        return e;
        // unserialize@16339
        name = this.unserialize();
        cl = this.resolver.resolveClass(name);
        if (cl == null) {
          // __add__@21
          // thrown@23
          throw thrown("Class not found " + name)
        }
        // createEmptyInstance@16346
        var o = createEmptyInstance(cl);
        // push@559
        reg7++;
        this.pos = reg7;
        if (this.pos << 1 != 103) {
          // thrown@23
          throw thrown("Invalid custom data")
        }
        return o;
        // readDigits64@16341
        return this.readDigits64();
        var h = new haxe.ds.ObjectMap@347();
        // push@559
        var buf = this.buf;
        while (true) {
          if (this.pos << 1 == 104) {
            break;
          }
          // unserialize@16339
          var s = this.unserialize();
          // unserialize@16339
          // set@2567
          h.set(s, this.unserialize());
        }
        this.pos++;
        this.pos = this.pos;
        return h;
        // readDigits@16340
        var n = this.readDigits();
        if (0 <= n) {
        }
        if (this.scache.length <= n) {
          // thrown@23
          throw thrown("Invalid string reference")
        }
        if (this.scache.length <= n) {
        }
        return this.scache.array[n];
        buf = this.buf;
        var a = new hl.types.ArrayDyn@122();
        // push@559
        while (true) {
          if (this.pos << 1 == 104) {
            this.pos++;
            this.pos = this.pos;
            break;
          }
          if (this.pos << 1 == 117) {
            this.pos++;
            this.pos = this.pos;
            // readDigits@16340
            n = this.readDigits();
            // get_length@552
            a.allowReinterpret(a.get_length() + n - 1, null);
          }
          // unserialize@16339
          // push@559
        }
        return a;
        h = new haxe.ds.StringMap@137();
        // push@559
        buf = this.buf;
        while (true) {
          if (this.pos << 1 == 104) {
            break;
          }
          // unserialize@16339
          s = this.unserialize();
          // unserialize@16339
          // set@533
          h.set(s, this.unserialize());
        }
        this.pos++;
        this.pos = this.pos;
        return h;
        // unserialize@16339
        name = this.unserialize();
        cl = this.resolver.resolveClass(name);
        if (cl == null) {
          // __add__@21
          // thrown@23
          throw thrown("Class not found " + name)
        }
        // createEmptyInstance@16346
        o = createEmptyInstance(cl);
        // push@559
        // unserializeObject@16343
        this.unserializeObject(o);
        return o;
        // readFloat@16342
        return this.readFloat();
        return false;
        // readDigits@16340
        return this.readDigits();
        // unserialize@16339
        name = this.unserialize();
        var edecl = this.resolver.resolveEnum(name);
        if (edecl == null) {
          // __add__@21
          // thrown@23
          throw thrown("Enum not found " + name)
        }
        this.pos++;
        this.pos = this.pos;
        // readDigits@16340
        var index = this.readDigits();
        // getEnumConstructs@16347
        var tag = if (getEnumConstructs(edecl).length <= index) {
          null;
        } else {
          getEnumConstructs(edecl).array[index];
        };
        if (tag == null) {
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Unknown enum index " + name + "@" + index)
        }
        // unserializeEnum@16344
        e = this.unserializeEnum(edecl, tag);
        // push@559
        return e;
        return $Math.NaN;
        var l = new haxe.ds.List@325();
        // push@559
        buf = this.buf;
        while (true) {
          if (this.pos << 1 == 104) {
            break;
          }
          // unserialize@16339
          // add@3043
          l.add(this.unserialize());
        }
        this.pos++;
        this.pos = this.pos;
        return l;
        return $Math.NEGATIVE_INFINITY;
        return null;
        o = new dynobj@10325();
        // push@559
        // unserializeObject@16343
        this.unserializeObject(o);
        return o;
        return $Math.POSITIVE_INFINITY;
        h = new haxe.ds.IntMap@344();
        // push@559
        buf = this.buf;
        reg7++;
        this.pos = reg7;
        while (this.pos << 1 == 58) {
          // readDigits@16340
          var i = this.readDigits();
          // unserialize@16339
          // set@2579
          h.set(i, this.unserialize());
          reg26++;
          this.pos = reg26;
          var c = this.pos << 1;
        }
        if (c != 104) {
          // thrown@23
          throw thrown("Invalid IntMap format")
        }
        return h;
        // readDigits@16340
        n = this.readDigits();
        if (0 <= n) {
          // get_length@552
        }
        if (this.cache.get_length() <= n) {
          // thrown@23
          throw thrown("Invalid reference")
        }
        return this.cache.array(n);
        // readDigits@16340
        var len = this.readDigits();
        buf = this.buf;
        reg17++;
        this.pos = reg17;
        if (this.pos << 1 == 58) {
        }
        if (len > this.length - this.pos) {
          // thrown@23
          throw thrown("Invalid bytes length")
        }
        var codes = haxe.$Unserializer.CODES;
        if (codes == null) {
          codes = initCodes();
          haxe.$Unserializer.CODES = codes;
        }
        i = this.pos;
        var rest = len && 3;
        if (2 <= rest) {
        }
        var size = len >> 2 * 3 + 0;
        var max = i + len - rest;
        // alloc@350
        var bytes = alloc(size);
        var bpos = 0;
        while (max > i) {
          reg41++;
          if (codes.length <= i << 1) {
            var c1 = 0;
          }
          c1 = codes.bytes[c1 << 2];
          reg44++;
          if (codes.length <= reg41 << 1) {
            var c2 = 0;
          }
          c2 = codes.bytes[c2 << 2];
          reg47++;
          // set@352
          bytes.set(bpos, c1 << 2 || c2 >> 4);
          reg47++;
          if (codes.length <= reg44 << 1) {
            var c3 = 0;
          }
          c3 = codes.bytes[c3 << 2];
          reg49++;
          // set@352
          bytes.set(reg47, c2 << 4 || c3 >> 2);
          reg49++;
          if (codes.length <= reg47 << 1) {
            var c4 = 0;
          }
          c4 = codes.bytes[c4 << 2];
          reg52++;
          // set@352
          bytes.set(reg49, c3 << 6 || c4);
        }
        if (2 <= rest) {
          reg41++;
          c1 = if (codes.length <= reg49 << 1) {
            0;
          } else {
            codes.bytes[c1 << 2];
          };
          reg44++;
          c2 = if (codes.length <= reg41 << 1) {
            0;
          } else {
            codes.bytes[c2 << 2];
          };
          reg47++;
          // set@352
          bytes.set(reg52, c1 << 2 || c2 >> 4);
          if (rest == 3) {
            reg47++;
            c3 = if (codes.length <= reg44 << 1) {
              0;
            } else {
              codes.bytes[c3 << 2];
            };
            reg49++;
            // set@352
            bytes.set(reg47, c2 << 4 || c3 >> 2);
          }
        }
        this.pos = this.pos + len;
        // push@559
        return bytes;
        return true;
        if (48 <= this.pos << 1) {
          if (this.pos << 1 <= 57) {
          }
        }
        if (false) {
          if (48 <= this.pos + 1 << 1) {
          }
        }
        if (false) {
          if (this.pos + 1 << 1 <= 57) {
          }
        }
        if (false) {
          if (48 <= this.pos + 2 << 1) {
          }
        }
        if (false) {
          if (this.pos + 2 << 1 <= 57) {
          }
        }
        if (false) {
          if (48 <= this.pos + 3 << 1) {
          }
        }
        if (false) {
          if (this.pos + 3 << 1 <= 57) {
          }
        }
        if (false) {
          if (this.pos + 4 << 1 == 45) {
          }
        }
        if (false) {
          // substr@8
          // fromString@432
          var d = fromString(this.buf.substr(this.pos, 19));
          this.pos = this.pos + 19;
        } else {
          // readFloat@16342
          // fromTime@431
          d = fromTime(this.readFloat());
        }
        // push@559
        return d;
        // unserialize@16339
        name = this.unserialize();
        edecl = this.resolver.resolveEnum(name);
        if (edecl == null) {
          // __add__@21
          // thrown@23
          throw thrown("Enum not found " + name)
        }
        // unserialize@16339
        // unserializeEnum@16344
        e = this.unserializeEnum(edecl, this.unserialize());
        // push@559
        return e;
        // unserialize@16339
        // thrown@23
        throw thrown(this.unserialize())
        // readDigits@16340
        len = this.readDigits();
        reg17++;
        this.pos = reg17;
        if (this.pos << 1 == 58) {
        }
        if (len > this.length - this.pos) {
          // thrown@23
          throw thrown("Invalid string length")
        }
        // substr@8
        s = this.buf.substr(this.pos, len);
        this.pos = this.pos + len;
        // url_decode@348
        return this.unserialize();
        return 0;
    }
    this.pos--;
    s = new String@13(this.pos);
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // thrown@23
    throw thrown("Invalid char " + s + " at position " + this.pos)
  }
}

