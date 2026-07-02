// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.ScaleGrid extends h2d.TileGroup {
  var borderLeft: Int;
  var borderRight: Int;
  var borderTop: Int;
  var borderBottom: Int;
  var width: Float;
  var height: Float;
  var tileBorders: Bool;
  var tileCenter: Bool;
  var ignoreScale: Bool;
  var borderScale: Float;
  var contentTile: h2d.Tile;
  var currentScaleX: Float;
  var currentScaleY: Float;

  static function __constructor__(tile: h2d.ScaleGrid, borderL: h2d.Tile, borderT: Int, borderR: Int, borderB: other, parent: other, _: h2d.Object) {
    this.currentScaleY = 1;
    this.currentScaleX = 1;
    this.borderScale = 1;
    // __constructor__@8572
    __constructor__(this, tile, parent);
    // set_borderLeft@11164
    if (borderR != null) {
    }
    // set_borderRight@11165
    // set_borderTop@11162
    if (borderB != null) {
    }
    // set_borderBottom@11163
    // set_width@11158
    // set_height@11159
  }

  function set_tileBorders(_: Bool): Bool {
    if (this.tileBorders == b) {
      return b;
    }
    this.tileBorders = b;
    // clear@8531
    this.clear();
    return b;
  }

  function set_tileCenter(_: Bool): Bool {
    if (this.tileCenter == b) {
      return b;
    }
    this.tileCenter = b;
    // clear@8531
    this.clear();
    return b;
  }

  function set_ignoreScale(_: Bool): Bool {
    if (this.ignoreScale == b) {
      return b;
    }
    this.ignoreScale = b;
    // clear@8531
    this.clear();
    return b;
  }

  function set_borderScale(_: Float): Float {
    if (this.borderScale == s) {
      return s;
    }
    this.borderScale = s;
    // clear@8531
    this.clear();
    return s;
  }

  function set_width(_: Float): Float {
    if (this.width == w) {
      return w;
    }
    this.width = w;
    // clear@8531
    this.clear();
    return w;
  }

  function set_height(_: Float): Float {
    if (this.height == h) {
      return h;
    }
    this.height = h;
    // clear@8531
    this.clear();
    return h;
  }

  function set_borderWidth(_: Int): Int {
    if (this.borderLeft == w) {
      if (this.borderRight == w) {
        return w;
      }
    }
    this.borderLeft = w;
    this.borderRight = w;
    // clear@8531
    this.clear();
    return w;
  }

  function set_borderHeight(_: Int): Int {
    if (this.borderTop == h) {
      if (this.borderBottom == h) {
        return h;
      }
    }
    this.borderTop = h;
    this.borderBottom = h;
    // clear@8531
    this.clear();
    return h;
  }

  function set_borderTop(_: Int): Int {
    if (this.borderTop == top) {
      return top;
    }
    this.borderTop = top;
    // clear@8531
    this.clear();
    return top;
  }

  function set_borderBottom(_: Int): Int {
    if (this.borderBottom == bot) {
      return bot;
    }
    this.borderBottom = bot;
    // clear@8531
    this.clear();
    return bot;
  }

  function set_borderLeft(_: Int): Int {
    if (this.borderLeft == left) {
      return left;
    }
    this.borderLeft = left;
    // clear@8531
    this.clear();
    return left;
  }

  function set_borderRight(_: Int): Int {
    if (this.borderRight == right) {
      return right;
    }
    this.borderRight = right;
    // clear@8531
    this.clear();
    return right;
  }

  function getBoundsRec(out: h2d.Object, forSize: h2d.col.Bounds, _: Bool) {
    this.checkUpdate();
    // getBoundsRec@8530
    this.getBoundsRec(relativeTo, out, forSize);
    if (this.tile != null) {
      if (this.tile.width == 1) {
        if (this.tile.height == 1) {
          // addBounds@3097
          addBounds(this, relativeTo, out, 0, 0, this.width, this.height);
        }
      }
    }
  }

  function checkUpdate() {
    var needUpdate = false;
    if (this.ignoreScale) {
      // syncPos@3119
      this.syncPos();
      var s = null;
      if (s == null) {
        s = new h2d.col.PointImpl@447(0, 0);
      }
      // math_sqrt@15808
      s.x = math_sqrt(this.matA * this.matA + this.matB * this.matB);
      // math_sqrt@15808
      s.y = math_sqrt(this.matC * this.matC + this.matD * this.matD);
      s.x = s.x * -1;
      s.y = s.y * -1;
      if (this.currentScaleX == s.x) {
      }
      if (this.currentScaleY != s.y) {
        needUpdate = true;
        this.currentScaleX = s.x;
        this.currentScaleY = s.y;
      }
    }
    // isEmpty@8544
    if (!this.content.isEmpty()) {
    }
    if (this.tile != this.contentTile) {
      this.contentTile = this.tile;
      needUpdate = true;
    }
    if (needUpdate) {
      // clear@8531
      this.clear();
      // updateContent@11168
      this.updateContent();
    }
  }

  function updateContent() {
    if (this.tile != null) {
      if (this.tile.width == 1) {
        if (this.tile.height == 1) {
          return;
        }
      }
    }
    var width = this.width;
    var height = this.height;
    if (!this.tileBorders) {
    }
    if (this.tileCenter) {
      width = 65536;
      height = 65536;
    }
    var bt = this.borderTop;
    var bb = this.borderBottom;
    var bl = this.borderLeft;
    var br = this.borderRight;
    var unscaledBl = bl * this.borderScale;
    var unscaledBr = br * this.borderScale;
    var unscaledBt = bt * this.borderScale;
    var unscaledBb = bb * this.borderScale;
    var invScaleX = 1;
    var invScaleY = 1;
    if (this.ignoreScale) {
      // syncPos@3119
      this.syncPos();
      var s = null;
      if (s == null) {
        s = new h2d.col.PointImpl@447(0, 0);
      }
      // math_sqrt@15808
      s.x = math_sqrt(this.matA * this.matA + this.matB * this.matB);
      // math_sqrt@15808
      s.y = math_sqrt(this.matC * this.matC + this.matD * this.matD);
      s.x = s.x * -1;
      s.y = s.y * -1;
      if (s.x != 0) {
      }
      if (s.y == 0) {
        return;
      }
      invScaleX = invScaleX / s.x;
      invScaleY = invScaleY / s.y;
      unscaledBl = unscaledBl * invScaleX;
      unscaledBr = unscaledBr * invScaleX;
      unscaledBt = unscaledBt * invScaleY;
      unscaledBb = unscaledBb * invScaleY;
    }
    // sub@8464
    var t = sub(this.tile, 0, 0, bl, bt, null, null);
    // scaleToSize@8471
    t.scaleToSize(unscaledBl, unscaledBt);
    this.content.<field14>(0, 0, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
    // sub@8464
    t = sub(this.tile, this.tile.width - br, 0, br, bt, null, null);
    // scaleToSize@8471
    t.scaleToSize(unscaledBr, unscaledBt);
    this.content.<field14>(width - unscaledBr, 0, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
    // sub@8464
    t = sub(this.tile, 0, this.tile.height - bb, bl, bb, null, null);
    // scaleToSize@8471
    t.scaleToSize(unscaledBl, unscaledBb);
    this.content.<field14>(0, height - unscaledBb, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
    // sub@8464
    t = sub(this.tile, this.tile.width - br, this.tile.height - bb, br, bb, null, null);
    // scaleToSize@8471
    t.scaleToSize(unscaledBr, unscaledBb);
    this.content.<field14>(width - unscaledBr, height - unscaledBb, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
    var innerTileWidth = this.tile.width - br + bl;
    var innerTileHeight = this.tile.height - bb + bt;
    var innerWidth = width - unscaledBl + unscaledBr;
    var innerHeight = height - unscaledBt + unscaledBb;
    if (!this.tileBorders) {
      // sub@8464
      t = sub(this.tile, bl, 0, innerTileWidth, bt, null, null);
      // scaleToSize@8471
      t.scaleToSize(innerWidth, unscaledBt);
      this.content.<field14>(unscaledBl, 0, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
      // sub@8464
      t = sub(this.tile, bl, this.tile.height - bb, innerTileWidth, bb, null, null);
      // scaleToSize@8471
      t.scaleToSize(innerWidth, unscaledBb);
      this.content.<field14>(unscaledBl, innerHeight + unscaledBt, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
      // sub@8464
      t = sub(this.tile, 0, bt, bl, innerTileHeight, null, null);
      // scaleToSize@8471
      t.scaleToSize(unscaledBl, innerHeight);
      this.content.<field14>(0, unscaledBt, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
      // sub@8464
      t = sub(this.tile, this.tile.width - br, bt, br, innerTileHeight, null, null);
      // scaleToSize@8471
      t.scaleToSize(unscaledBr, innerHeight);
      this.content.<field14>(innerWidth + unscaledBl, unscaledBt, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
    } else {
      var unscaledInnerTileWidth = innerTileWidth * invScaleX;
      var unscaledInnerTileHeight = innerTileHeight * invScaleY;
      var rw = innerWidth / unscaledInnerTileWidth;
      while (rw > 0) {
        var x = 0;
        x++;
        // sub@8464
        t = sub(this.tile, bl, 0, innerTileWidth, bt, null, null);
        // scaleToSize@8471
        t.scaleToSize(unscaledInnerTileWidth, unscaledBt);
        this.content.<field14>(unscaledBl + x * unscaledInnerTileWidth, 0, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
        // sub@8464
        t = sub(this.tile, bl, this.tile.height - bb, innerTileWidth, bb, null, null);
        // scaleToSize@8471
        t.scaleToSize(unscaledInnerTileWidth, unscaledBb);
        this.content.<field14>(unscaledBl + x * unscaledInnerTileWidth, height - unscaledBb, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
      }
      var dx = innerWidth - reg41 * unscaledInnerTileWidth;
      // sub@8464
      t = sub(this.tile, bl, 0, dx / invScaleX, bt, null, null);
      // scaleToSize@8471
      t.scaleToSize(dx, unscaledBt);
      this.content.<field14>(unscaledBl + reg41 * unscaledInnerTileWidth, 0, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
      // sub@8464
      t = sub(this.tile, bl, this.tile.height - bb, dx / invScaleX, bb, null, null);
      // scaleToSize@8471
      t.scaleToSize(dx, unscaledBb);
      this.content.<field14>(unscaledBl + reg41 * unscaledInnerTileWidth, height - unscaledBb, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
      var rh = innerHeight / unscaledInnerTileHeight;
      while (rh > 0) {
        var y = 0;
        y++;
        // sub@8464
        t = sub(this.tile, 0, bt, bl, innerTileHeight, null, null);
        // scaleToSize@8471
        t.scaleToSize(unscaledBl, unscaledInnerTileHeight);
        this.content.<field14>(0, unscaledBt + y * unscaledInnerTileHeight, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
        // sub@8464
        t = sub(this.tile, this.tile.width - br, bt, br, innerTileHeight, null, null);
        // scaleToSize@8471
        t.scaleToSize(unscaledBr, unscaledInnerTileHeight);
        this.content.<field14>(width - unscaledBr, unscaledBt + y * unscaledInnerTileHeight, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
      }
      var dy = innerHeight - reg42 * unscaledInnerTileHeight;
      // sub@8464
      t = sub(this.tile, 0, bt, bl, dy / invScaleY, null, null);
      // scaleToSize@8471
      t.scaleToSize(unscaledBl, dy);
      this.content.<field14>(0, bt + reg42 * unscaledInnerTileHeight, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
      // sub@8464
      t = sub(this.tile, this.tile.width - br, bt, br, dy / invScaleY, null, null);
      // scaleToSize@8471
      t.scaleToSize(unscaledBr, dy);
      this.content.<field14>(width - unscaledBr, unscaledBt + reg42 * unscaledInnerTileHeight, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
    }
    if (!this.tileCenter) {
      // sub@8464
      t = sub(this.tile, bl, bt, innerTileWidth, innerTileHeight, null, null);
      // scaleToSize@8471
      t.scaleToSize(width - unscaledBr + unscaledBl, height - unscaledBt + unscaledBb);
      this.content.<field14>(unscaledBl, unscaledBt, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
    } else {
      unscaledInnerTileWidth = innerTileWidth * invScaleX;
      unscaledInnerTileHeight = innerTileHeight * invScaleY;
      rw = width - unscaledBr + unscaledBl / unscaledInnerTileWidth;
      rh = innerHeight / unscaledInnerTileHeight;
      while (rh > 0) {
        y = 0;
        y++;
        while (rw > 0) {
          x = 0;
          x++;
          // sub@8464
          t = sub(this.tile, bl, bt, unscaledInnerTileWidth, unscaledInnerTileHeight, null, null);
          this.content.<field14>(unscaledBl + x * unscaledInnerTileWidth, unscaledBt + y * unscaledInnerTileHeight, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
        }
      }
      dx = innerWidth - reg49 * unscaledInnerTileWidth;
      while (reg42 > 0) {
        y = 0;
        y++;
        // sub@8464
        t = sub(this.tile, bl, bt, dx, unscaledInnerTileHeight, null, null);
        this.content.<field14>(unscaledBl + reg49 * unscaledInnerTileWidth, unscaledBt + y * unscaledInnerTileHeight, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
      }
      dy = innerHeight - reg42 * unscaledInnerTileHeight;
      while (reg49 > 0) {
        x = 0;
        x++;
        // sub@8464
        t = sub(this.tile, bl, bt, unscaledInnerTileWidth, dy, null, null);
        this.content.<field14>(unscaledBl + x * unscaledInnerTileWidth, unscaledBt + reg42 * unscaledInnerTileHeight, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
      }
      // sub@8464
      t = sub(this.tile, bl, bt, dx, dy, null, null);
      this.content.<field14>(unscaledBl + reg42 * unscaledInnerTileWidth, unscaledBt + reg42 * unscaledInnerTileHeight, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
    }
  }

  function draw(_: h2d.RenderContext) {
    if (this.tile != null) {
      if (this.tile.width == 1) {
        if (this.tile.height == 1) {
          var ow = this.tile.width;
          var oh = this.tile.height;
          this.tile.width = this.width;
          this.tile.height = this.height;
          // emitTile@3338
          this.emitTile(ctx, this.tile);
          this.tile.width = ow;
          this.tile.height = oh;
          return;
        }
      }
    }
    // draw@8540
    this.draw(ctx);
  }

  function sync(_: h2d.RenderContext) {
    this.checkUpdate();
    // sync@8541
    this.sync(ctx);
  }
}

class h2d.$ScaleGrid extends hl.Class {

  dynamic function __constructor__(borderL: h2d.Tile, borderT: Int, borderR: Int, borderB: other, parent: other, _: h2d.Object) {
    this.currentScaleY = 1;
    this.currentScaleX = 1;
    this.borderScale = 1;
    // __constructor__@8572
    __constructor__(this, tile, parent);
    // set_borderLeft@11164
    if (borderR != null) {
    }
    // set_borderRight@11165
    // set_borderTop@11162
    if (borderB != null) {
    }
    // set_borderBottom@11163
    // set_width@11158
    // set_height@11159
  }
}

