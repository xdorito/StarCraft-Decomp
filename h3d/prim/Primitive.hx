// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$Primitive extends hl.Class {

  dynamic function __constructor__() {
    this.refCount = 0;
  }
}

class h3d.prim.Primitive {
  var buffer: h3d.Buffer;
  var indexes: h3d.Buffer;
  var refCount: Int;

  static function __constructor__(_: h3d.prim.Primitive) {
    this.refCount = 0;
  }

  function triCount(): Int {
    if (this.indexes != null) {
      return this.indexes.vertices / 3;
    }
    if (this.buffer == null) {
      return 0;
    }
    return this.buffer.vertices / 3;
  }

  function vertexCount(): Int {
    return 0;
  }

  function getCollider(): h3d.col.Collider {
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("not implemented for " + string(this))
  }

  function getBounds(): h3d.col.Bounds {
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("not implemented for " + string(this))
  }

  function incref() {
    this.refCount++;
    this.refCount = this.refCount;
  }

  function decref() {
    this.refCount--;
    this.refCount = this.refCount;
    if (this.refCount <= 0) {
      this.refCount = 0;
      this.dispose();
    }
  }

  function alloc(_: h3d.Engine) {
    // thrown@23
    throw thrown("not implemented")
  }

  function selectMaterial(lod: Int, _: Int) {}

  function getMaterialIndexes(lod: Int, _: other): other {
    lod = if (lod == null) {
      0;
    } else {
      lod;
    };
    if (lod != 0) {
      return {count: 0, start: 0};
    }
    return {count: this.getMaterialIndexCount(material, reg5), start: this.getMaterialIndexStart(material, lod)};
  }

  function getMaterialIndexStart(lod: Int, _: other): Int {
    lod = if (lod == null) {
      0;
    } else {
      lod;
    };
    return 0;
  }

  function getMaterialIndexCount(lod: Int, _: other): Int {
    lod = if (lod == null) {
      0;
    } else {
      lod;
    };
    if (this.indexes == null) {
      return this.triCount() * 3;
    }
    return this.indexes.vertices;
  }

  function buildNormalsDisplay(): h3d.prim.Primitive {
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("not implemented for " + string(this))
  }

  function render(_: h3d.Engine) {
    if (this.buffer != null) {
    }
    if (this.buffer.vbuf == null) {
      this.alloc(engine);
    }
    if (this.indexes == null) {
      // getTriIndexes@2673
      // renderBuffer@2536
      renderBuffer(engine, this.buffer, engine.mem.getTriIndexes(this.buffer.vertices), 3, 0, -1);
    } else {
      // renderIndexed@2537
      renderIndexed(engine, this.buffer, this.indexes, null, null);
    }
  }

  function dispose() {
    if (this.buffer != null) {
      // dispose@2691
      this.buffer.dispose();
      this.buffer = null;
    }
    if (this.indexes != null) {
      // dispose@2691
      this.indexes.dispose();
      this.indexes = null;
    }
  }

  function toString(): <none> {
    // getClass@15771
    // getClassName@15770
    // split@7
    // pop@63
    return getClassName(getClass(this)).split(".").pop();
  }

  function lodCount(): Int {
    return 1;
  }

  function screenRatioToLod(_: Float): Int {
    return 0;
  }

  function __string(): hl.Bytes {
    // toString@4481
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

