// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.domkit.FlowComp extends h2d.domkit.ObjectComp {
  var width: other;
  var height: other;
  var maxWidth: other;
  var maxHeight: other;
  var backgroundId: Bool;
  var background: other;
  var backgroundTile: h2d.Tile;
  var backgroundTilePos: other;
  var backgroundTilePosX: other;
  var backgroundTilePosY: other;
  var backgroundAlpha: Float;
  var backgroundSmooth: other;
  var backgroundRepeat: Bool;
  var debug: other;
  var layout: other;
  var vertical: Bool;
  var horizontal: Bool;
  var stack: Bool;
  var multiline: Bool;
  var padding: other;
  var paddingLeft: Int;
  var paddingRight: Int;
  var paddingTop: Int;
  var paddingBottom: Int;
  var hspacing: Int;
  var vspacing: Int;
  var spacing: other;
  var fillWidth: Bool;
  var fillHeight: Bool;
  var overflow: other;
  var scrollWheelSpeed: Float;
  var reverse: Bool;
  var contentAlign: other;
  var contentValign: other;
  var contentHalign: other;
  var cursor: other;
  var propagate: Bool;
  var inlineBlock: Bool;
  var : other;
  static var ref: domkit.CompFlow;

  static function set_layout(o: h2d.Flow, v: other) {
    // set_layout@8287
  }

  static function set_hspacing(o: h2d.Flow, v: Int) {
    // set_horizontalSpacing@8336
  }

  static function set_backgroundTilePosY(o: h2d.Flow, y: Int) {
    // setTilePosY@18464
    // set_backgroundTile@8342
  }

  static function set_contentValign(o: h2d.Flow, a: other) {
    // set_verticalAlign@8292
  }

  static function set_contentAlign(o: h2d.Flow, v: other) {
    if (v == null) {
      // set_verticalAlign@8292
      // set_horizontalAlign@8290
    } else {
      // set_horizontalAlign@8290
      // set_verticalAlign@8292
    }
  }

  static function set_backgroundTile(o: h2d.Flow, t: h2d.Tile) {
    // set_backgroundTile@8342
  }

  static function set_propagate(o: h2d.Flow, b: Bool) {
    if (o.interactive == null) {
      // set_enableInteractive@8338
    }
    o.interactive.propagateEvents = b;
    if (b) {
      // set_cursor@3757
    } else {
      if (o.interactive.cursor == null) {
        // set_cursor@3757
      }
    }
  }

  static function set_reverse(o: h2d.Flow, v: Bool) {
    // set_reverse@8297
  }

  static function set_vertical(o: h2d.Flow, v: Bool) {
    if (v) {
    }
    // set_layout@8287
  }

  static function set_vspacing(o: h2d.Flow, v: Int) {
    // set_verticalSpacing@8337
  }

  static function set_padding(o: h2d.Flow, v: other) {
    if (v == null) {
      // set_padding@8301
    } else {
      // set_paddingLeft@8311
      // set_paddingRight@8312
      // set_paddingTop@8313
      // set_paddingBottom@8314
    }
  }

  static function set_minHeight(o: h2d.Flow, v: other) {
    // set_minHeight@8335
  }

  static function set_height(o: h2d.Flow, v: other) {
    // set_maxHeight@8332
    // set_minHeight@8335
  }

  static function set_background(o: h2d.Flow, v: other) {
    if (v == null) {
      // set_backgroundTile@8342
      // set_borderHeight@8346
      // set_borderWidth@8343
    } else {
      // set_backgroundTile@8342
      // set_borderLeft@8344
      // set_borderTop@8347
      // set_borderRight@8345
      // set_borderBottom@8348
    }
  }

  static function set_spacing(o: h2d.Flow, v: other) {
    if (v == null) {
      // set_verticalSpacing@8337
      // set_horizontalSpacing@8336
    } else {
      // set_horizontalSpacing@8336
      // set_verticalSpacing@8337
    }
  }

  static function __constructor__(_: h2d.domkit.FlowComp) {
    this.backgroundAlpha = 1;
    // __constructor__@18282
    __constructor__(this);
  }

  static function set_overflow(o: h2d.Flow, v: other) {
    // set_overflow@8295
    if (v == [unknown enum variant]) {
      if (o.scrollBar.dom == null) {
        // create@3841
        o.scrollBar.dom = create("flow", o.scrollBar, null);
        // addClass@3794
        o.scrollBar.dom.addClass("scrollbar");
      }
      if (o.scrollBarCursor.dom == null) {
        // create@3841
        o.scrollBarCursor.dom = create("flow", o.scrollBarCursor, null);
        // addClass@3794
        o.scrollBarCursor.dom.addClass("cursor");
      }
    }
  }

  static function set_horizontal(o: h2d.Flow, v: other) {
    // set_layout@8287
  }

  static function set_backgroundRepeat(o: h2d.Flow, v: Bool) {
    if (o.background != null) {
      // set_tileCenter@11155
      // set_tileBorders@11154
    }
  }

  static function set_stack(o: h2d.Flow, v: Bool) {
    if (v) {
    }
    // set_layout@8287
  }

  static function set_fillWidth(o: h2d.Flow, v: Bool) {}

  static function set_scrollWheelSpeed(o: h2d.Flow, v: Float) {
    o.scrollWheelSpeed = v;
  }

  static function set_contentHalign(o: h2d.Flow, a: other) {
    // set_horizontalAlign@8290
  }

  static function set_inlineBlock(o: h2d.Flow, v: Bool) {
    o.isInline = !v;
  }

  static function set_backgroundId(o: h2d.Flow, id: Bool) {
    if (o.backgroundTile == null) {
      if (!id) {
        return;
      }
      // fromColor@8485
      // set_backgroundTile@8342
    }
    var bg = o.background;
    if (bg.dom != null) {
    }
    if (false != id) {
      if (id) {
        // create@3841
      }
      bg.dom = null;
    }
  }

  static function set_cursor(o: h2d.Flow, c: other) {
    if (o.interactive == null) {
      // set_enableInteractive@8338
    }
    // set_cursor@3757
  }

  static function set_minWidth(o: h2d.Flow, v: other) {}

  static function set_backgroundTilePosX(o: h2d.Flow, x: Int) {
    // setTilePosX@18462
    // set_backgroundTile@8342
  }

  static function set_backgroundTilePos(o: h2d.Flow, pos: other) {
    // setTilePos@18460
    // set_backgroundTile@8342
  }

  static function set_fillHeight(o: h2d.Flow, v: Bool) {
    // set_fillHeight@8316
  }

  static function set_backgroundAlpha(o: h2d.Flow, v: Float) {
    var bg = o.background;
    if (bg == null) {
      return;
    }
    bg.alpha = v;
  }

  static function set_backgroundSmooth(o: h2d.Flow, v: other) {
    var bg = o.background;
    if (bg == null) {
      return;
    }
    bg.smooth = v;
  }

  static function set_width(o: h2d.Flow, v: other) {
    // set_maxWidth@8331
  }
}

