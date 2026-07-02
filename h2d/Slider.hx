// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.Slider extends h2d.Interactive {
  var tile: h2d.Tile;
  var cursorTile: h2d.Tile;
  var minValue: Float;
  var maxValue: Float;
  var value: Float;
  var handleDX: Float;

  dynamic function onChange() {}

  static function __constructor__(width: h2d.Slider, height: other, parent: other, _: h2d.Object) {
    if (width == null) {
    }
    if (height == null) {
    }
    if (this.onChange == null) {
      // closure : onChange@15654
      this.onChange = this.onChange;
    }
    this.handleDX = 0;
    this.value = 0;
    this.maxValue = 1;
    this.minValue = 0;
    // __constructor__@3781
    __constructor__(this, 50, 10, parent, null);
    // fromColor@8485
    this.tile = fromColor(8421504, 50, 4, null);
    this.tile.dy = 10 - 4 >> 1;
    // fromColor@8485
    this.cursorTile = fromColor(13421772, 5, 10, null);
  }

  function set_minValue(_: Float): Float {
    // set_value@15648
    this.minValue = v;
    return v;
  }

  function set_maxValue(_: Float): Float {
    // set_value@15648
    this.maxValue = v;
    return v;
  }

  function set_value(_: Float): Float {
    v = this.minValue;
    v = this.maxValue;
    this.value = v;
    return v;
  }

  function getBoundsRec(out: h2d.Object, forSize: h2d.col.Bounds, _: Bool) {
    // getBoundsRec@3749
    this.getBoundsRec(relativeTo, out, forSize);
    if (forSize) {
      // addBounds@3097
      addBounds(this, relativeTo, out, 0, 0, this.width, this.height);
    }
    if (this.tile != null) {
      // addBounds@3097
      addBounds(this, relativeTo, out, this.tile.dx, this.tile.dy, this.tile.width, this.tile.height);
    }
    if (this.cursorTile != null) {
      // math_round@16697
      // addBounds@3097
      addBounds(this, relativeTo, out, this.cursorTile.dx + math_round(this.value - this.minValue * this.width - this.cursorTile.width / this.maxValue - this.minValue), this.cursorTile.dy, this.cursorTile.width, this.cursorTile.height);
    }
  }

  function draw(_: h2d.RenderContext) {
    // draw@3748
    this.draw(ctx);
    if (this.tile.width != this.width) {
      // setSize@8470
      this.tile.setSize(this.width, this.tile.height);
    }
    // emitTile@3121
    this.emitTile(ctx, this.tile);
    // math_round@16697
    var px = math_round(this.value - this.minValue * this.width - this.cursorTile.width / this.maxValue - this.minValue);
    this.cursorTile.dx = this.cursorTile.dx + px;
    // emitTile@3121
    this.emitTile(ctx, this.cursorTile);
    this.cursorTile.dx = this.cursorTile.dx - px;
  }

  function getDx(): Int {
    // math_round@16697
    return math_round(this.value - this.minValue * this.width - this.cursorTile.width / this.maxValue - this.minValue);
  }

  function getValue(_: Float): Float {
    return cursorX - this.handleDX / this.width - this.cursorTile.width * this.maxValue - this.minValue + this.minValue;
  }

  function handleEvent(_: hxd.Event) {
    // handleEvent@3755
    this.handleEvent(e);
    if (e.cancel) {
      return;
    }
    if (e.kind.constructorIndex == 0) {
      // math_round@16697
      var dx = math_round(this.value - this.minValue * this.width - this.cursorTile.width / this.maxValue - this.minValue);
      this.handleDX = e.relX - dx;
      if (0 <= this.handleDX - this.cursorTile.dx) {
      }
      this.handleDX = this.cursorTile.width * 0.5;
      // set_value@15648
      this.onChange();
      var scene = this.scene;
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = scene;
      // closure : <none>@27062
      // startCapture@3759
      this.startCapture((e: other, _: hxd.Event) -> {
        if (e.0.scene == e.1) {
        }
        if (reg1.kind == [unknown enum variant]) {
          // stopCapture@3188
          e.1.stopCapture();
          return;
        }
        // set_value@15648
        e.0.onChange();
      }, null, null);
    }
  }
}

class h2d.$Slider extends hl.Class {

  dynamic function __constructor__(height: other, parent: other, _: h2d.Object) {
    if (width == null) {
    }
    if (height == null) {
    }
    if (this.onChange == null) {
      // closure : onChange@15654
      this.onChange = this.onChange;
    }
    this.handleDX = 0;
    this.value = 0;
    this.maxValue = 1;
    this.minValue = 0;
    // __constructor__@3781
    __constructor__(this, 50, 10, parent, null);
    // fromColor@8485
    this.tile = fromColor(8421504, 50, 4, null);
    this.tile.dy = 10 - 4 >> 1;
    // fromColor@8485
    this.cursorTile = fromColor(13421772, 5, 10, null);
  }
}

static function <none>(e: other, _: hxd.Event) {
  if (e.0.scene == e.1) {
  }
  if (reg1.kind == [unknown enum variant]) {
    // stopCapture@3188
    e.1.stopCapture();
    return;
  }
  // set_value@15648
  e.0.onChange();
}

