// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.filter.Filter {
  var autoBounds: Bool;
  var boundsExtend: Float;
  var smooth: Bool;
  var enable: Bool;
  var resolutionScale: Float;
  var useScreenResolution: Bool;
  static var defaultUseScreenResolution: Bool;

  static function __constructor__(_: h2d.filter.Filter) {
    this.useScreenResolution = h2d.filter.$Filter.defaultUseScreenResolution;
    this.resolutionScale = 1;
    this.enable = true;
    this.smooth = false;
    this.boundsExtend = 0;
    this.autoBounds = true;
  }

  function get_enable(): Bool {
    return this.enable;
  }

  function set_enable(_: Bool): Bool {
    this.enable = v;
    return v;
  }

  function set_resolutionScale(_: Float): Float {
    this.resolutionScale = v;
    return v;
  }

  function set_useScreenResolution(_: Bool): Bool {
    this.useScreenResolution = v;
    return v;
  }

  function sync(s: h2d.RenderContext, _: h2d.Object) {}

  function bind(_: h2d.Object) {}

  function unbind(_: h2d.Object) {}

  function getBounds(bounds: h2d.Object, scale: h2d.col.Bounds, _: h2d.col.PointImpl) {
    bounds.xMin = bounds.xMin * scale.x - this.boundsExtend;
    bounds.xMax = bounds.xMax * scale.x + this.boundsExtend;
    bounds.yMin = bounds.yMin * scale.y - this.boundsExtend;
    bounds.yMax = bounds.yMax * scale.y + this.boundsExtend;
  }

  function draw(input: h2d.RenderContext, _: h2d.Tile): h2d.Tile {
    return input;
  }
}

class h2d.filter.$Filter extends hl.Class {
  var defaultUseScreenResolution: Bool;

  dynamic function __constructor__() {
    this.useScreenResolution = h2d.filter.$Filter.defaultUseScreenResolution;
    this.resolutionScale = 1;
    this.enable = true;
    this.smooth = false;
    this.boundsExtend = 0;
    this.autoBounds = true;
  }
}

