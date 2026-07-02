// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$Plane2D extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@4485
    __constructor__(this);
  }

  dynamic function get(): Dynamic {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var inst = engine.resCache.get(h3d.prim.$Plane2D);
    if (inst == null) {
      inst = new h3d.prim.Plane2D@23309();
      // set@2567
      engine.resCache.set(h3d.prim.$Plane2D, inst);
    }
    return inst;
  }
}

class h3d.prim.Plane2D extends h3d.prim.Primitive {

  static function __constructor__(_: h3d.prim.Plane2D) {
    // __constructor__@4485
    __constructor__(this);
  }

  static function get(): Dynamic {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var inst = engine.resCache.get(h3d.prim.$Plane2D);
    if (inst == null) {
      inst = new h3d.prim.Plane2D@23309();
      // set@2567
      engine.resCache.set(h3d.prim.$Plane2D, inst);
    }
    return inst;
  }

  function triCount(): Int {
    return 2;
  }

  function vertexCount(): Int {
    return 4;
  }

  function alloc(_: h3d.Engine) {
    var v = new hl.types.ArrayBytes_hl_F32@34();
    if (0 > 0) {
      if (0 > v.length) {
        if (v.length <= 0 - 1) {
          // __expand@230
          v.__expand(0 - 1);
        }
        v.bytes[0 - 1 << 2] = 0;
      }
    }
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // ofFloats@2744
    this.buffer = ofFloats(v, get_XY_UV(), null);
  }

  function render(_: h3d.Engine) {
    if (this.buffer != null) {
    }
    if (this.buffer.vbuf == null) {
      // alloc@30452
      this.alloc(engine);
    }
    // getQuadIndexes@2674
    // renderBuffer@2536
    renderBuffer(engine, this.buffer, engine.mem.getQuadIndexes(this.buffer.vertices), 2, 0, -1);
  }
}

