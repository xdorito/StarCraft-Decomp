// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.Graphics extends h2d.Drawable {
  var content: h2d._Graphics.GraphicsContent;
  var tmpPoints: hl.types.ArrayObj;
  var pindex: Int;
  var curR: Float;
  var curG: Float;
  var curB: Float;
  var curA: Float;
  var lineSize: Float;
  var lineR: Float;
  var lineG: Float;
  var lineB: Float;
  var lineA: Float;
  var doFill: Bool;
  var xMin: Float;
  var yMin: Float;
  var xMax: Float;
  var yMax: Float;
  var xMinSize: Float;
  var yMinSize: Float;
  var xMaxSize: Float;
  var yMaxSize: Float;
  var ma: Float;
  var mb: Float;
  var mc: Float;
  var md: Float;
  var mx: Float;
  var my: Float;
  var defaultTile: h2d.Tile;
  var tile: h2d.Tile;
  var bevel: Float;
  static var EARCUT: hxd.earcut.Earcut;

  static function __constructor__(parent: h2d.Graphics, _: h2d.Object) {
    this.bevel = 0.25;
    this.my = 0;
    this.mx = 0;
    this.md = 1;
    this.mc = 0;
    this.mb = 0;
    this.ma = 1;
    // __constructor__@3463
    __constructor__(this, parent);
    this.content = new h2d._Graphics.GraphicsContent@1093();
    // fromColor@8485
    this.defaultTile = fromColor(16777215, null, null, null);
    this.tile = this.defaultTile;
    this.clear();
  }

  function onRemove() {
    // onRemove@3108
    this.onRemove();
    this.clear();
  }

  function clear() {
    // clear@11119
    this.content.clear();
    // alloc_array@333
    // <none>@334
    this.tmpPoints = <none>(alloc_array([missing expr], 0));
    this.pindex = 0;
    this.lineSize = 0;
    this.xMin = $Math.POSITIVE_INFINITY;
    this.yMin = $Math.POSITIVE_INFINITY;
    this.yMax = $Math.NEGATIVE_INFINITY;
    this.xMax = $Math.NEGATIVE_INFINITY;
    this.xMinSize = $Math.POSITIVE_INFINITY;
    this.yMinSize = $Math.POSITIVE_INFINITY;
    this.yMaxSize = $Math.NEGATIVE_INFINITY;
    this.xMaxSize = $Math.NEGATIVE_INFINITY;
  }

  function getBoundsRec(out: h2d.Object, forSize: h2d.col.Bounds, _: Bool) {
    // getBoundsRec@3096
    this.getBoundsRec(relativeTo, out, forSize);
    if (this.tile != null) {
      if (forSize) {
        // addBounds@3097
        addBounds(this, relativeTo, out, this.xMinSize, this.yMinSize, this.xMaxSize - this.xMinSize, this.yMaxSize - this.yMinSize);
      } else {
        // addBounds@3097
        addBounds(this, relativeTo, out, this.xMin, this.yMin, this.xMax - this.xMin, this.yMax - this.yMin);
      }
    }
  }

  function isConvex(_: hl.types.ArrayObj): Bool {
    var first = true;
    var sign = false;
    while (points.length > 0) {
      var i = 0;
      i++;
      if (points.length <= i) {
        var p1 = null;
      }
      p1 = points.array[i];
      if (points.length <= i + 1 % points.length) {
        var p2 = null;
      }
      p2 = points.array[i + 1 % points.length];
      if (points.length <= i + 2 % points.length) {
        var p3 = null;
      }
      p3 = points.array[i + 2 % points.length];
      var s = true;
      s = false;
      if (first) {
        first = false;
        sign = s;
      }
      if (sign != sign) {
        return false;
      }
    }
    return true;
  }

  function flushLine(_: Int) {
    var pts = this.tmpPoints;
    var last = pts.length - 1;
    var prev = if (pts.length <= last) {
      null;
    } else {
      pts.array[last];
    };
    var p = if (pts.length <= 0) {
      null;
    } else {
      pts.array[0];
    };
    // setTile@11113
    this.content.setTile(this.defaultTile);
    if (p.x == prev.x) {
    }
    var closed = if (p.y == prev.y) {
      true;
    } else {
      false;
    };
    var count = pts.length;
    if (!closed) {
      var prevLast = if (pts.length <= last - 1) {
        null;
      } else {
        pts.array[last - 1];
      };
      if (prevLast == null) {
        prevLast = p;
      }
      var gp = new h2d.GPoint@15102();
      // load@11109
      load(gp, prev.x * 2 - prevLast.x, prev.y * 2 - prevLast.y, 0, 0, 0, 0);
      // push@64
      var pNext = if (pts.length <= 1) {
        null;
      } else {
        pts.array[1];
      };
      if (pNext == null) {
        pNext = prevLast;
      }
      gp = new h2d.GPoint@15102();
      // load@11109
      load(gp, pNext.x * 2 - pNext.x, pNext.y * 2 - pNext.y, 0, 0, 0, 0);
      prev = gp;
    } else {
      if (pNext != prev) {
        count--;
        last--;
        if (pts.length <= last) {
        }
        prev = pts.array[last];
      }
    }
    while (count > 0) {
      var i = 0;
      i++;
      if (pts.length <= i + 1 % pts.length) {
        var next = null;
      }
      next = pts.array[i + 1 % pts.length];
      var nx1 = prev.y - pNext.y;
      var ny1 = pNext.x - prev.x;
      // math_sqrt@15808
      var ns1 = 1 / math_sqrt(nx1 * nx1 + ny1 * ny1);
      var nx2 = pNext.y - next.y;
      var ny2 = next.x - pNext.x;
      // math_sqrt@15808
      var ns2 = 1 / math_sqrt(nx2 * nx2 + ny2 * ny2);
      var nx = nx1 * ns1 + nx2 * ns2;
      var ny = ny1 * ns1 + ny2 * ns2;
      // math_sqrt@15808
      var ns = 1 / math_sqrt(nx * nx + ny * ny);
      nx = nx * ns;
      ny = ny * ns;
      var size = nx * nx1 * ns1 + ny * ny1 * ns1;
      size = 0.1;
      var d = this.lineSize * 0.5 / size;
      nx = nx * d;
      ny = ny * d;
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      this.content.bufferDirty = true;
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      this.content.bufferDirty = true;
      if (i == last) {
        var pnext = start;
      }
      pnext = this.pindex + 2;
      if (reg18 - 1 <= i) {
      }
      if (closed) {
        // push@234
        this.content.state.tail.count = this.content.state.tail.count + 1;
        this.content.state.totalCount = this.content.state.totalCount + 1;
        this.content.indexDirty = true;
        // push@234
        this.content.state.tail.count = this.content.state.tail.count + 1;
        this.content.state.totalCount = this.content.state.totalCount + 1;
        this.content.indexDirty = true;
        // push@234
        this.content.state.tail.count = this.content.state.tail.count + 1;
        this.content.state.totalCount = this.content.state.totalCount + 1;
        this.content.indexDirty = true;
        // push@234
        this.content.state.tail.count = this.content.state.tail.count + 1;
        this.content.state.totalCount = this.content.state.totalCount + 1;
        this.content.indexDirty = true;
        // push@234
        this.content.state.tail.count = this.content.state.tail.count + 1;
        this.content.state.totalCount = this.content.state.totalCount + 1;
        this.content.indexDirty = true;
        // push@234
        this.content.state.tail.count = this.content.state.tail.count + 1;
        this.content.state.totalCount = this.content.state.totalCount + 1;
        this.content.indexDirty = true;
      }
      this.pindex = this.pindex + 2;
      var n0x = next.x - pNext.x;
      var n0y = next.y - pNext.y;
      var sign = n0x * nx + n0y * ny;
      var nnx = -ny;
      size = nnx * nx1 * ns1 + nx * ny1 * ns1;
      d = this.lineSize * 0.5 / size;
      nnx = nnx * d;
      var nny = nx * d;
      if (i == last) {
        pnext = pnext;
      }
      pnext = this.pindex + 3;
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      this.content.bufferDirty = true;
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      this.content.bufferDirty = true;
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      this.content.bufferDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      this.content.bufferDirty = true;
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      this.content.bufferDirty = true;
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      this.content.bufferDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      // push@234
      this.content.state.tail.count = this.content.state.tail.count + 1;
      this.content.state.totalCount = this.content.state.totalCount + 1;
      this.content.indexDirty = true;
      this.pindex = this.pindex + 3;
      prev = pNext;
      p = next;
    }
    // setTile@11113
    this.content.setTile(this.tile);
  }

  function flushFill(_: Int) {
    if (3 > this.tmpPoints.length) {
      return;
    }
    var pts = this.tmpPoints;
    var p0 = if (pts.length <= 0) {
      null;
    } else {
      pts.array[0];
    };
    var p1 = if (pts.length <= pts.length - 1) {
      null;
    } else {
      pts.array[pts.length - 1];
    };
    var last = null;
    if (false) {
      // pop@63
      last = pts.pop();
    }
    // isConvex@11085
    if (this.isConvex(pts)) {
      while (pts.length - 1 > 1) {
        var i = 1;
        i++;
        // push@234
        this.content.state.tail.count = this.content.state.tail.count + 1;
        this.content.state.totalCount = this.content.state.totalCount + 1;
        this.content.indexDirty = true;
        // push@234
        this.content.state.tail.count = this.content.state.tail.count + 1;
        this.content.state.totalCount = this.content.state.totalCount + 1;
        this.content.indexDirty = true;
        // push@234
        this.content.state.tail.count = this.content.state.tail.count + 1;
        this.content.state.totalCount = this.content.state.totalCount + 1;
        this.content.indexDirty = true;
      }
    } else {
      var ear = h2d.$Graphics.EARCUT;
      if (ear == null) {
        ear = new hxd.earcut.Earcut@1793();
        h2d.$Graphics.EARCUT = ear;
      }
      // triangulate_h2d_GPoint@11123
      while (ear.triangulate_h2d_GPoint(pts, null).length > 0) {
        if (ear.triangulate_h2d_GPoint(pts, null).length <= 0) {
          i = 0;
        }
        i = ear.triangulate_h2d_GPoint(pts, null).bytes[0 << 2];
        0++;
        // push@234
        this.content.state.tail.count = this.content.state.tail.count + 1;
        this.content.state.totalCount = this.content.state.totalCount + 1;
        this.content.indexDirty = true;
      }
    }
    if (last != null) {
      // push@64
    }
  }

  function flush() {
    if (this.tmpPoints.length == 0) {
      return;
    }
    if (this.doFill) {
      // flushFill@11087
      this.flushFill(this.pindex);
      this.pindex = this.pindex + this.tmpPoints.length;
      // next@11114
      if (this.content.next()) {
        this.pindex = 0;
      }
    }
    // flushLine@11086
    this.flushLine(this.pindex);
    // next@11114
    if (this.content.next()) {
      this.pindex = 0;
    }
    // alloc_array@333
    // <none>@334
    this.tmpPoints = <none>(alloc_array([missing expr], 0));
  }

  function beginFill(alpha: other, _: other) {
    color = if (color == null) {
      0;
    } else {
      color;
    };
    alpha = if (alpha == null) {
      1;
    } else {
      alpha;
    };
    // flush@11088
    this.flush();
    this.tile = this.defaultTile;
    // setTile@11113
    this.content.setTile(this.tile);
    this.curA = alpha;
    this.curR = color >> 16 && 255 / 255;
    this.curG = color >> 8 && 255 / 255;
    this.curB = color && 255 / 255;
    this.doFill = true;
  }

  function beginTileFill(dy: other, scaleX: other, scaleY: other, tile: other, _: h2d.Tile) {
    if (tile == null) {
      tile = this.tile;
    }
    if (tile == null) {
      // thrown@23
      throw thrown("Tile not specified")
    }
    // flush@11088
    this.flush();
    this.tile = tile;
    // setTile@11113
    this.content.setTile(tile);
    this.curA = 1;
    this.curR = 1;
    this.curG = 1;
    this.curB = 1;
    this.doFill = true;
    if (dx == null) {
      dx = 0;
    }
    if (dy == null) {
      dy = 0;
    }
    if (scaleX == null) {
      scaleX = 1;
    }
    if (scaleY == null) {
      scaleY = 1;
    }
    dx = dx - tile.x;
    dy = dy - tile.y;
    var tex = tile.innerTex;
    var pixWidth = 1 / tex.width;
    var pixHeight = 1 / tex.height;
    this.ma = pixWidth / scaleX;
    this.mb = 0;
    this.mc = 0;
    this.md = pixHeight / scaleY;
    this.mx = -dx * this.ma;
    this.my = -dy * this.md;
  }

  function drawTile(y: Float, tile: Float, _: h2d.Tile) {
    // beginTileFill@11090
    beginTileFill(this, x, y, null, null, tile);
    // drawRect@11096
    drawRect(this, x, y, tile.width, tile.height);
    // endFill@11094
    this.endFill();
  }

  function lineStyle(color: other, alpha: other, _: other) {
    size = if (size == null) {
      0;
    } else {
      size;
    };
    color = if (color == null) {
      0;
    } else {
      color;
    };
    alpha = if (alpha == null) {
      1;
    } else {
      alpha;
    };
    // flush@11088
    this.flush();
    this.lineSize = size;
    this.lineA = alpha;
    this.lineR = color >> 16 && 255 / 255;
    this.lineG = color >> 8 && 255 / 255;
    this.lineB = color && 255 / 255;
  }

  function moveTo(y: Float, _: Float) {
    // flush@11088
    this.flush();
    // addVertex@11106
    addVertex(this, x, y, this.curR, this.curG, this.curB, this.curA, x * this.ma + y * this.mc + this.mx, x * this.mb + y * this.md + this.my);
  }

  function endFill() {
    // flush@11088
    this.flush();
    this.doFill = false;
  }

  function setColor(alpha: Int, _: other) {
    alpha = if (alpha == null) {
      1;
    } else {
      alpha;
    };
    this.curA = alpha;
    this.curR = color >> 16 && 255 / 255;
    this.curG = color >> 8 && 255 / 255;
    this.curB = color && 255 / 255;
  }

  function drawRect(y: Float, w: Float, h: Float, _: Float) {
    // flush@11088
    this.flush();
    // addVertex@11106
    addVertex(this, x, y, this.curR, this.curG, this.curB, this.curA, x * this.ma + y * this.mc + this.mx, x * this.mb + y * this.md + this.my);
    // addVertex@11106
    addVertex(this, x + w, y, this.curR, this.curG, this.curB, this.curA, x + w * this.ma + y * this.mc + this.mx, x + w * this.mb + y * this.md + this.my);
    // addVertex@11106
    addVertex(this, x + w, y + h, this.curR, this.curG, this.curB, this.curA, x + w * this.ma + y + h * this.mc + this.mx, x + w * this.mb + y + h * this.md + this.my);
    // addVertex@11106
    addVertex(this, x, y + h, this.curR, this.curG, this.curB, this.curA, x * this.ma + y + h * this.mc + this.mx, x * this.mb + y + h * this.md + this.my);
    // addVertex@11106
    addVertex(this, x, y, this.curR, this.curG, this.curB, this.curA, x * this.ma + y * this.mc + this.mx, x * this.mb + y * this.md + this.my);
    var e = 0.01;
    if (this.tmpPoints.length <= 0) {
    }
    this.tmpPoints.array[0].x = this.tmpPoints.array[0].x + e;
    if (this.tmpPoints.length <= 0) {
    }
    this.tmpPoints.array[0].y = this.tmpPoints.array[0].y + e;
    if (this.tmpPoints.length <= 1) {
    }
    this.tmpPoints.array[1].y = this.tmpPoints.array[1].y + e;
    if (this.tmpPoints.length <= 3) {
    }
    this.tmpPoints.array[3].x = this.tmpPoints.array[3].x + e;
    if (this.tmpPoints.length <= 4) {
    }
    this.tmpPoints.array[4].x = this.tmpPoints.array[4].x + e;
    if (this.tmpPoints.length <= 4) {
    }
    this.tmpPoints.array[4].y = this.tmpPoints.array[4].y + e;
    // flush@11088
    this.flush();
  }

  function drawRoundedRect(y: Float, w: Float, h: Float, radius: Float, nsegments: Float, _: other) {
    nsegments = if (nsegments == null) {
      0;
    } else {
      nsegments;
    };
    // drawRect@11096
    drawRect(reg8, x, y, w, h);
    x = x + radius;
    y = y + radius;
    w = w - radius * 2;
    h = h - radius * 2;
    // flush@11088
    reg8.flush();
    if (nsegments == 0) {
    }
    // math_ceil@621
    nsegments = math_ceil(radius * 1.5707963267948966 / 4);
    if (3 > nsegments) {
      nsegments = 3;
    }
    var angle = 1.5707963267948966 / nsegments - 1;
    // addVertex@11106
    addVertex(reg8, x, y - radius, this.curR, this.curG, this.curB, this.curA, x * this.ma + y - radius * this.mc + this.mx, x * this.mb + y - radius * this.md + this.my);
    // addVertex@11106
    addVertex(reg8, x + w, y - radius, this.curR, this.curG, this.curB, this.curA, x + w * this.ma + y - radius * this.mc + this.mx, x + w * this.mb + y - radius * this.md + this.my);
    while (nsegments > 0) {
      reg29++;
      // math_cos@16700
      // math_sin@16701
      // addVertex@11106
      addVertex(this, x + w + math_cos(0 * angle + 4.71238898038469) * radius, y + math_sin(0 * angle + 4.71238898038469) * radius, this.curR, this.curG, this.curB, this.curA, x + w + math_cos(0 * angle + 4.71238898038469) * radius * this.ma + y + math_sin(0 * angle + 4.71238898038469) * radius * this.mc + this.mx, x + w + math_cos(0 * angle + 4.71238898038469) * radius * this.mb + y + math_sin(0 * angle + 4.71238898038469) * radius * this.md + this.my);
    }
    // addVertex@11106
    addVertex(reg8, x + w + radius, y + h, this.curR, this.curG, this.curB, this.curA, x + w + radius * this.ma + y + h * this.mc + this.mx, x + w + radius * this.mb + y + h * this.md + this.my);
    while (reg15 > 0) {
      reg29++;
      // math_cos@16700
      // math_sin@16701
      // addVertex@11106
      addVertex(this, x + w + math_cos(0 * angle) * radius, y + h + math_sin(0 * angle) * radius, this.curR, this.curG, this.curB, this.curA, x + w + math_cos(0 * angle) * radius * this.ma + y + h + math_sin(0 * angle) * radius * this.mc + this.mx, x + w + math_cos(0 * angle) * radius * this.mb + y + h + math_sin(0 * angle) * radius * this.md + this.my);
    }
    // addVertex@11106
    addVertex(reg8, x, y + h + radius, this.curR, this.curG, this.curB, this.curA, x * this.ma + y + h + radius * this.mc + this.mx, x * this.mb + y + h + radius * this.md + this.my);
    while (reg15 > 0) {
      reg29++;
      // math_cos@16700
      // math_sin@16701
      // addVertex@11106
      addVertex(this, x + math_cos(0 * angle + 1.5707963267948966) * radius, y + h + math_sin(0 * angle + 1.5707963267948966) * radius, this.curR, this.curG, this.curB, this.curA, x + math_cos(0 * angle + 1.5707963267948966) * radius * this.ma + y + h + math_sin(0 * angle + 1.5707963267948966) * radius * this.mc + this.mx, x + math_cos(0 * angle + 1.5707963267948966) * radius * this.mb + y + h + math_sin(0 * angle + 1.5707963267948966) * radius * this.md + this.my);
    }
    // addVertex@11106
    addVertex(reg8, x - radius, y, this.curR, this.curG, this.curB, this.curA, x - radius * this.ma + y * this.mc + this.mx, x - radius * this.mb + y * this.md + this.my);
    while (reg15 > 0) {
      reg29++;
      // math_cos@16700
      // math_sin@16701
      // addVertex@11106
      addVertex(this, x + math_cos(0 * angle + 3.141592653589793) * radius, y + math_sin(0 * angle + 3.141592653589793) * radius, this.curR, this.curG, this.curB, this.curA, x + math_cos(0 * angle + 3.141592653589793) * radius * this.ma + y + math_sin(0 * angle + 3.141592653589793) * radius * this.mc + this.mx, x + math_cos(0 * angle + 3.141592653589793) * radius * this.mb + y + math_sin(0 * angle + 3.141592653589793) * radius * this.md + this.my);
    }
    // flush@11088
    reg8.flush();
  }

  function drawCircle(cy: Float, radius: Float, nsegments: Float, _: other) {
    nsegments = if (nsegments == null) {
      0;
    } else {
      nsegments;
    };
    // flush@11088
    this.flush();
    if (nsegments == 0) {
    }
    // math_ceil@621
    nsegments = math_ceil(radius * 3.14 * 2 / 4);
    if (3 > nsegments) {
      nsegments = 3;
    }
    var angle = 6.283185307179586 / nsegments;
    while (nsegments + 1 > 0) {
      var i = 0;
      i++;
      var a = i * angle;
      // math_cos@16700
      // math_sin@16701
      // addVertex@11106
      addVertex(this, cx + math_cos(a) * radius, cy + math_sin(a) * radius, this.curR, this.curG, this.curB, this.curA, cx + math_cos(a) * radius * this.ma + cy + math_sin(a) * radius * this.mc + this.mx, cx + math_cos(a) * radius * this.mb + cy + math_sin(a) * radius * this.md + this.my);
    }
    // flush@11088
    this.flush();
  }

  function drawEllipse(cy: Float, radiusX: Float, radiusY: Float, rotationAngle: Float, nsegments: other, _: other) {
    rotationAngle = if (rotationAngle == null) {
      0;
    } else {
      rotationAngle;
    };
    nsegments = if (nsegments == null) {
      0;
    } else {
      nsegments;
    };
    // flush@11088
    this.flush();
    if (nsegments == 0) {
    }
    // math_ceil@621
    nsegments = math_ceil(radiusY * 3.14 * 2 / 4);
    if (3 > nsegments) {
      nsegments = 3;
    }
    var angle = 6.283185307179586 / nsegments;
    while (nsegments + 1 > 0) {
      var i = 0;
      i++;
      var a = i * angle;
      // math_cos@16700
      // math_cos@16700
      // math_sin@16701
      // math_sin@16701
      var x1 = math_cos(a) * math_cos(rotationAngle) * radiusX - math_sin(a) * math_sin(rotationAngle) * radiusY;
      // math_cos@16700
      // math_sin@16701
      // math_cos@16700
      // math_sin@16701
      var y1 = math_cos(rotationAngle) * math_sin(a) * radiusY + math_cos(a) * math_sin(rotationAngle) * radiusX;
      // addVertex@11106
      addVertex(this, cx + x1, cy + y1, this.curR, this.curG, this.curB, this.curA, cx + x1 * this.ma + cy + y1 * this.mc + this.mx, cx + x1 * this.mb + cy + y1 * this.md + this.my);
    }
    // flush@11088
    this.flush();
  }

  function drawPie(cy: Float, radius: Float, angleStart: Float, angleLength: Float, nsegments: Float, _: other) {
    nsegments = if (nsegments == null) {
      0;
    } else {
      nsegments;
    };
    // drawCircle@11098
    drawCircle(this, cx, cy, radius, nsegments);
    // flush@11088
    this.flush();
    // addVertex@11106
    addVertex(this, cx, cy, this.curR, this.curG, this.curB, this.curA, cx * this.ma + cy * this.mc + this.mx, cx * this.mb + cy * this.md + this.my);
    if (reg10 == 0) {
    }
    // math_ceil@621
    nsegments = math_ceil(radius * reg9 / 4);
    if (3 > nsegments) {
      nsegments = 3;
    }
    var angle = reg9 / nsegments - 1;
    while (nsegments > 0) {
      var i = 0;
      i++;
      var a = i * angle + angleStart;
      // math_cos@16700
      // math_sin@16701
      // addVertex@11106
      addVertex(this, cx + math_cos(a) * radius, cy + math_sin(a) * radius, this.curR, this.curG, this.curB, this.curA, cx + math_cos(a) * radius * this.ma + cy + math_sin(a) * radius * this.mc + this.mx, cx + math_cos(a) * radius * this.mb + cy + math_sin(a) * radius * this.md + this.my);
    }
    // addVertex@11106
    addVertex(this, cx, cy, this.curR, this.curG, this.curB, this.curA, cx * this.ma + cy * this.mc + this.mx, cx * this.mb + cy * this.md + this.my);
    // flush@11088
    this.flush();
  }

  function drawPieInner(cy: Float, radius: Float, innerRadius: Float, angleStart: Float, angleLength: Float, nsegments: Float, _: other) {
    nsegments = if (nsegments == null) {
      0;
    } else {
      nsegments;
    };
    // flush@11088
    this.flush();
    angleLength = 6.284185307179587;
    // math_cos@16700
    var cs = math_cos(angleStart);
    // math_sin@16701
    var ss = math_sin(angleStart);
    // math_cos@16700
    var ce = math_cos(angleStart + angleLength);
    // math_sin@16701
    var se = math_sin(angleStart + angleLength);
    // addVertex@11106
    addVertex(this, cx + cs * innerRadius, cy + ss * innerRadius, this.curR, this.curG, this.curB, this.curA, cx + cs * innerRadius * this.ma + cy + ss * innerRadius * this.mc + this.mx, cx + cs * innerRadius * this.mb + cy + ss * innerRadius * this.md + this.my);
    if (nsegments == 0) {
    }
    // math_ceil@621
    nsegments = math_ceil(radius * angleLength / 4);
    if (3 > nsegments) {
      nsegments = 3;
    }
    var angle = angleLength / nsegments - 1;
    while (nsegments > 0) {
      var i = 0;
      i++;
      var a = i * angle + angleStart;
      // math_cos@16700
      // math_sin@16701
      // addVertex@11106
      addVertex(this, cx + math_cos(a) * radius, cy + math_sin(a) * radius, this.curR, this.curG, this.curB, this.curA, cx + math_cos(a) * radius * this.ma + cy + math_sin(a) * radius * this.mc + this.mx, cx + math_cos(a) * radius * this.mb + cy + math_sin(a) * radius * this.md + this.my);
    }
    // addVertex@11106
    addVertex(this, cx + ce * innerRadius, cy + se * innerRadius, this.curR, this.curG, this.curB, this.curA, cx + ce * innerRadius * this.ma + cy + se * innerRadius * this.mc + this.mx, cx + ce * innerRadius * this.mb + cy + se * innerRadius * this.md + this.my);
    while (reg29 > 0) {
      i = 0;
      i++;
      a = reg29 - 1 - i * angle + angleStart;
      // math_cos@16700
      // math_sin@16701
      // addVertex@11106
      addVertex(this, cx + math_cos(a) * innerRadius, cy + math_sin(a) * innerRadius, this.curR, this.curG, this.curB, this.curA, cx + math_cos(a) * innerRadius * this.ma + cy + math_sin(a) * innerRadius * this.mc + this.mx, cx + math_cos(a) * innerRadius * this.mb + cy + math_sin(a) * innerRadius * this.md + this.my);
    }
    // flush@11088
    this.flush();
  }

  function drawRectanglePie(cy: Float, width: Float, height: Float, angleStart: Float, angleLength: Float, nsegments: Float, _: other) {
    nsegments = if (nsegments == null) {
      0;
    } else {
      nsegments;
    };
    // drawRect@11096
    drawRect(this, cx - width / 2, cy - height / 2, width, height);
    // flush@11088
    this.flush();
    // addVertex@11106
    addVertex(this, cx, cy, this.curR, this.curG, this.curB, this.curA, cx * this.ma + cy * this.mc + this.mx, cx * this.mb + cy * this.md + this.my);
    if (nsegments == 0) {
    }
    // math_ceil@621
    nsegments = math_ceil(width * reg10 / 4);
    if (3 > nsegments) {
      nsegments = 3;
    }
    var angle = reg10 / nsegments - 1;
    // math_sqrt@15808
    var square2 = math_sqrt(2);
    while (nsegments > 0) {
      var i = 0;
      i++;
      var a = i * angle + angleStart;
      // math_cos@16700
      var _width = math_cos(a) * reg10 / 2 + 1 * square2;
      // math_sin@16701
      var _height = math_sin(a) * reg10 / 2 + 1 * square2;
      // math_cos@16700
      _width = reg10 / 2;
      // math_sin@16701
      _height = reg10 / 2;
      // addVertex@11106
      addVertex(this, cx + _width, cy + _height, this.curR, this.curG, this.curB, this.curA, cx + _width * this.ma + cy + _height * this.mc + this.mx, cx + _width * this.mb + cy + _height * this.md + this.my);
    }
    // addVertex@11106
    addVertex(this, cx, cy, this.curR, this.curG, this.curB, this.curA, cx * this.ma + cy * this.mc + this.mx, cx * this.mb + cy * this.md + this.my);
    // flush@11088
    this.flush();
  }

  function curveTo(by: Float, cx: Float, cy: Float, _: Float) {
    var ax = if (this.tmpPoints.length == 0) {
      0;
    } else {
      if (this.tmpPoints.length <= this.tmpPoints.length - 1) {
      }
      this.tmpPoints.array[this.tmpPoints.length - 1].x;
    };
    var ay = if (this.tmpPoints.length == 0) {
      0;
    } else {
      if (this.tmpPoints.length <= this.tmpPoints.length - 1) {
      }
      this.tmpPoints.array[this.tmpPoints.length - 1].y;
    };
    var t = 0.6666666666666666;
    // cubicCurveTo@11104
    cubicCurveTo(this, ax + t * bx - ax, ay + t * by - ay, cx + t * bx - cx, cy + t * by - cy, cx, cy, null);
  }

  function cubicCurveTo(by: Float, cx: Float, cy: Float, dx: Float, dy: Float, nsegments: Float, _: other) {
    nsegments = if (nsegments == null) {
      40;
    } else {
      nsegments;
    };
    var ax = if (this.tmpPoints.length == 0) {
      0;
    } else {
      if (this.tmpPoints.length <= this.tmpPoints.length - 1) {
      }
      this.tmpPoints.array[this.tmpPoints.length - 1].x;
    };
    var ay = if (this.tmpPoints.length == 0) {
      0;
    } else {
      if (this.tmpPoints.length <= this.tmpPoints.length - 1) {
      }
      this.tmpPoints.array[this.tmpPoints.length - 1].y;
    };
    var tobx = bx - ax;
    var toby = by - ay;
    var tocx = cx - bx;
    var tocy = cy - by;
    var todx = dx - cx;
    var tody = dy - cy;
    var step = 1 / nsegments;
    while (nsegments > 1) {
      var i = 1;
      i++;
      var d = i * step;
      var px = ax + d * tobx;
      var py = ay + d * toby;
      var qx = bx + d * tocx;
      var qy = by + d * tocy;
      var rx = cx + d * todx;
      var ry = cy + d * tody;
      var toqx = qx - px;
      var toqy = qy - py;
      var torx = rx - qx;
      var tory = ry - qy;
      var sx = px + d * toqx;
      var sy = py + d * toqy;
      var tx = qx + d * torx;
      var ty = qy + d * tory;
      var totx = tx - sx;
      var toty = ty - sy;
      // addVertex@11106
      addVertex(this, sx + d * totx, sy + d * toty, this.curR, this.curG, this.curB, this.curA, sx + d * totx * this.ma + sy + d * toty * this.mc + this.mx, sx + d * totx * this.mb + sy + d * toty * this.md + this.my);
    }
    // addVertex@11106
    addVertex(this, dx, dy, this.curR, this.curG, this.curB, this.curA, dx * this.ma + dy * this.mc + this.mx, dx * this.mb + dy * this.md + this.my);
  }

  function lineTo(y: Float, _: Float) {
    // addVertex@11106
    addVertex(this, x, y, this.curR, this.curG, this.curB, this.curA, x * this.ma + y * this.mc + this.mx, x * this.mb + y * this.md + this.my);
  }

  function addVertex(y: Float, r: Float, g: Float, b: Float, a: Float, u: Float, v: other, _: other) {
    u = if (u == null) {
      0;
    } else {
      u;
    };
    v = if (v == null) {
      0;
    } else {
      v;
    };
    var half = this.lineSize / 2;
    this.xMin = x - half;
    this.yMin = y - half;
    this.xMax = x + half;
    this.yMax = y + half;
    this.xMinSize = x;
    this.yMinSize = y;
    this.xMaxSize = x;
    this.yMaxSize = y;
    if (this.doFill) {
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      // push@200
      this.content.bufferDirty = true;
    }
    var gp = new h2d.GPoint@15102();
    // load@11109
    load(gp, x, y, this.lineR, this.lineG, this.lineB, this.lineA);
    // push@64
  }

  function draw(_: h2d.RenderContext) {
    // beginDrawBatchState@3276
    if (!ctx.beginDrawBatchState(this)) {
      return;
    }
    // doRender@11116
    this.content.doRender(ctx);
  }

  function sync(_: h2d.RenderContext) {
    // sync@3118
    this.sync(ctx);
    // flush@11088
    this.flush();
    // flush@11117
    this.content.flush();
  }
}

class h2d._Graphics.GraphicsContent extends h3d.prim.Primitive {
  var tmp: hl.types.ArrayBytes_hl_F32;
  var index: hl.types.ArrayBytes_hl_UI16;
  var state: h2d.impl.BatchDrawState;
  var buffers: hl.types.ArrayObj;
  var bufferDirty: Bool;
  var indexDirty: Bool;
  var allocPos: hxd.impl.AllocPos;

  static function __constructor__(_: h2d._Graphics.GraphicsContent) {
    // __constructor__@4485
    __constructor__(this);
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
    this.state = new h2d.impl.BatchDrawState@1089();
    this.allocPos = make();
  }

  function addIndex(_: Int) {
    // push@234
    this.state.tail.count = this.state.tail.count + 1;
    this.state.totalCount = this.state.totalCount + 1;
    this.indexDirty = true;
  }

  function add(y: Float, u: Float, v: Float, r: Float, g: Float, b: Float, a: Float, _: Float) {
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    this.bufferDirty = true;
  }

  function setTile(_: h2d.Tile) {
    if (tile != null) {
      // setTexture@8562
      this.state.setTexture(tile.innerTex);
    }
  }

  function next(): Bool {
    var nvect = this.tmp.length >> 3;
    if (32768 > nvect) {
      return false;
    }
    // push@64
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
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
        }
      }
    }
    this.index = new hl.types.ArrayBytes_hl_UI16@32();
    var tex = this.state.tail.texture;
    this.state = new h2d.impl.BatchDrawState@1089();
    // setTexture@8562
    this.state.setTexture(tex);
    // dispose@4480
    this.dispose();
    return true;
  }

  function alloc(_: h3d.Engine) {
    if (this.index.length <= 0) {
      return;
    }
    var alloc = get();
    // ofFloats@4503
    this.buffer = alloc.ofFloats(this.tmp, get_XY_UV_RGBA(), null);
    this.buffer.allocPos = this.allocPos;
    // ofIndexes@4507
    this.indexes = alloc.ofIndexes(this.index, null);
    while (this.buffers.length > 0) {
      if (this.buffers.length <= 0) {
        var b = null;
      }
      b = this.buffers.array[0];
      0++;
      if (b.vbuf != null) {
      }
      if (b.vbuf.vbuf == null) {
        // ofFloats@4503
        b.vbuf = alloc.ofFloats(b.buf, get_XY_UV_RGBA(), null);
      }
      if (b.ibuf != null) {
      }
      if (b.ibuf.vbuf == null) {
        // ofIndexes@4507
        b.ibuf = alloc.ofIndexes(b.idx, null);
      }
    }
    this.bufferDirty = false;
    this.indexDirty = false;
  }

  function doRender(_: h2d.RenderContext) {
    if (this.index.length == 0) {
      return;
    }
    // flush@11117
    this.flush();
    while (this.buffers.length > 0) {
      if (this.buffers.length <= 0) {
        var b = null;
      }
      b = this.buffers.array[0];
      0++;
      // drawIndexed@8566
      drawIndexed(b.state, ctx, b.vbuf, b.ibuf, null, null);
    }
    // drawIndexed@8566
    drawIndexed(this.state, ctx, this.buffer, this.indexes, null, null);
  }

  function flush() {
    if (this.buffer != null) {
    }
    if (this.buffer.vbuf == null) {
      // alloc@11115
      this.alloc(h3d.$Engine.CURRENT);
    } else {
      var allocator = get();
      if (this.bufferDirty) {
        allocator.<field1>(this.buffer);
        // ofFloats@4503
        this.buffer = allocator.ofFloats(this.tmp, get_XY_UV_RGBA(), null);
        this.bufferDirty = false;
      }
      if (this.indexDirty) {
        allocator.<field3>(this.indexes);
        // ofIndexes@4507
        this.indexes = allocator.ofIndexes(this.index, null);
        this.indexDirty = false;
      }
    }
  }

  function dispose() {
    while (this.buffers.length > 0) {
      if (this.buffers.length <= 0) {
        var b = null;
      }
      b = this.buffers.array[0];
      0++;
      if (b.vbuf != null) {
        get().<field1>(b.vbuf);
      }
      if (b.ibuf != null) {
        get().<field3>(b.ibuf);
      }
      b.vbuf = null;
      b.ibuf = null;
      // clear@8564
      b.state.clear();
    }
    if (this.buffer != null) {
      get().<field1>(this.buffer);
      this.buffer = null;
    }
    if (this.indexes != null) {
      get().<field3>(this.indexes);
      this.indexes = null;
    }
    // clear@8564
    this.state.clear();
    // dispose@4480
    this.dispose();
  }

  function clear() {
    // dispose@11118
    this.dispose();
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
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
        }
      }
    }
    this.index = new hl.types.ArrayBytes_hl_UI16@32();
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
  }
}

class h2d.$GPoint extends hl.Class {

  dynamic function __constructor__() {}
}

class h2d._Graphics.$GraphicsContent extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@4485
    __constructor__(this);
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
    this.state = new h2d.impl.BatchDrawState@1089();
    this.allocPos = make();
  }
}

class h2d.$Graphics extends hl.Class {
  var EARCUT: hxd.earcut.Earcut;

  dynamic function __constructor__(_: h2d.Object) {
    this.bevel = 0.25;
    this.my = 0;
    this.mx = 0;
    this.md = 1;
    this.mc = 0;
    this.mb = 0;
    this.ma = 1;
    // __constructor__@3463
    __constructor__(this, parent);
    this.content = new h2d._Graphics.GraphicsContent@1093();
    // fromColor@8485
    this.defaultTile = fromColor(16777215, null, null, null);
    this.tile = this.defaultTile;
    this.clear();
  }
}

class h2d.GPoint {
  var x: Float;
  var y: Float;
  var r: Float;
  var g: Float;
  var b: Float;
  var a: Float;

  static function __constructor__(_: h2d.GPoint) {}

  function load(y: Float, r: Float, g: Float, b: Float, a: Float, _: Float) {
    this.x = x;
    this.y = y;
    this.r = r;
    this.g = g;
    this.b = b;
    this.a = a;
  }
}

