// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$Instanced extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@4485
    __constructor__(this);
    this.bounds = new h3d.col.Bounds@672();
    this.bounds.xMin = 0;
    this.bounds.xMax = 0;
    this.bounds.yMin = 0;
    this.bounds.yMax = 0;
    this.bounds.zMin = 0;
    this.bounds.zMax = 0;
    this.tmpBounds = new h3d.col.Bounds@672();
  }
}

class h3d.prim.Instanced extends h3d.prim.Primitive {
  var commands: h3d.impl.InstanceBuffer;
  var bounds: h3d.col.Bounds;
  var baseBounds: h3d.col.Bounds;
  var tmpBounds: h3d.col.Bounds;
  var primitive: h3d.prim.MeshPrimitive;

  static function __constructor__(_: h3d.prim.Instanced) {
    // __constructor__@4485
    __constructor__(this);
    this.bounds = new h3d.col.Bounds@672();
    this.bounds.xMin = 0;
    this.bounds.xMax = 0;
    this.bounds.yMin = 0;
    this.bounds.yMax = 0;
    this.bounds.zMin = 0;
    this.bounds.zMax = 0;
    this.tmpBounds = new h3d.col.Bounds@672();
  }

  function setMesh(_: h3d.prim.MeshPrimitive) {
    if (this.refCount > 0) {
      if (this.primitive != null) {
        // decref@4472
        this.primitive.decref();
      }
      // incref@4471
      m.incref();
    }
    this.primitive = m;
    this.baseBounds = m.buffers();
    if (m.buffer != null) {
    }
    if (m.indexes == null) {
      m.<field6>(h3d.$Engine.CURRENT);
    }
  }

  function initBounds() {
    this.bounds.xMin = 100000000000000000000;
    this.bounds.xMax = -100000000000000000000;
    this.bounds.yMin = 100000000000000000000;
    this.bounds.yMax = -100000000000000000000;
    this.bounds.zMin = 100000000000000000000;
    this.bounds.zMax = -100000000000000000000;
  }

  function addInstanceBounds(_: h3d.MatrixImpl) {
    // load@4260
    this.tmpBounds.load(this.baseBounds);
    // transform@4245
    this.tmpBounds.transform(absPos);
    this.bounds.xMin = this.tmpBounds.xMin;
    this.bounds.xMax = this.tmpBounds.xMax;
    this.bounds.yMin = this.tmpBounds.yMin;
    this.bounds.yMax = this.tmpBounds.yMax;
    this.bounds.zMin = this.tmpBounds.zMin;
    this.bounds.zMax = this.tmpBounds.zMax;
  }

  function dispose() {}

  function incref() {
    if (this.refCount == 0) {
      if (this.primitive != null) {
        // incref@4471
        this.primitive.incref();
      }
    }
    // incref@4471
    this.incref();
  }

  function decref() {
    // decref@4472
    this.decref();
    if (this.refCount == 0) {
      if (this.primitive != null) {
        // decref@4472
        this.primitive.decref();
      }
    }
  }

  function getBounds(): h3d.col.Bounds {
    return this.bounds;
  }

  function screenRatioToLod(_: Float): Int {
    return this.primitive.<field13>(screenRatio);
  }

  function setCommand(lod: Int, count: Int, _: Int) {
    if (lod > this.primitive.<field12>() - 1) {
      // setCommand@5946
      this.commands.setCommand(0, 0, 0);
      return;
    }
    // setCommand@5946
    this.commands.setCommand(count, this.primitive.<field9>(material, lod), this.primitive.<field8>(material, reg11));
  }

  function render(_: h3d.Engine) {
    if (this.primitive.buffer != null) {
    }
    if (this.primitive.buffer.vbuf == null) {
      this.primitive.<field6>(engine);
    }
    if (engine.needFlushTarget) {
      // doFlushTarget@2558
      engine.doFlushTarget();
    }
    if (this.primitive.buffers == null) {
      engine.driver.<field18>(this.primitive.buffer);
    } else {
      engine.driver.<field19>(this.primitive.formats, this.primitive.buffers);
    }
    var indexes = this.primitive.indexes;
    if (indexes == null) {
      // triCount@4467
      // getTriIndexes@2673
      indexes = engine.mem.getTriIndexes(this.triCount() * 3);
    }
    // renderInstanced@2539
    engine.renderInstanced(indexes, this.commands);
  }
}

