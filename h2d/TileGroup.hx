// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.TileGroup extends h2d.Drawable {
  var content: h2d.TileLayerContent;
  var curColor: h3d.Vector4Impl;
  var tile: h2d.Tile;
  var rangeMin: Int;
  var rangeMax: Int;

  static function __constructor__(t: h2d.TileGroup, parent: h2d.Tile, _: h2d.Object) {
    // __constructor__@3463
    __constructor__(this, parent);
    this.tile = t;
    this.rangeMax = -1;
    this.rangeMin = -1;
    this.curColor = new h3d.Vector4Impl@323(1, 1, 1, 1);
    this.content = new h2d.TileLayerContent@1088();
  }

  function getBoundsRec(out: h2d.Object, forSize: h2d.col.Bounds, _: Bool) {
    // getBoundsRec@3096
    this.getBoundsRec(relativeTo, out, forSize);
    // addBounds@3097
    addBounds(this, relativeTo, out, this.content.xMin, this.content.yMin, this.content.xMax - this.content.xMin, this.content.yMax - this.content.yMin);
  }

  function clear() {
    // clear@8543
    this.content.clear();
  }

  function invalidate() {
    // dispose@8558
    this.content.dispose();
  }

  function count(): Int {
    // triCount@8545
    return this.content.triCount() >> 1;
  }

  function onRemove() {
    // dispose@8558
    this.content.dispose();
    // onRemove@3108
    this.onRemove();
  }

  function setDefaultColor(alpha: Int, _: other) {
    alpha = if (alpha == null) {
      1;
    } else {
      alpha;
    };
    this.curColor.x = rgb >> 16 && 255 / 255;
    this.curColor.y = rgb >> 8 && 255 / 255;
    this.curColor.z = rgb && 255 / 255;
    this.curColor.w = alpha;
  }

  function add(y: Float, t: Float, _: h2d.Tile) {
    this.content.<field14>(x, y, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
  }

  function addColor(y: Float, r: Float, g: Float, b: Float, a: Float, t: Float, _: h2d.Tile) {
    this.content.<field14>(x, y, r, g, b, a, t);
  }

  function addAlpha(y: Float, a: Float, t: Float, _: h2d.Tile) {
    this.content.<field14>(x, y, this.curColor.x, this.curColor.y, this.curColor.z, a, t);
  }

  function addTransform(y: Float, sx: Float, sy: Float, r: Float, t: Float, _: h2d.Tile) {
    // addTransform@8548
    addTransform(this.content, x, y, sx, sy, r, this.curColor, t);
  }

  function draw(_: h2d.RenderContext) {
    // drawWith@8542
    this.drawWith(ctx, this);
  }

  function sync(_: h2d.RenderContext) {
    // sync@3118
    this.sync(ctx);
    if (this.visible) {
      if (this.content.buffer != null) {
      }
      if (this.content.buffer.vbuf == null) {
        this.content.xMax(h3d.$Engine.CURRENT);
      }
    }
  }

  function drawWith(obj: h2d.RenderContext, _: h2d.Drawable) {
    // triCount@8545
    var max = this.content.triCount();
    if (max == 0) {
      return;
    }
    // beginDrawBatchState@3276
    if (!ctx.beginDrawBatchState(obj)) {
      return;
    }
    var min = if (0 > this.rangeMin) {
      0;
    } else {
      this.rangeMin * 2;
    };
    if (this.rangeMax > 0) {
      if (max * 2 > this.rangeMax) {
        max = this.rangeMax * 2;
      }
    }
    if (this.content.buffer != null) {
    }
    if (this.content.buffer.vbuf == null) {
      this.content.xMax(h3d.$Engine.CURRENT);
    }
    // drawQuads@8565
    drawQuads(this.content.state, ctx, this.content.buffer, min, max - reg7);
  }
}

class h2d.TileLayerContent extends h3d.prim.Primitive {
  var tmp: hl.types.ArrayBytes_hl_F32;
  var xMin: Float;
  var yMin: Float;
  var xMax: Float;
  var yMax: Float;
  var useAllocatorLimit: Int;
  var state: h2d.impl.BatchDrawState;

  static function __constructor__(_: h2d.TileLayerContent) {
    this.useAllocatorLimit = 1024;
    // __constructor__@4485
    __constructor__(this);
    this.state = new h2d.impl.BatchDrawState@1089();
    // clear@8543
    this.clear();
  }

  function clear() {
    if (this.tmp == null) {
      if (0 > 0) {
        if (0 > new hl.types.ArrayBytes_hl_F32@34().length) {
          if (new hl.types.ArrayBytes_hl_F32@34().length <= 0 - 1) {
            // __expand@230
            new hl.types.ArrayBytes_hl_F32@34().__expand(0 - 1);
          }
          new hl.types.ArrayBytes_hl_F32@34().bytes[0 - 1 << 2] = 0;
        }
      }
      this.tmp = new hl.types.ArrayBytes_hl_F32@34();
    }
    if (this.tmp.length > 0) {
      // splice@206
    } else {
      if (0 > this.tmp.length) {
        if (this.tmp.length <= -1) {
          // __expand@230
          this.tmp.__expand(-1);
        }
        this.tmp.bytes[-1 << 2] = 0;
      }
    }
    if (this.buffer != null) {
      if (this.useAllocatorLimit > this.buffer.vertices * 8) {
        get().<field1>(this.buffer);
      } else {
        // dispose@2691
        this.buffer.dispose();
      }
    }
    this.buffer = null;
    this.xMin = $Math.POSITIVE_INFINITY;
    this.yMin = $Math.POSITIVE_INFINITY;
    this.xMax = $Math.NEGATIVE_INFINITY;
    this.yMax = $Math.NEGATIVE_INFINITY;
    // clear@8564
    this.state.clear();
  }

  function isEmpty(): Bool {
    // triCount@8545
    if (this.triCount() == 0) {
    }
    return false;
  }

  function triCount(): Int {
    if (this.buffer == null) {
      return this.tmp.length >> 4;
    }
    return this.buffer.vertices >> 1;
  }

  function addColor(y: Float, color: Float, t: h3d.Vector4Impl, _: h2d.Tile) {
    this.add(x, y, color.x, color.y, color.z, color.w, t);
  }

  function add(y: Float, r: Float, g: Float, b: Float, a: Float, t: Float, _: h2d.Tile) {
    var sx = x + t.dx;
    var sy = y + t.dy;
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
    x = x + t.dx;
    y = y + t.dy;
    this.xMin = x;
    this.yMin = y;
    x = x + t.width;
    y = y + t.height;
    this.xMax = x;
    this.yMax = y;
    if (t != null) {
      // setTexture@8562
      this.state.setTexture(t.innerTex);
    }
    this.state.tail.count = this.state.tail.count + 4;
    this.state.totalCount = this.state.totalCount + 4;
  }

  function addTransform(y: Float, sx: Float, sy: Float, r: Float, c: Float, t: h3d.Vector4Impl, _: h2d.Tile) {
    // math_cos@16700
    var ca = math_cos(r);
    // math_sin@16701
    var sa = math_sin(r);
    var hx = t.width;
    var hy = t.height;
    var dx = t.dx * sx;
    var dy = t.dy * sy;
    var px = dx * ca - dy * sa + x;
    var py = dy * ca + dx * sa + y;
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    this.xMin = px;
    this.yMin = py;
    this.xMax = px;
    this.yMax = py;
    dx = t.dx + hx * sx;
    dy = t.dy * sy;
    px = dx * ca - dy * sa + x;
    py = dy * ca + dx * sa + y;
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    this.xMin = px;
    this.yMin = py;
    this.xMax = px;
    this.yMax = py;
    dx = t.dx * sx;
    dy = t.dy + hy * sy;
    px = dx * ca - dy * sa + x;
    py = dy * ca + dx * sa + y;
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    this.xMin = px;
    this.yMin = py;
    this.xMax = px;
    this.yMax = py;
    dx = t.dx + hx * sx;
    dy = t.dy + hy * sy;
    px = dx * ca - dy * sa + x;
    py = dy * ca + dx * sa + y;
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    this.xMin = px;
    this.yMin = py;
    this.xMax = px;
    this.yMax = py;
    if (t != null) {
      // setTexture@8562
      this.state.setTexture(t.innerTex);
    }
    this.state.tail.count = this.state.tail.count + 4;
    this.state.totalCount = this.state.totalCount + 4;
  }

  function addPoint(y: Float, color: Float, _: Int) {
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    this.xMin = x;
    this.yMin = y;
    this.xMax = x;
    this.yMax = y;
  }

  function insertColor(_: Int) {
    // push@200
    // push@200
    // push@200
    // push@200
  }

  function rectColor(y: Float, w: Float, h: Float, color: Float, _: Int) {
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
    this.xMin = x;
    this.yMin = y;
    x = x + w;
    y = y + h;
    this.xMax = x;
    this.yMax = y;
    this.state.tail.count = this.state.tail.count + 4;
    this.state.totalCount = this.state.totalCount + 4;
  }

  function rectGradient(y: Float, w: Float, h: Float, ctl: Float, ctr: Int, cbl: Int, cbr: Int, _: Int) {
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
    this.xMin = x;
    this.yMin = y;
    x = x + w;
    y = y + h;
    this.xMax = x;
    this.yMax = y;
    this.state.tail.count = this.state.tail.count + 4;
    this.state.totalCount = this.state.totalCount + 4;
  }

  function fillArc(y: Float, ray: Float, c: Float, start: Int, end: Float, _: Float) {
    var arcLength = end - start;
    // math_ceil@621
    var nsegments = math_ceil(ray * 3.14 * 2 / 4);
    if (4 > nsegments) {
      nsegments = 4;
    }
    var angle = arcLength / nsegments;
    var prevX = $Math.NEGATIVE_INFINITY;
    var prevY = $Math.NEGATIVE_INFINITY;
    var _x = 0;
    var _y = 0;
    var i = 0;
    var count = 0;
    while (nsegments > i) {
      var a = start + i * angle;
      // math_cos@16700
      _x = x + math_cos(a) * ray;
      // math_sin@16701
      _y = y + math_sin(a) * ray;
      if (prevX != $Math.NEGATIVE_INFINITY) {
        // addPoint@8549
        this.addPoint(x, y, c);
        // addPoint@8549
        this.addPoint(_x, _y, c);
        // addPoint@8549
        this.addPoint(prevX, prevY, c);
        // addPoint@8549
        this.addPoint(prevX, prevY, c);
        count = count + 4;
      }
      prevX = _x;
      prevY = _y;
      i++;
    }
    // math_cos@16700
    _x = x + math_cos(end) * ray;
    // math_sin@16701
    _y = y + math_sin(end) * ray;
    // addPoint@8549
    this.addPoint(x, y, c);
    // addPoint@8549
    this.addPoint(_x, _y, c);
    // addPoint@8549
    this.addPoint(prevX, prevY, c);
    // addPoint@8549
    this.addPoint(prevX, prevY, c);
    this.state.tail.count = this.state.tail.count + count + 4;
    this.state.totalCount = this.state.totalCount + count + 4;
  }

  function fillCircle(y: Float, radius: Float, c: Float, _: Int) {
    // math_ceil@621
    var nsegments = math_ceil(radius * 3.14 * 2 / 2);
    if (3 > nsegments) {
      nsegments = 3;
    }
    var angle = $Math.PI * 2 / nsegments;
    var prevX = $Math.NEGATIVE_INFINITY;
    var prevY = $Math.NEGATIVE_INFINITY;
    var firstX = $Math.NEGATIVE_INFINITY;
    var firstY = $Math.NEGATIVE_INFINITY;
    var curX = 0;
    var curY = 0;
    var count = 0;
    while (nsegments > 0) {
      var i = 0;
      i++;
      var a = i * angle;
      // math_cos@16700
      curX = x + math_cos(a) * radius;
      // math_sin@16701
      curY = y + math_sin(a) * radius;
      if (prevX != $Math.NEGATIVE_INFINITY) {
        // addPoint@8549
        this.addPoint(x, y, c);
        // addPoint@8549
        this.addPoint(curX, curY, c);
        // addPoint@8549
        this.addPoint(prevX, prevY, c);
        // addPoint@8549
        this.addPoint(x, y, c);
        count = count + 4;
      }
      if (firstX == $Math.NEGATIVE_INFINITY) {
        firstX = curX;
        firstY = curY;
      }
      prevX = firstX;
      prevY = firstY;
    }
    // addPoint@8549
    this.addPoint(x, y, c);
    // addPoint@8549
    this.addPoint(prevX, prevY, c);
    // addPoint@8549
    this.addPoint(firstX, firstY, c);
    // addPoint@8549
    this.addPoint(x, y, c);
    this.state.tail.count = this.state.tail.count + count + 4;
    this.state.totalCount = this.state.totalCount + count + 4;
  }

  function circle(y: Float, ray: Float, size: Float, c: Float, _: Int) {
    // math_ceil@621
    var nsegments = math_ceil(ray * 3.14 * 2 / 2);
    if (3 > nsegments) {
      nsegments = 3;
    }
    var ray1 = ray - size;
    var angle = $Math.PI * 2 / nsegments;
    var prevX = $Math.NEGATIVE_INFINITY;
    var prevY = $Math.NEGATIVE_INFINITY;
    var prevX1 = $Math.NEGATIVE_INFINITY;
    var prevY1 = $Math.NEGATIVE_INFINITY;
    var count = 0;
    while (nsegments > 0) {
      var i = 0;
      i++;
      var a = i * angle;
      // math_cos@16700
      var _x = x + math_cos(a) * ray;
      // math_sin@16701
      var _y = y + math_sin(a) * ray;
      // math_cos@16700
      var _x1 = x + math_cos(a) * ray1;
      // math_sin@16701
      var _y1 = y + math_sin(a) * ray1;
      if (prevX != $Math.NEGATIVE_INFINITY) {
        // addPoint@8549
        this.addPoint(_x, _y, c);
        // addPoint@8549
        this.addPoint(prevX, prevY, c);
        // addPoint@8549
        this.addPoint(_x1, _y1, c);
        // addPoint@8549
        this.addPoint(prevX1, prevY1, c);
        count = count + 4;
      }
      prevX = _x;
      prevY = _y;
      prevX1 = _x1;
      prevY1 = _y1;
    }
    this.state.tail.count = this.state.tail.count + count;
    this.state.totalCount = this.state.totalCount + count;
  }

  function arc(y: Float, ray: Float, size: Float, start: Float, end: Float, c: Float, _: Int) {
    var arcLength = end - start;
    // math_ceil@621
    var nsegments = math_ceil(ray * 3.14 * 2 / 4);
    if (3 > nsegments) {
      nsegments = 3;
    }
    var ray1 = ray - size;
    var angle = arcLength / nsegments;
    var prevX = $Math.NEGATIVE_INFINITY;
    var prevY = $Math.NEGATIVE_INFINITY;
    var prevX1 = $Math.NEGATIVE_INFINITY;
    var prevY1 = $Math.NEGATIVE_INFINITY;
    var _x = 0;
    var _y = 0;
    var _x1 = 0;
    var _y1 = 0;
    var count = 0;
    while (nsegments > 0) {
      var i = 0;
      i++;
      var a = start + i * angle;
      // math_cos@16700
      _x = x + math_cos(a) * ray;
      // math_sin@16701
      _y = y + math_sin(a) * ray;
      // math_cos@16700
      _x1 = x + math_cos(a) * ray1;
      // math_sin@16701
      _y1 = y + math_sin(a) * ray1;
      if (prevX != $Math.NEGATIVE_INFINITY) {
        // addPoint@8549
        this.addPoint(_x, _y, c);
        // addPoint@8549
        this.addPoint(prevX, prevY, c);
        // addPoint@8549
        this.addPoint(_x1, _y1, c);
        // addPoint@8549
        this.addPoint(prevX1, prevY1, c);
        count = count + 4;
      }
      prevX = _x;
      prevY = _y;
      prevX1 = _x1;
      prevY1 = _y1;
    }
    // math_cos@16700
    _x = x + math_cos(end) * ray;
    // math_sin@16701
    _y = y + math_sin(end) * ray;
    // math_cos@16700
    _x1 = x + math_cos(end) * ray1;
    // math_sin@16701
    _y1 = y + math_sin(end) * ray1;
    // addPoint@8549
    this.addPoint(_x, _y, c);
    // addPoint@8549
    this.addPoint(prevX, prevY, c);
    // addPoint@8549
    this.addPoint(_x1, _y1, c);
    // addPoint@8549
    this.addPoint(prevX1, prevY1, c);
    this.state.tail.count = this.state.tail.count + count + 4;
    this.state.totalCount = this.state.totalCount + count + 4;
  }

  function alloc(_: h3d.Engine) {
    if (this.tmp == null) {
      // clear@8543
      this.clear();
    }
    if (this.tmp.length > 0) {
      if (this.useAllocatorLimit > this.tmp.length) {
        // ofFloats@4503
      } else {
        // ofFloats@2744
      }
      this.buffer = ofFloats(this.tmp, get_XY_UV_RGBA(), null);
    }
  }

  function dispose() {
    if (this.buffer != null) {
      if (this.useAllocatorLimit > this.buffer.vertices * 8) {
        get().<field1>(this.buffer);
      } else {
        // dispose@2691
        this.buffer.dispose();
      }
      this.buffer = null;
    }
    // dispose@4480
    this.dispose();
  }

  function flush() {
    if (this.buffer != null) {
    }
    if (this.buffer.vbuf == null) {
      this.alloc(h3d.$Engine.CURRENT);
    }
  }

  function doRender(min: h2d.RenderContext, len: Int, _: Int) {
    if (this.buffer != null) {
    }
    if (this.buffer.vbuf == null) {
      this.alloc(h3d.$Engine.CURRENT);
    }
    // drawQuads@8565
    drawQuads(this.state, ctx, this.buffer, min, len);
  }
}

class h2d.$TileLayerContent extends hl.Class {

  dynamic function __constructor__() {
    this.useAllocatorLimit = 1024;
    // __constructor__@4485
    __constructor__(this);
    this.state = new h2d.impl.BatchDrawState@1089();
    // clear@8543
    this.clear();
  }
}

class h2d.$TileGroup extends hl.Class {

  dynamic function __constructor__(parent: h2d.Tile, _: h2d.Object) {
    // __constructor__@3463
    __constructor__(this, parent);
    this.tile = t;
    this.rangeMax = -1;
    this.rangeMin = -1;
    this.curColor = new h3d.Vector4Impl@323(1, 1, 1, 1);
    this.content = new h2d.TileLayerContent@1088();
  }
}

