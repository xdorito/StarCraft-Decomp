// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.$Mask extends hl.Class {

  dynamic function __constructor__(height: Int, parent: Int, _: h2d.Object) {
    this.scrollY = 0;
    this.scrollX = 0;
    // __constructor__@3146
    __constructor__(this, parent);
    this.width = width;
    this.height = height;
  }

  dynamic function maskWith(object: h2d.Object, width: Int, height: Int, scrollX: other, scrollY: other) {
    scrollX = if (scrollX == null) {
      0;
    } else {
      scrollX;
    };
    scrollY = if (scrollY == null) {
      0;
    } else {
      scrollY;
    };
    var x1 = object.absX + scrollX;
    var y1 = object.absY + scrollY;
    var x2 = width * object.matA + height * object.matC + x1;
    var y2 = width * object.matB + height * object.matD + y1;
    var tmp = x1;
    x1 = x2;
    x2 = tmp;
    tmp = y1;
    y1 = y2;
    y2 = tmp;
    // clipRenderZone@3265
    clipRenderZone(ctx, x1, y1, x2 - x1, y2 - y1);
  }

  dynamic function unmask() {
    // popRenderZone@3263
    ctx.popRenderZone();
  }
}

class h2d.Mask extends h2d.Object {
  var width: Int;
  var height: Int;
  var scrollX: Float;
  var scrollY: Float;
  var scrollBounds: h2d.col.Bounds;

  static function __constructor__(width: h2d.Mask, height: Int, parent: Int, _: h2d.Object) {
    this.scrollY = 0;
    this.scrollX = 0;
    // __constructor__@3146
    __constructor__(this, parent);
    this.width = width;
    this.height = height;
  }

  static function maskWith(ctx: h2d.RenderContext, object: h2d.Object, width: Int, height: Int, scrollX: other, scrollY: other) {
    scrollX = if (scrollX == null) {
      0;
    } else {
      scrollX;
    };
    scrollY = if (scrollY == null) {
      0;
    } else {
      scrollY;
    };
    var x1 = object.absX + scrollX;
    var y1 = object.absY + scrollY;
    var x2 = width * object.matA + height * object.matC + x1;
    var y2 = width * object.matB + height * object.matD + y1;
    var tmp = x1;
    x1 = x2;
    x2 = tmp;
    tmp = y1;
    y1 = y2;
    y2 = tmp;
    // clipRenderZone@3265
    clipRenderZone(ctx, x1, y1, x2 - x1, y2 - y1);
  }

  static function unmask(ctx: h2d.RenderContext) {
    // popRenderZone@3263
    ctx.popRenderZone();
  }

  function scrollTo(y: Float, _: Float) {
    // set_scrollX@24641
    // set_scrollY@24642
  }

  function scrollBy(y: Float, _: Float) {
    // set_scrollX@24641
    // set_scrollY@24642
  }

  function set_scrollX(_: Float): Float {
    v = if (this.scrollBounds != null) {
      this.scrollBounds.xMin;
    } else {
      this.scrollBounds.xMax - this.width;
    };
    this.posChanged = true;
    this.scrollX = v;
    return v;
  }

  function set_scrollY(_: Float): Float {
    v = if (this.scrollBounds != null) {
      this.scrollBounds.yMin;
    } else {
      this.scrollBounds.yMax - this.height;
    };
    this.posChanged = true;
    this.scrollY = v;
    return v;
  }

  function calcAbsPos() {
    // calcAbsPos@3120
    this.calcAbsPos();
    this.absX = this.absX - this.scrollX;
    this.absY = this.absY - this.scrollY;
  }

  function getBoundsRec(out: h2d.Object, forSize: h2d.col.Bounds, _: Bool) {
    var xMin = out.xMin;
    var yMin = out.yMin;
    var xMax = out.xMax;
    var yMax = out.yMax;
    out.xMin = 100000000000000000000;
    out.yMin = 100000000000000000000;
    out.xMax = -100000000000000000000;
    out.yMax = -100000000000000000000;
    if (this.posChanged) {
      // calcAbsPos@24643
      this.calcAbsPos();
      while (this.children.length > 0) {
        if (this.children.length <= 0) {
          var c = null;
        }
        c = this.children.array[0];
        0++;
        c.posChanged = true;
      }
      this.posChanged = false;
    }
    // addBounds@3097
    addBounds(this, relativeTo, out, this.scrollX, this.scrollY, this.width, this.height);
    var bxMin = out.xMin;
    var byMin = out.yMin;
    var bxMax = out.xMax;
    var byMax = out.yMax;
    out.xMin = xMin;
    out.xMax = xMax;
    out.yMin = yMin;
    out.yMax = yMax;
    // getBoundsRec@3096
    this.getBoundsRec(relativeTo, out, forSize);
    out.xMin = xMin;
    out.yMin = yMin;
    out.xMax = xMax;
    out.yMax = yMax;
  }

  function drawRec(_: h2d.RenderContext) {
    // maskWith@18119
    maskWith(ctx, this, this.width, this.height, this.scrollX, this.scrollY);
    // drawRec@3125
    this.drawRec(ctx);
    // unmask@18120
    unmask(ctx);
  }
}

