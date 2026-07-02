// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$RawPrimitive extends hl.Class {

  dynamic function __constructor__(persist: other, _: other) {
    persist = if (persist == null) {
      false;
    } else {
      persist;
    };
    // __constructor__@4485
    __constructor__(this);
    // closure : <none>@30454
    this.onContextLost = inf.<none>;
    this.bounds = inf.bounds;
    // alloc@6274
    this.alloc(null);
    if (!persist) {
      this.onContextLost = null;
    }
  }
}

class h3d.prim.RawPrimitive extends h3d.prim.Primitive {
  var vcount: Int;
  var tcount: Int;
  var bounds: h3d.col.Bounds;
  var onContextLost: Function;

  static function __constructor__(inf: h3d.prim.RawPrimitive, persist: other, _: other) {
    persist = if (persist == null) {
      false;
    } else {
      persist;
    };
    // __constructor__@4485
    __constructor__(this);
    // closure : <none>@30454
    this.onContextLost = inf.<none>;
    this.bounds = inf.bounds;
    // alloc@6274
    this.alloc(null);
    if (!persist) {
      this.onContextLost = null;
    }
  }

  function alloc(_: h3d.Engine) {
    if (this.onContextLost == null) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Cannot realloc " + string(this))
    }
    var alloc = get();
    if (this.buffer != null) {
      alloc.<field1>(this.buffer);
    }
    if (this.indexes != null) {
      alloc.<field3>(this.indexes);
    }
    var inf = this.onContextLost();
    // ofFloats@4503
    this.buffer = alloc.ofFloats(inf.vbuf, inf.format, null);
    this.vcount = this.buffer.vertices;
    if (inf.ibuf != null) {
    }
    this.tcount = this.vcount / 3;
    if (inf.ibuf != null) {
      // ofIndexes@4507
      this.indexes = alloc.ofIndexes(inf.ibuf, null);
    }
  }

  function dispose() {
    var alloc = get();
    if (this.buffer != null) {
      alloc.<field1>(this.buffer);
      this.buffer = null;
    }
    if (this.indexes != null) {
      alloc.<field3>(this.indexes);
      this.indexes = null;
    }
  }

  function getBounds(): h3d.col.Bounds {
    if (this.bounds == null) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Bounds not defined for " + string(this))
    }
    return this.bounds;
  }

  function triCount(): Int {
    return this.tcount;
  }

  function vertexCount(): Int {
    return this.vcount;
  }
}

static function <none>(_: other): other {
  return reg0;
}

