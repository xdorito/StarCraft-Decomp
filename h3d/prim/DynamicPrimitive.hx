// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$DynamicPrimitive extends hl.Class {

  dynamic function __constructor__(_: hxd.BufferFormat) {
    this.bounds = new h3d.col.Bounds@672();
    this.minISize = 0;
    this.minVSize = 0;
    // __constructor__@4485
    __constructor__(this);
    this.format = format;
  }
}

class h3d.prim.DynamicPrimitive extends h3d.prim.Primitive {
  var vbuf: hl.types.ArrayBytes_hl_F32;
  var ibuf: hl.types.ArrayBytes_hl_UI16;
  var vsize: Int;
  var isize: Int;
  var format: hxd.BufferFormat;
  var minVSize: Int;
  var minISize: Int;
  var bounds: h3d.col.Bounds;

  static function __constructor__(format: h3d.prim.DynamicPrimitive, _: hxd.BufferFormat) {
    this.bounds = new h3d.col.Bounds@672();
    this.minISize = 0;
    this.minVSize = 0;
    // __constructor__@4485
    __constructor__(this);
    this.format = format;
  }

  function getBounds(): h3d.col.Bounds {
    return this.bounds;
  }

  function getBuffer(_: Int): hl.types.ArrayBytes_hl_F32 {
    if (this.vbuf == null) {
      // allocFloats@4510
      this.vbuf = get().allocFloats(vertices * this.format.stride);
    } else {
      if (vertices * this.format.stride > this.vbuf.length) {
        if (this.vbuf.length <= vertices * this.format.stride - 1) {
          // __expand@230
          this.vbuf.__expand(vertices * this.format.stride - 1);
        }
        this.vbuf.bytes[vertices * this.format.stride - 1 << 2] = 0;
      }
    }
    this.vsize = vertices;
    return this.vbuf;
  }

  function getIndexes(_: Int): hl.types.ArrayBytes_hl_UI16 {
    if (this.ibuf == null) {
      // allocIndexes@4512
      this.ibuf = get().allocIndexes(count);
    } else {
      if (count > this.ibuf.length) {
        if (this.ibuf.length <= count - 1) {
          // __expand@264
          this.ibuf.__expand(count - 1);
        }
      }
    }
    this.isize = count;
    return this.ibuf;
  }

  function flush() {
    var alloc = get();
    if (this.vsize != 0) {
    }
    if (this.isize == 0) {
      if (this.buffer != null) {
        alloc.<field1>(this.buffer);
        this.buffer = null;
      }
      if (this.indexes != null) {
        alloc.<field3>(this.indexes);
        this.indexes = null;
      }
      return;
    }
    if (this.buffer != null) {
      if (this.buffer.vbuf != null) {
      }
      if (this.vsize > this.buffer.vertices) {
        alloc.<field1>(this.buffer);
        this.buffer = null;
      }
    }
    if (this.indexes != null) {
      if (this.indexes.vbuf != null) {
      }
      if (this.isize > this.indexes.vertices) {
        alloc.<field3>(this.indexes);
        this.indexes = null;
      }
    }
    if (this.buffer == null) {
      if (this.vsize > this.minVSize) {
      }
      this.buffer = alloc.<field0>(this.minVSize, this.format, 0);
    }
    if (this.indexes == null) {
      if (this.isize > this.minISize) {
      }
      this.indexes = alloc.<field2>(this.minISize, null);
    }
    // uploadFloats@2692
    uploadFloats(this.buffer, this.vbuf, 0, this.vsize, null);
    // uploadIndexes@25693
    uploadIndexes(this.indexes, this.ibuf, 0, this.isize, null);
  }

  function dispose() {
    var alloc = get();
    if (this.buffer != null) {
      alloc.<field1>(this.buffer);
      this.buffer = null;
    }
    if (this.vbuf != null) {
      // disposeFloats@4511
      alloc.disposeFloats(this.vbuf);
      this.vbuf = null;
    }
    if (this.ibuf != null) {
      // disposeIndexes@4513
      alloc.disposeIndexes(this.ibuf);
      this.ibuf = null;
    }
    // dispose@4480
    this.dispose();
  }

  function triCount(): Int {
    return this.isize / 3;
  }

  function render(_: h3d.Engine) {
    if (this.buffer != null) {
      // triCount@30442
      // renderIndexed@2537
      renderIndexed(engine, this.buffer, this.indexes, 0, this.triCount());
    }
  }
}

