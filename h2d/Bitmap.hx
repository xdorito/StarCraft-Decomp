// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.Bitmap extends h2d.Drawable {
  var tile: h2d.Tile;
  var width: other;
  var height: other;

  static function __constructor__(tile: h2d.Bitmap, parent: h2d.Tile, _: h2d.Object) {
    // __constructor__@3463
    __constructor__(this, parent);
    // set_tile@10266
  }

  function getBoundsRec(out: h2d.Object, forSize: h2d.col.Bounds, _: Bool) {
    // getBoundsRec@3096
    this.getBoundsRec(relativeTo, out, forSize);
    if (this.tile != null) {
      if (this.width == null) {
      }
      if (this.height == null) {
        // addBounds@3097
        addBounds(this, relativeTo, out, this.tile.dx, this.tile.dy, this.tile.width, this.tile.height);
      } else {
        if (this.width != null) {
        }
        if (this.height != null) {
        }
        // addBounds@3097
        addBounds(this, relativeTo, out, this.tile.dx, this.tile.dy, this.tile.width * this.height / this.tile.height, this.tile.height * this.width / this.tile.width);
      }
    }
  }

  function set_width(_: other): other {
    if (this.width == w) {
      return w;
    }
    this.width = w;
    if (this.parentContainer != null) {
      this.parentContainer.lastFrame(this);
    }
    return w;
  }

  function set_height(_: other): other {
    if (this.height == h) {
      return h;
    }
    this.height = h;
    if (this.parentContainer != null) {
      this.parentContainer.lastFrame(this);
    }
    return h;
  }

  function set_tile(_: h2d.Tile): h2d.Tile {
    if (this.tile == t) {
      return t;
    }
    this.tile = t;
    if (this.parentContainer != null) {
      this.parentContainer.lastFrame(this);
    }
    return t;
  }

  function draw(_: h2d.RenderContext) {
    if (this.width == null) {
      if (this.height == null) {
        // emitTile@3338
        this.emitTile(ctx, this.tile);
        return;
      }
    }
    if (this.tile == null) {
      // fromColor@8485
      // set_tile@10266
    }
    var ow = this.tile.width;
    var oh = this.tile.height;
    if (this.width != null) {
    }
    this.tile.width = ow * this.height / oh;
    if (this.height != null) {
    }
    this.tile.height = oh * this.width / ow;
    // emitTile@3338
    this.emitTile(ctx, this.tile);
    this.tile.width = ow;
    this.tile.height = oh;
  }
}

class h2d.$Bitmap extends hl.Class {

  dynamic function __constructor__(parent: h2d.Tile, _: h2d.Object) {
    // __constructor__@3463
    __constructor__(this, parent);
    // set_tile@10266
  }
}

