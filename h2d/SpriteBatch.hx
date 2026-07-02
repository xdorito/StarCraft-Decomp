// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.$BatchElement extends hl.Class {

  dynamic function __constructor__(_: h2d.Tile) {
    this.visible = true;
    this.a = 1;
    this.b = 1;
    this.g = 1;
    this.r = 1;
    this.rotation = 0;
    this.scaleY = 1;
    this.scaleX = 1;
    this.y = 0;
    this.x = 0;
    this.t = t;
  }
}

class h2d.$SpriteBatch extends hl.Class {

  dynamic function __constructor__(parent: h2d.Tile, _: h2d.Object) {
    this.hasUpdate = false;
    this.hasRotationScale = false;
    // __constructor__@3463
    __constructor__(this, parent);
    this.tile = t;
    this.state = new h2d.impl.BatchDrawState@1089();
  }
}

class h2d.SpriteBatch extends h2d.Drawable {
  var tile: h2d.Tile;
  var hasRotationScale: Bool;
  var hasUpdate: Bool;
  var first: h2d.BatchElement;
  var last: h2d.BatchElement;
  var tmpBuf: hl.types.ArrayBytes_hl_F32;
  var buffer: h3d.Buffer;
  var state: h2d.impl.BatchDrawState;
  var empty: Bool;

  static function __constructor__(t: h2d.SpriteBatch, parent: h2d.Tile, _: h2d.Object) {
    this.hasUpdate = false;
    this.hasRotationScale = false;
    // __constructor__@3463
    __constructor__(this, parent);
    this.tile = t;
    this.state = new h2d.impl.BatchDrawState@1089();
  }

  function add(before: h2d.BatchElement, _: other): h2d.BatchElement {
    before = if (before == null) {
      false;
    } else {
      before;
    };
    e.batch = this;
    if (this.first == null) {
      this.last = e;
      this.first = e;
      e.next = null;
      e.prev = null;
    } else {
      if (before) {
        e.prev = null;
        e.next = this.first;
        this.first.prev = e;
        this.first = e;
      } else {
        this.last.next = e;
        e.prev = this.last;
        e.next = null;
        this.last = e;
      }
    }
    return e;
  }

  function clear() {
    this.last = null;
    this.first = null;
    // flush@14064
    this.flush();
  }

  function alloc(_: h2d.Tile): h2d.BatchElement {
    // add@14058
    return this.add(new h2d.BatchElement@5874(t), null);
  }

  function delete(_: h2d.BatchElement) {
    if (e.prev == null) {
      if (this.first == e) {
        this.first = e.next;
      }
    } else {
      e.prev.next = e.next;
    }
    if (e.next == null) {
      if (this.last == e) {
        this.last = e.prev;
      }
    } else {
      e.next.prev = e.prev;
    }
    e.batch = null;
  }

  function sync(_: h2d.RenderContext) {
    // sync@3118
    this.sync(ctx);
    if (this.hasUpdate) {
      var e = this.first;
      while (e != null) {
        if (!e.x(ctx.elapsedTime)) {
          e.y();
        }
        e = e.next;
      }
    }
    // flush@14064
    this.flush();
  }

  function getBoundsRec(out: h2d.Object, forSize: h2d.col.Bounds, _: Bool) {
    // getBoundsRec@3096
    this.getBoundsRec(relativeTo, out, forSize);
    var e = this.first;
    while (e != null) {
      var t = e.t;
      if (this.hasRotationScale) {
        // math_cos@16700
        var ca = math_cos(e.rotation);
        // math_sin@16701
        var sa = math_sin(e.rotation);
        var hx = t.width;
        var hy = t.height;
        var px = t.dx * e.scaleX;
        var py = t.dy * e.scaleY;
        var x = px * ca - py * sa + e.x;
        var y = py * ca + px * sa + e.y;
        // addBounds@3097
        addBounds(this, relativeTo, out, x, y, 0.0000000001, 0.0000000001);
        px = t.dx + hx * e.scaleX;
        py = t.dy * e.scaleY;
        x = px * ca - py * sa + e.x;
        y = py * ca + px * sa + e.y;
        // addBounds@3097
        addBounds(this, relativeTo, out, x, y, 0.0000000001, 0.0000000001);
        px = t.dx * e.scaleX;
        py = t.dy + hy * e.scaleY;
        x = px * ca - py * sa + e.x;
        y = py * ca + px * sa + e.y;
        // addBounds@3097
        addBounds(this, relativeTo, out, x, y, 0.0000000001, 0.0000000001);
        px = t.dx + hx * e.scaleX;
        py = t.dy + hy * e.scaleY;
        x = px * ca - py * sa + e.x;
        y = py * ca + px * sa + e.y;
        // addBounds@3097
        addBounds(this, relativeTo, out, x, y, 0.0000000001, 0.0000000001);
      }
      // addBounds@3097
      addBounds(this, relativeTo, out, e.x + t.dx, e.y + t.dy, t.width, t.height);
      e = e.next;
    }
  }

  function flush() {
    if (this.first == null) {
      return;
    }
    if (this.tmpBuf == null) {
      if (0 > 0) {
        if (0 > new hl.types.ArrayBytes_hl_F32@34().length) {
          if (new hl.types.ArrayBytes_hl_F32@34().length <= 0 - 1) {
            // __expand@230
            new hl.types.ArrayBytes_hl_F32@34().__expand(0 - 1);
          }
          new hl.types.ArrayBytes_hl_F32@34().bytes[0 - 1 << 2] = 0;
        }
      }
      this.tmpBuf = new hl.types.ArrayBytes_hl_F32@34();
    }
    var pos = 0;
    var e = this.first;
    var tmp = this.tmpBuf;
    var bufferVertices = 0;
    // clear@8564
    this.state.clear();
    while (e != null) {
      if (!e.visible) {
        e = e.next;
        continue;
      }
      var t = e.t;
      if (t != null) {
        // setTexture@8562
        this.state.setTexture(t.innerTex);
      }
      this.state.tail.count = this.state.tail.count + 4;
      this.state.totalCount = this.state.totalCount + 4;
      if (pos + 32 > tmp.length) {
        if (tmp.length <= pos + 32 - 1) {
          // __expand@230
          tmp.__expand(pos + 32 - 1);
        }
        tmp.bytes[pos + 32 - 1 << 2] = 0;
      }
      if (this.hasRotationScale) {
        // math_cos@16700
        var ca = math_cos(e.rotation);
        // math_sin@16701
        var sa = math_sin(e.rotation);
        var hx = t.width;
        var hy = t.height;
        var px = t.dx * e.scaleX;
        var py = t.dy * e.scaleY;
        reg6++;
        if (tmp.length <= pos) {
          // __expand@230
          tmp.__expand(pos);
        }
        tmp.bytes[pos << 2] = px * ca - py * sa + e.x;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = py * ca + px * sa + e.y;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = t.u;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = t.v;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.r;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.g;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.b;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.a;
        px = t.dx + hx * e.scaleX;
        py = t.dy * e.scaleY;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = px * ca - py * sa + e.x;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = py * ca + px * sa + e.y;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = t.u2;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = t.v;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.r;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.g;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.b;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.a;
        px = t.dx * e.scaleX;
        py = t.dy + hy * e.scaleY;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = px * ca - py * sa + e.x;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = py * ca + px * sa + e.y;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = t.u;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = t.v2;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.r;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.g;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.b;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.a;
        px = t.dx + hx * e.scaleX;
        py = t.dy + hy * e.scaleY;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = px * ca - py * sa + e.x;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = py * ca + px * sa + e.y;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = t.u2;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = t.v2;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.r;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.g;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.b;
        reg6++;
        if (tmp.length <= reg6) {
          // __expand@230
          tmp.__expand(reg6);
        }
        tmp.bytes[reg6 << 2] = e.a;
      }
      var sx = e.x + t.dx;
      var sy = e.y + t.dy;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = sx;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = sy;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = t.u;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = t.v;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.r;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.g;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.b;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.a;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = sx + t.width + 0.1;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = sy;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = t.u2;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = t.v;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.r;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.g;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.b;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.a;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = sx;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = sy + t.height + 0.1;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = t.u;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = t.v2;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.r;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.g;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.b;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.a;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = sx + t.width + 0.1;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = sy + t.height + 0.1;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = t.u2;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = t.v2;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.r;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.g;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.b;
      reg6++;
      if (tmp.length <= reg6) {
        // __expand@230
        tmp.__expand(reg6);
      }
      tmp.bytes[reg6 << 2] = e.a;
      e = e.next;
    }
    bufferVertices = reg6 >> 3;
    if (this.buffer != null) {
      if (this.buffer.vbuf != null) {
        if (bufferVertices <= this.buffer.vertices) {
          // uploadFloats@2692
          uploadFloats(this.buffer, this.tmpBuf, 0, bufferVertices, null);
          return;
        }
        // dispose@2691
        this.buffer.dispose();
        this.buffer = null;
      }
    }
    if (bufferVertices == 0) {
    }
    this.empty = false;
    if (bufferVertices > 0) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = [unknown enum variant];
      // <none>@334
      // ofSubFloats@2745
      this.buffer = ofSubFloats(this.tmpBuf, bufferVertices, get_XY_UV_RGBA(), <none>(alloc_array([missing expr], 1)));
    }
  }

  function draw(_: h2d.RenderContext) {
    // drawWith@14066
    this.drawWith(ctx, this);
  }

  function drawWith(obj: h2d.RenderContext, _: h2d.Drawable) {
    if (this.first != null) {
      if (this.buffer != null) {
        if (this.buffer.vbuf != null) {
        }
      }
    }
    if (this.empty) {
      return;
    }
    // beginDrawBatchState@3276
    if (!ctx.beginDrawBatchState(obj)) {
      return;
    }
    var engine = ctx.engine;
    // drawQuads@8565
    drawQuads(this.state, ctx, this.buffer, null, null);
  }

  function isEmpty(): Bool {
    if (this.first == null) {
    }
    return false;
  }

  function getElements(): h2d._SpriteBatch.ElementsIterator {
    return new h2d._SpriteBatch.ElementsIterator@21958(this.first);
  }

  function onRemove() {
    // onRemove@3108
    this.onRemove();
    if (this.buffer != null) {
      // dispose@2691
      this.buffer.dispose();
      this.buffer = null;
    }
    // clear@8564
    this.state.clear();
  }
}

class h2d.BatchElement {
  var x: Float;
  var y: Float;
  var scaleX: Float;
  var scaleY: Float;
  var rotation: Float;
  var r: Float;
  var g: Float;
  var b: Float;
  var a: Float;
  var t: h2d.Tile;
  var visible: Bool;
  var batch: h2d.SpriteBatch;
  var prev: h2d.BatchElement;
  var next: h2d.BatchElement;

  static function __constructor__(t: h2d.BatchElement, _: h2d.Tile) {
    this.visible = true;
    this.a = 1;
    this.b = 1;
    this.g = 1;
    this.r = 1;
    this.rotation = 0;
    this.scaleY = 1;
    this.scaleX = 1;
    this.y = 0;
    this.x = 0;
    this.t = t;
  }

  function set_scale(_: Float): Float {
    this.scaleY = v;
    this.scaleX = v;
    return v;
  }

  function get_alpha(): Float {
    return this.a;
  }

  function set_alpha(_: Float): Float {
    this.a = v;
    return v;
  }

  function update(_: Float): Bool {
    return true;
  }

  function remove() {
    if (this.batch != null) {
      // delete@14061
      this.batch.delete(this);
    }
  }
}

class h2d._SpriteBatch.$ElementsIterator extends hl.Class {

  dynamic function __constructor__(_: h2d.BatchElement) {
    this.e = e;
  }
}

class h2d.$BasicElement extends hl.Class {

  dynamic function __constructor__(_: h2d.Tile) {
    this.gravity = 0;
    this.friction = 1;
    this.vy = 0;
    this.vx = 0;
    // __constructor__@14075
    __constructor__(this, t);
  }
}

class h2d._SpriteBatch.ElementsIterator {
  var e: h2d.BatchElement;

  static function __constructor__(e: h2d._SpriteBatch.ElementsIterator, _: h2d.BatchElement) {
    this.e = e;
  }

  function hasNext(): Bool {
    if (this.e != null) {
    }
    return false;
  }

  function next(): h2d.BatchElement {
    var n = this.e;
    this.e = this.e.next;
    return n;
  }
}

class h2d.BasicElement extends h2d.BatchElement {
  var vx: Float;
  var vy: Float;
  var friction: Float;
  var gravity: Float;

  static function __constructor__(t: h2d.BasicElement, _: h2d.Tile) {
    this.gravity = 0;
    this.friction = 1;
    this.vy = 0;
    this.vx = 0;
    // __constructor__@14075
    __constructor__(this, t);
  }

  function update(_: Float): Bool {
    this.vy = this.vy + this.gravity * dt;
    this.x = this.x + this.vx * dt;
    this.y = this.y + this.vy * dt;
    if (this.friction != 1) {
      // math_pow@620
      var p = math_pow(this.friction, dt * 60);
      this.vx = this.vx * p;
      this.vy = this.vy * p;
    }
    return true;
  }
}

