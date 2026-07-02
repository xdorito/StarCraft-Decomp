// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.impl.$Allocator extends hl.Class {
  var inst: hxd.impl.Allocator;

  dynamic function set() {
    hxd.impl.$Allocator.inst = a;
  }

  dynamic function get(): hxd.impl.Allocator {
    if (hxd.impl.$Allocator.inst == null) {
      hxd.impl.$Allocator.inst = new hxd.impl.Allocator@701();
    }
    return hxd.impl.$Allocator.inst;
  }

  dynamic function __constructor__() {}

  dynamic function roundPOT(limit: other): Int {
    limit = if (limit == null) {
      1048576;
    } else {
      limit;
    };
    if (limit > v) {
      v--;
      v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 || v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 >> 8 || v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 || v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 >> 8 >> 16++;
      return v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 || v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 >> 8 || v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 || v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 >> 8 >> 16;
    }
    // math_ceil@621
    return math_ceil(reg3 / limit) * limit;
  }
}

class hxd.impl.Allocator {
  static var inst: hxd.impl.Allocator;

  static function set(a: hxd.impl.Allocator) {
    hxd.impl.$Allocator.inst = a;
  }

  static function get(): hxd.impl.Allocator {
    if (hxd.impl.$Allocator.inst == null) {
      hxd.impl.$Allocator.inst = new hxd.impl.Allocator@701();
    }
    return hxd.impl.$Allocator.inst;
  }

  static function __constructor__(_: hxd.impl.Allocator) {}

  static function roundPOT(v: Int, limit: other): Int {
    limit = if (limit == null) {
      1048576;
    } else {
      limit;
    };
    if (limit > v) {
      v--;
      v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 || v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 >> 8 || v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 || v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 >> 8 >> 16++;
      return v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 || v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 >> 8 || v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 || v || v >> 1 || v || v >> 1 >> 2 || v || v >> 1 || v || v >> 1 >> 2 >> 4 >> 8 >> 16;
    }
    // math_ceil@621
    return math_ceil(reg3 / limit) * limit;
  }

  function toBufferFlags(_: Int): hl.types.ArrayObj {
    switch (flags) {
      case 0:
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = [unknown enum variant];
        // <none>@334
        return <none>(alloc_array([missing expr], 1));
        return null;
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = [unknown enum variant];
        alloc_array([missing expr], 2)[1] = [unknown enum variant];
        // <none>@334
        return <none>(alloc_array([missing expr], 2));
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = [unknown enum variant];
        alloc_array([missing expr], 2)[1] = [unknown enum variant];
        // <none>@334
        return <none>(alloc_array([missing expr], 2));
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = [unknown enum variant];
        // <none>@334
        return <none>(alloc_array([missing expr], 1));
    }
    return null;
  }

  function fromBufferFlags(_: Int): Int {
    if (flags == 0) {
      return 1;
    }
    // from@19646
    if (flags == from([unknown enum variant])) {
      return 0;
    }
    if (flags == 5) {
      return 2;
    }
    if (flags == 12) {
      return 3;
    }
    // from@19646
    if (flags == from([unknown enum variant])) {
      return 4;
    }
    return 0;
  }

  function allocBuffer(format: Int, flags: hxd.BufferFormat, _: other): h3d.Buffer {
    flags = if (flags == null) {
      0;
    } else {
      flags;
    };
    return new h3d.Buffer@307(vertices, format, [missing expr]);
  }

  function ofFloats(format: hl.types.ArrayBytes_hl_F32, flags: hxd.BufferFormat, _: other): h3d.Buffer {
    flags = if (flags == null) {
      0;
    } else {
      flags;
    };
    // math_ceil@621
    var nvert = math_ceil(v.length / format.stride);
    // ofSubFloats@4504
    return ofSubFloats(this, v, nvert, format, flags);
  }

  function ofSubFloats(vertices: hl.types.ArrayBytes_hl_F32, format: Int, flags: hxd.BufferFormat, _: other): h3d.Buffer {
    flags = if (flags == null) {
      0;
    } else {
      flags;
    };
    var b = this.allocBuffer(vertices, format, flags);
    // uploadFloats@2692
    uploadFloats(b, v, 0, vertices, null);
    return b;
  }

  function disposeBuffer(_: h3d.Buffer) {
    // dispose@2691
    b.dispose();
  }

  function allocIndexBuffer(is32: Int, _: other): h3d.Buffer {
    is32 = if (is32 == null) {
      false;
    } else {
      is32;
    };
    // _hx_new@29645
    return _hx_new(count, is32);
  }

  function ofIndexes(length: hl.types.ArrayBytes_hl_UI16, _: other): h3d.Buffer {
    length = if (length == null) {
      -1;
    } else {
      length;
    };
    if (0 > length) {
      if (ib != null) {
        length = ib.length;
      }
    }
    var idx = this.allocIndexBuffer(length, null);
    // uploadIndexes@25693
    uploadIndexes(idx, ib, 0, length, null);
    return idx;
  }

  function disposeIndexBuffer(_: h3d.Buffer) {
    // dispose@2691
    i.dispose();
  }

  function onContextLost() {}

  function allocFloats(_: Int): hl.types.ArrayBytes_hl_F32 {
    if (count > 0) {
      if (count > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= count - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(count - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[count - 1 << 2] = 0;
      }
    }
    return new hl.types.ArrayBytes_hl_F32@34();
  }

  function disposeFloats(_: hl.types.ArrayBytes_hl_F32) {}

  function allocIndexes(_: Int): hl.types.ArrayBytes_hl_UI16 {
    if (count > 0) {
      if (count > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= count - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(count - 1);
        }
      }
    }
    return new hl.types.ArrayBytes_hl_UI16@32();
  }

  function disposeIndexes(_: hl.types.ArrayBytes_hl_UI16) {}
}

class hxd.impl._Allocator.$BufferFlags_Impl_ extends hl.Class {
  var Dynamic: Int;
  var Static: Int;
  var UniformDynamic: Int;
  var UniformReadWrite: Int;
  var Uniform: Int;

  dynamic function toInt(): Int {
    return this;
  }
}

