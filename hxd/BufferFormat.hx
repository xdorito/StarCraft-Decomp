// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.$BufferInput extends hl.Class {

  dynamic function __constructor__(type: <none>, precision: Int, _: other) {
    precision = if (precision == null) {
      0;
    } else {
      precision;
    };
    this.name = name;
    this.type = type;
    this.precision = precision;
  }
}

class hxd.$BufferFormat extends hl.Class {
  var _UID: Int;
  var COMPRESSED_CONFIG: hxd.BufferFormat;
  var XY_UV_RGBA: hxd.BufferFormat;
  var XY_UV: hxd.BufferFormat;
  var POS3D: hxd.BufferFormat;
  var POS3D_NORMAL: hxd.BufferFormat;
  var POS3D_UV: hxd.BufferFormat;
  var POS3D_NORMAL_UV: hxd.BufferFormat;
  var POS3D_NORMAL_UV_RGBA: hxd.BufferFormat;
  var VEC4_DATA: hxd.BufferFormat;
  var MAT4_DATA: hxd.BufferFormat;
  var MAT3x4_DATA: hxd.BufferFormat;
  var INDEX16: hxd.BufferFormat;
  var INDEX32: hxd.BufferFormat;
  var ALL_FORMATS: haxe.ds.StringMap;

  dynamic function get_INDEX32(): hxd.BufferFormat {
    if (hxd.$BufferFormat.INDEX32 == null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new hxd.BufferInput@16981("index", 1, 0);
      // <none>@334
      // make@2726
      hxd.$BufferFormat.INDEX32 = make(<none>(alloc_array([missing expr], 1)));
    }
    return hxd.$BufferFormat.INDEX32;
  }

  dynamic function get_POS3D_NORMAL_UV_RGBA(): hxd.BufferFormat {
    if (hxd.$BufferFormat.POS3D_NORMAL_UV_RGBA == null) {
      // append@2701
      hxd.$BufferFormat.POS3D_NORMAL_UV_RGBA = get_POS3D_NORMAL_UV().append("color", 4);
    }
    return hxd.$BufferFormat.POS3D_NORMAL_UV_RGBA;
  }

  dynamic function get_H2D(): hxd.BufferFormat {
    return get_XY_UV_RGBA();
  }

  dynamic function get_POS3D_UV(): hxd.BufferFormat {
    if (hxd.$BufferFormat.POS3D_UV == null) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = new hxd.BufferInput@16981("position", 3, 0);
      alloc_array([missing expr], 2)[1] = new hxd.BufferInput@16981("uv", 2, 0);
      // <none>@334
      // make@2726
      hxd.$BufferFormat.POS3D_UV = make(<none>(alloc_array([missing expr], 2)));
    }
    return hxd.$BufferFormat.POS3D_UV;
  }

  dynamic function get_COMPRESSED_CONFIG(): hxd.BufferFormat {
    if (hxd.$BufferFormat.COMPRESSED_CONFIG == null) {
      // alloc_array@333
      alloc_array([missing expr], 6)[0] = new hxd.BufferInput@16981("data", 4, 1);
      alloc_array([missing expr], 6)[1] = new hxd.BufferInput@16981("color", 4, 1);
      alloc_array([missing expr], 6)[2] = new hxd.BufferInput@16981("position", 2, 1);
      alloc_array([missing expr], 6)[3] = new hxd.BufferInput@16981("normal", 3, 3);
      alloc_array([missing expr], 6)[4] = new hxd.BufferInput@16981("uv", 2, 1);
      alloc_array([missing expr], 6)[5] = new hxd.BufferInput@16981("position", 3, 1);
      // <none>@334
      // make@2726
      hxd.$BufferFormat.COMPRESSED_CONFIG = make(<none>(alloc_array([missing expr], 6)));
      hxd.$BufferFormat.COMPRESSED_CONFIG.compressed = hxd.$BufferFormat.COMPRESSED_CONFIG;
    }
    return hxd.$BufferFormat.COMPRESSED_CONFIG;
  }

  dynamic function get_MAT3x4_DATA(): hxd.BufferFormat {
    if (hxd.$BufferFormat.MAT3x4_DATA == null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new hxd.BufferInput@16981("data", 12, 0);
      // <none>@334
      // make@2726
      hxd.$BufferFormat.MAT3x4_DATA = make(<none>(alloc_array([missing expr], 1)));
    }
    return hxd.$BufferFormat.MAT3x4_DATA;
  }

  dynamic function get_POS3D_NORMAL(): hxd.BufferFormat {
    if (hxd.$BufferFormat.POS3D_NORMAL == null) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = new hxd.BufferInput@16981("position", 3, 0);
      alloc_array([missing expr], 2)[1] = new hxd.BufferInput@16981("normal", 3, 0);
      // <none>@334
      // make@2726
      hxd.$BufferFormat.POS3D_NORMAL = make(<none>(alloc_array([missing expr], 2)));
    }
    return hxd.$BufferFormat.POS3D_NORMAL;
  }

  dynamic function float32to16(denormalsAreZero: other): Int {
    denormalsAreZero = if (denormalsAreZero == null) {
      false;
    } else {
      denormalsAreZero;
    };
    // floatToI32@16012
    var i = floatToI32(v);
    var sign = i && -2147483648 >> 16;
    var exp = i && 2139095040 >> 23;
    var bits = i && 8388607;
    if (exp > 112) {
      return sign || exp - 112 << 10 && 31744 || bits >> 13;
    }
    if (113 > exp) {
      if (exp > 101) {
        if (!denormalsAreZero) {
          return sign || 8384512 + bits >> 125 - exp + 1 >> 1;
        }
      }
    }
    if (exp > 143) {
      return sign || 32767;
    }
    return 0;
  }

  dynamic function get_POS3D_NORMAL_UV(): hxd.BufferFormat {
    if (hxd.$BufferFormat.POS3D_NORMAL_UV == null) {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = new hxd.BufferInput@16981("position", 3, 0);
      alloc_array([missing expr], 3)[1] = new hxd.BufferInput@16981("normal", 3, 0);
      alloc_array([missing expr], 3)[2] = new hxd.BufferInput@16981("uv", 2, 0);
      // <none>@334
      // make@2726
      hxd.$BufferFormat.POS3D_NORMAL_UV = make(<none>(alloc_array([missing expr], 3)));
    }
    return hxd.$BufferFormat.POS3D_NORMAL_UV;
  }

  dynamic function get_MAT4_DATA(): hxd.BufferFormat {
    if (hxd.$BufferFormat.MAT4_DATA == null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new hxd.BufferInput@16981("data", 16, 0);
      // <none>@334
      // make@2726
      hxd.$BufferFormat.MAT4_DATA = make(<none>(alloc_array([missing expr], 1)));
    }
    return hxd.$BufferFormat.MAT4_DATA;
  }

  dynamic function floatS8to32(): Float {
    if (v && 128 != 0) {
      return -1 * 127 - v && 127 / 128;
    }
    return v && 127 / 128;
  }

  dynamic function float32toS8(): Int {
    // math_floor@619
    var i = math_floor(v * 128);
    if (127 <= i) {
      return 127;
    }
    if (i <= -127) {
      return 128;
    }
    if (0 <= i) {
      return i;
    }
    return 127 + i || 128;
  }

  dynamic function get_XY_UV(): hxd.BufferFormat {
    if (hxd.$BufferFormat.XY_UV == null) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = new hxd.BufferInput@16981("position", 2, 0);
      alloc_array([missing expr], 2)[1] = new hxd.BufferInput@16981("uv", 2, 0);
      // <none>@334
      // make@2726
      hxd.$BufferFormat.XY_UV = make(<none>(alloc_array([missing expr], 2)));
    }
    return hxd.$BufferFormat.XY_UV;
  }

  dynamic function make(): hxd.BufferFormat {
    // alloc_array@333
    // <none>@334
    var names = <none>(alloc_array([missing expr], 0));
    while (inputs.length > 0) {
      if (inputs.length <= 0) {
        var b = null;
      }
      b = inputs.array[0];
      0++;
      // push@64
    }
    // join@61
    var key = names.join("|");
    // get@532
    var arr = hxd.$BufferFormat.ALL_FORMATS.get(key);
    if (arr == null) {
      // alloc_array@333
      // <none>@334
      arr = <none>(alloc_array([missing expr], 0));
      // set@533
      hxd.$BufferFormat.ALL_FORMATS.set(key, arr);
    }
    while (arr.length > 0) {
      if (arr.length <= 0) {
        var fmt = null;
      }
      fmt = arr.array[0];
      0++;
      var found = true;
      while (inputs.length > 0) {
        var i = 0;
        i++;
        if (inputs.length <= i) {
        }
        if (fmt.inputs.length <= i) {
        }
        if (inputs.array[i].type == fmt.inputs.array[i].type) {
          if (inputs.array[i].name == fmt.inputs.array[i].name) {
          }
        }
        if (inputs.array[i].precision != fmt.inputs.array[i].precision) {
          found = false;
          break;
        }
      }
      if (found) {
        return fmt;
      }
    }
    fmt = new hxd.BufferFormat@292(inputs);
    // push@64
    return fmt;
  }

  dynamic function float32toU8(): Int {
    return 0;
    return 255;
    // math_floor@619
    return math_floor(v * 256);
  }

  dynamic function float16to32(): Float {
    var sign = v && 32768 << 16;
    var bits = v && 1023 << 13;
    var exp = v && 31744 >> 10;
    if (exp != 0) {
      // i32ToFloat@22700
      return i32ToFloat(sign || exp + 112 << 23 || bits);
    }
    if (bits == 0) {
      return 0;
    }
    // floatToI32@16012
    var bitcount = floatToI32(bits) >> 23;
    // i32ToFloat@22700
    return i32ToFloat(sign || bitcount - 37 << 23 || bits << 150 - bitcount && 8380416);
  }

  dynamic function get_INDEX16(): hxd.BufferFormat {
    if (hxd.$BufferFormat.INDEX16 == null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new hxd.BufferInput@16981("index", 1, 1);
      // <none>@334
      // make@2726
      hxd.$BufferFormat.INDEX16 = make(<none>(alloc_array([missing expr], 1)));
      hxd.$BufferFormat.INDEX16.strideBytes = 2;
    }
    return hxd.$BufferFormat.INDEX16;
  }

  dynamic function fromID(): hxd.BufferFormat {
    // iterator@537
    var fl = hxd.$BufferFormat.ALL_FORMATS.iterator();
    while (fl.hasNext()) {
      fl = fl.next();
      while (fl.length > 0) {
        if (fl.length <= 0) {
          var f = null;
        }
        f = fl.array[0];
        0++;
        if (f.uid == uid) {
          return f;
        }
      }
    }
    return null;
  }

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    reg4++;
    hxd.$BufferFormat._UID = reg4;
    this.uid = hxd.$BufferFormat._UID;
    this.strideBytes = 0;
    this.stride = 0;
    // copy@78
    this.inputs = inputs.copy();
    this.hasLowPrecision = false;
    while (inputs.length > 0) {
      if (inputs.length <= 0) {
        var i = null;
      }
      i = inputs.array[0];
      0++;
      if (i.type == 9) {
      }
      this.stride = this.stride + i.type;
      if (i.type == 9) {
      }
      if (hxd._BufferFormat.$Precision_Impl_.SIZES.length <= i.precision) {
      }
      this.strideBytes = this.strideBytes + i.type * hxd._BufferFormat.$Precision_Impl_.SIZES.bytes[0 << 2];
      if (this.strideBytes && 3 != 0) {
        this.strideBytes = this.strideBytes + 4 - this.strideBytes && 3;
      }
      if (i.precision != 0) {
        this.hasLowPrecision = true;
      }
    }
  }

  dynamic function floatU8to32(): Float {
    return v && 255 / 255;
  }

  dynamic function get_VEC4_DATA(): hxd.BufferFormat {
    if (hxd.$BufferFormat.VEC4_DATA == null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new hxd.BufferInput@16981("data", 4, 0);
      // <none>@334
      // make@2726
      hxd.$BufferFormat.VEC4_DATA = make(<none>(alloc_array([missing expr], 1)));
    }
    return hxd.$BufferFormat.VEC4_DATA;
  }

  dynamic function get_POS3D(): hxd.BufferFormat {
    if (hxd.$BufferFormat.POS3D == null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new hxd.BufferInput@16981("position", 3, 0);
      // <none>@334
      // make@2726
      hxd.$BufferFormat.POS3D = make(<none>(alloc_array([missing expr], 1)));
    }
    return hxd.$BufferFormat.POS3D;
  }

  dynamic function get_XY_UV_RGBA(): hxd.BufferFormat {
    if (hxd.$BufferFormat.XY_UV_RGBA == null) {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = new hxd.BufferInput@16981("position", 2, 0);
      alloc_array([missing expr], 3)[1] = new hxd.BufferInput@16981("uv", 2, 0);
      alloc_array([missing expr], 3)[2] = new hxd.BufferInput@16981("color", 4, 0);
      // <none>@334
      // make@2726
      hxd.$BufferFormat.XY_UV_RGBA = make(<none>(alloc_array([missing expr], 3)));
    }
    return hxd.$BufferFormat.XY_UV_RGBA;
  }
}

// <failed to decompile class hxd.BufferFormat>

class hxd.MultiFormat {
  var uid: Int;
  var formats: hl.types.ArrayObj;
  var mappings: hl.types.ArrayObj;
  static var UID: Int;
  static var CACHE: haxe.ds.IntMap;
  static var _UID: Int;
  static var MAX_FORMATS: Int;

  static function __constructor__(formats: hxd.MultiFormat, _: hl.types.ArrayObj) {
    // alloc_array@333
    // <none>@334
    this.mappings = <none>(alloc_array([missing expr], 0));
    reg8++;
    hxd.$MultiFormat._UID = reg8;
    this.uid = hxd.$MultiFormat._UID;
    this.formats = formats;
  }

  static function make(formats: hl.types.ArrayObj): hxd.MultiFormat {
    if (formats.length > hxd.$MultiFormat.MAX_FORMATS) {
      // alloc_array@333
      // <none>@334
      while (formats.length > 0) {
        if (formats.length <= 0) {
          var f = null;
        }
        f = formats.array[0];
        0++;
        // toString@2706
        // push@64
      }
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Too many formats (addBuffer leak?) " + string(<none>(alloc_array([missing expr], 0))))
    }
    var c = {found: null, nexts: hxd.$MultiFormat.CACHE};
    while (formats.length > 0) {
      if (formats.length <= 0) {
        f = null;
      }
      f = formats.array[0];
      0++;
      // get@2580
      var c2 = c.nexts.get(f.uid);
      if (c2 == null) {
        c2 = {found: null, nexts: new haxe.ds.IntMap@344()};
        // set@2579
        c.nexts.set(f.uid, c2);
      }
      c = c2;
    }
    if (c.found == null) {
      c.found = new hxd.MultiFormat@760(formats);
    }
    return c.found;
  }

  function resolveMapping(_: hxd.BufferFormat): hl.types.ArrayBytes_Int {
    var m = if (this.mappings.length <= format.uid) {
      null;
    } else {
      this.mappings.array[format.uid];
    };
    if (m == null) {
      // makeMapping@4888
      m = this.makeMapping(format);
    }
    return m;
  }

  function makeMapping(_: hxd.BufferFormat): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    var m = allocI32(alloc_bytes(0), 0);
    var input = new haxe.iterators.ArrayIterator@8845(format.inputs);
    while (input.hasNext()) {
      input = input.next();
      var found = false;
      var match = null;
      while (this.formats.length > 0) {
        if (this.formats.length <= 0) {
          var f = null;
        }
        f = this.formats.array[0];
        var idx = 0;
        idx++;
        // getInput@2697
        var i = f.getInput(input.name);
        if (i != null) {
          match = i;
          if (match.type != input.type) {
            continue;
          }
          // calculateInputOffset@2699
          var offset = f.calculateInputOffset(match.name);
          // _hx_new@25829
          // push@302
          found = true;
          break;
        }
      }
      if (!found) {
        if (match != null) {
          // __add__@21
          // __add__@21
          // toString@25529
          // __add__@21
          // __add__@21
          // toString@25529
          // __add__@21
          // thrown@23
          throw thrown("Shader buffer " + input.name + " was requested with " + toString(input.type) + " but found with " + toString(match.type))
        }
        // __add__@21
        // thrown@23
        throw thrown("Missing shader buffer " + input.name)
      }
    }
    if (this.mappings.length <= format.uid) {
      // __expand@84
      this.mappings.__expand(format.uid);
    }
    this.mappings.array[format.uid] = m;
    return m;
  }
}

class hxd.$MultiFormat extends hl.Class {
  var UID: Int;
  var CACHE: haxe.ds.IntMap;
  var _UID: Int;
  var MAX_FORMATS: Int;

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    // alloc_array@333
    // <none>@334
    this.mappings = <none>(alloc_array([missing expr], 0));
    reg8++;
    hxd.$MultiFormat._UID = reg8;
    this.uid = hxd.$MultiFormat._UID;
    this.formats = formats;
  }

  dynamic function make(): hxd.MultiFormat {
    if (formats.length > hxd.$MultiFormat.MAX_FORMATS) {
      // alloc_array@333
      // <none>@334
      while (formats.length > 0) {
        if (formats.length <= 0) {
          var f = null;
        }
        f = formats.array[0];
        0++;
        // toString@2706
        // push@64
      }
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Too many formats (addBuffer leak?) " + string(<none>(alloc_array([missing expr], 0))))
    }
    var c = {found: null, nexts: hxd.$MultiFormat.CACHE};
    while (formats.length > 0) {
      if (formats.length <= 0) {
        f = null;
      }
      f = formats.array[0];
      0++;
      // get@2580
      var c2 = c.nexts.get(f.uid);
      if (c2 == null) {
        c2 = {found: null, nexts: new haxe.ds.IntMap@344()};
        // set@2579
        c.nexts.set(f.uid, c2);
      }
      c = c2;
    }
    if (c.found == null) {
      c.found = new hxd.MultiFormat@760(formats);
    }
    return c.found;
  }
}

class hxd._BufferFormat.$Precision_Impl_ extends hl.Class {
  var F32: Int;
  var F16: Int;
  var U8: Int;
  var S8: Int;
  var SIZES: hl.types.ArrayBytes_Int;

  dynamic function getSize(): Int {
    if (hxd._BufferFormat.$Precision_Impl_.SIZES.length <= this) {
    }
    return hxd._BufferFormat.$Precision_Impl_.SIZES.bytes[this << 2];
  }

  dynamic function fromInt(): Int {
    return v;
  }

  dynamic function _hx_new(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    switch (this) {
      case 0:
        return "F32";
        return "F16";
        return "U8";
        return "S8";
    }
    return null;
  }
}

class hxd._BufferFormat.$InputFormat_Impl_ extends hl.Class {
  var DFloat: Int;
  var DVec2: Int;
  var DVec3: Int;
  var DVec4: Int;
  var DMat3x4: Int;
  var DMat4: Int;
  var DBytes4: Int;

  dynamic function fromInt(): Int {
    return v;
  }

  dynamic function fromHXSL(): Int {
    switch (t.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported buffer type " + string(t))
        return 1;
        switch (t.0) {
          default:
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("Unsupported buffer type " + string(t))
            if (t.1.constructorIndex == 1) {
              return 2;
            }
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("Unsupported buffer type " + string(t))
            if (t.1.constructorIndex == 1) {
              return 3;
            }
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("Unsupported buffer type " + string(t))
            if (t.1.constructorIndex == 1) {
              return 4;
            }
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("Unsupported buffer type " + string(t))
        }
        return 16;
        return 12;
        if (t.0 == 4) {
          return 9;
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported buffer type " + string(t))
    }
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function _hx_new(): Int {
    return v;
  }

  dynamic function toString(): <none> {
    switch (this) {
      case 1:
        return "DFloat";
        return "DVec2";
        return "DVec3";
        return "DVec4";
        return "DBytes4";
        return "DMat3x4";
        return "DMat4";
    }
    return null;
  }

  dynamic function getSize(): Int {
    if (this == 9) {
      return 1;
    }
    return this;
  }
}

class hxd._BufferFormat.$BufferMapping_Impl_ extends hl.Class {

  dynamic function get_precision(): Int {
    return this && 7;
  }

  dynamic function get_bufferIndex(): Int {
    return this >> 3 && 255;
  }

  dynamic function _hx_new(offset: Int, prec: Int): Int {
    return index << 3 || prec || offset << 16;
  }

  dynamic function get_offset(): Int {
    return this >> 16;
  }
}

class hxd.BufferInput {
  var name: <none>;
  var type: Int;
  var precision: Int;

  static function __constructor__(name: hxd.BufferInput, type: <none>, precision: Int, _: other) {
    precision = if (precision == null) {
      0;
    } else {
      precision;
    };
    this.name = name;
    this.type = type;
    this.precision = precision;
  }

  function getBytesSize(): Int {
    if (this.type == 9) {
    }
    if (hxd._BufferFormat.$Precision_Impl_.SIZES.length <= this.precision) {
    }
    return this.type * hxd._BufferFormat.$Precision_Impl_.SIZES.bytes[0 << 2];
  }

  function equals(_: hxd.BufferInput): Bool {
    if (this.type == b.type) {
      if (this.name == b.name) {
      }
    }
    if (this.precision == b.precision) {
    }
    return false;
  }
}

static function <none>(o1: other, o2: other): Int {
  return o2.compressedIndex - o1.compressedIndex;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

