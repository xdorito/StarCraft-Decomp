// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.filter.$Nothing extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@3853
    __constructor__(this);
  }
}

class h2d.filter.Nothing extends h2d.filter.Filter {

  static function __constructor__(_: h2d.filter.Nothing) {
    // __constructor__@3853
    __constructor__(this);
  }

  function draw(t: h2d.RenderContext, _: h2d.Tile): h2d.Tile {
    return t;
  }
}

