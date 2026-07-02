// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.$Object extends hl.Class {
  var nullDrawable: h2d.Drawable;
  var tmpPoint: h2d.col.PointImpl;

  dynamic function __constructor__(_: h2d.Object) {
    this.blendMode = [unknown enum variant];
    this.alpha = 1;
    this.visible = true;
    this.rotation = 0;
    this.scaleY = 1;
    this.scaleX = 1;
    this.y = 0;
    this.x = 0;
    this.matA = 1;
    this.matB = 0;
    this.matC = 0;
    this.matD = 1;
    this.absX = 0;
    this.absY = 0;
    if (parent != null) {
    }
    this.posChanged = false;
    // alloc_array@333
    // <none>@334
    this.children = <none>(alloc_array([missing expr], 0));
    if (parent != null) {
      parent.x(this);
    }
  }
}

class h2d.Object {
  var children: hl.types.ArrayObj;
  var parentContainer: h2d.Object;
  var parent: h2d.Object;
  var name: <none>;
  var x: Float;
  var y: Float;
  var scaleX: Float;
  var scaleY: Float;
  var rotation: Float;
  var visible: Bool;
  var alpha: Float;
  var filter: h2d.filter.Filter;
  var blendMode: other;
  var dom: domkit.Properties;
  var matA: Float;
  var matB: Float;
  var matC: Float;
  var matD: Float;
  var absX: Float;
  var absY: Float;
  var posChanged: Bool;
  var allocated: Bool;
  var lastFrame: Int;
  static var nullDrawable: h2d.Drawable;
  static var tmpPoint: h2d.col.PointImpl;

  static function __constructor__(parent: h2d.Object, _: h2d.Object) {
    this.blendMode = [unknown enum variant];
    this.alpha = 1;
    this.visible = true;
    this.rotation = 0;
    this.scaleY = 1;
    this.scaleX = 1;
    this.y = 0;
    this.x = 0;
    this.matA = 1;
    this.matB = 0;
    this.matC = 0;
    this.matD = 1;
    this.absX = 0;
    this.absY = 0;
    if (parent != null) {
    }
    this.posChanged = false;
    // alloc_array@333
    // <none>@334
    this.children = <none>(alloc_array([missing expr], 0));
    if (parent != null) {
      parent.x(this);
    }
  }

  function getChildren(): hl.types.ArrayObj {
    return this.children;
  }

  function getChildRefPosition(_: Bool): Int {
    if (first) {
      return 0;
    }
    return this.children.length - 1;
  }

  function getBounds(out: h2d.Object, _: h2d.col.Bounds): h2d.col.Bounds {
    if (out == null) {
      out = new h2d.col.Bounds@598();
    } else {
      out.xMin = 100000000000000000000;
      out.yMin = 100000000000000000000;
      out.xMax = -100000000000000000000;
      out.yMax = -100000000000000000000;
    }
    if (relativeTo != null) {
      relativeTo.matB();
    }
    if (relativeTo != this) {
      this.syncPos();
    }
    this.getBoundsRec(relativeTo, out, false);
    if (out.xMax > out.xMin) {
    }
    // addBounds@3097
    addBounds(this, relativeTo, out, -1, -1, 2, 2);
    out.xMin = out.xMax + out.xMin * 0.5;
    out.xMax = out.xMax + out.xMin * 0.5;
    out.yMin = out.yMax + out.yMin * 0.5;
    out.yMax = out.yMax + out.yMin * 0.5;
    return out;
  }

  function getSize(_: h2d.col.Bounds): h2d.col.Bounds {
    if (out == null) {
      out = new h2d.col.Bounds@598();
    } else {
      out.xMin = 100000000000000000000;
      out.yMin = 100000000000000000000;
      out.xMax = -100000000000000000000;
      out.yMax = -100000000000000000000;
    }
    this.syncPos();
    this.getBoundsRec(this.parent, out, true);
    if (out.xMax > out.xMin) {
    }
    // addBounds@3097
    addBounds(this, this.parent, out, -1, -1, 2, 2);
    out.xMin = out.xMax + out.xMin * 0.5;
    out.xMax = out.xMax + out.xMin * 0.5;
    out.yMin = out.yMax + out.yMin * 0.5;
    out.yMax = out.yMax + out.yMin * 0.5;
    out.xMin = out.xMin + -this.x;
    out.xMax = out.xMax + -this.x;
    out.yMin = out.yMin + -this.y;
    out.yMax = out.yMax + -this.y;
    return out;
  }

  function getAbsPos(): h2d.col.Matrix {
    this.syncPos();
    var m = new h2d.col.Matrix@1353();
    m.a = this.matA;
    m.b = this.matB;
    m.c = this.matC;
    m.d = this.matD;
    m.x = this.absX;
    m.y = this.absY;
    return m;
  }

  function contains(_: h2d.Object): Bool {
    while (o != null) {
      o = o.parent;
      if (o == this) {
        return true;
      }
    }
    return false;
  }

  function find(_: Function): Dynamic {
    var v = f(this);
    if (v != null) {
      return v;
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var o = null;
      }
      o = this.children.array[0];
      0++;
      // find@3093
      v = o.find(f);
      if (v != null) {
        return v;
      }
    }
    return null;
  }

  function findAll(arr: Function, _: hl.types.ArrayDyn): hl.types.ArrayDyn {
    if (arr == null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      arr = alloc(<none>(alloc_array([missing expr], 0)), true);
    }
    var v = f(this);
    if (v != null) {
      // push@559
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var o = null;
      }
      o = this.children.array[0];
      0++;
      // findAll@3094
    }
    return arr;
  }

  function set_filter(_: h2d.filter.Filter): h2d.filter.Filter {
    if (this.filter != null) {
      if (this.allocated) {
        this.filter.useScreenResolution(this);
      }
    }
    this.filter = f;
    if (f != null) {
      if (this.allocated) {
        f.resolutionScale(this);
      }
    }
    return f;
  }

  function getBoundsRec(out: h2d.Object, forSize: h2d.col.Bounds, _: Bool) {
    if (this.posChanged) {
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
    var n = this.children.length;
    if (n == 0) {
      out.xMin = 100000000000000000000;
      out.yMin = 100000000000000000000;
      out.xMax = -100000000000000000000;
      out.yMax = -100000000000000000000;
      return;
    }
    if (n == 1) {
      c = if (this.children.length <= 0) {
        null;
      } else {
        this.children.array[0];
      };
      if (c.visible) {
        c.parent(relativeTo, out, forSize);
      } else {
        out.xMin = 100000000000000000000;
        out.yMin = 100000000000000000000;
        out.xMax = -100000000000000000000;
        out.yMax = -100000000000000000000;
      }
      return;
    }
    var xmin = $Math.POSITIVE_INFINITY;
    var ymin = $Math.POSITIVE_INFINITY;
    var xmax = $Math.NEGATIVE_INFINITY;
    var ymax = $Math.NEGATIVE_INFINITY;
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        c = null;
      }
      c = this.children.array[0];
      0++;
      if (!c.visible) {
        continue;
      }
      c.parent(relativeTo, out, forSize);
      xmin = out.xMin;
      ymin = out.yMin;
      xmax = out.xMax;
      ymax = out.yMax;
    }
    out.xMin = xmin;
    out.yMin = ymin;
    out.xMax = xmax;
    out.yMax = ymax;
  }

  function addBounds(out: h2d.Object, dx: h2d.col.Bounds, dy: Float, width: Float, height: Float, _: Float) {
    if (width > 0) {
    }
    if (relativeTo == null) {
      out.xMin = dx * this.matA + dy * this.matC + this.absX;
      out.xMax = dx * this.matA + dy * this.matC + this.absX;
      out.yMin = dx * this.matB + dy * this.matD + this.absY;
      out.yMax = dx * this.matB + dy * this.matD + this.absY;
      out.xMin = dx + width * this.matA + dy * this.matC + this.absX;
      out.xMax = dx + width * this.matA + dy * this.matC + this.absX;
      out.yMin = dx + width * this.matB + dy * this.matD + this.absY;
      out.yMax = dx + width * this.matB + dy * this.matD + this.absY;
      out.xMin = dx * this.matA + dy + height * this.matC + this.absX;
      out.xMax = dx * this.matA + dy + height * this.matC + this.absX;
      out.yMin = dx * this.matB + dy + height * this.matD + this.absY;
      out.yMax = dx * this.matB + dy + height * this.matD + this.absY;
      out.xMin = dx + width * this.matA + dy + height * this.matC + this.absX;
      out.xMax = dx + width * this.matA + dy + height * this.matC + this.absX;
      out.yMin = dx + width * this.matB + dy + height * this.matD + this.absY;
      out.yMax = dx + width * this.matB + dy + height * this.matD + this.absY;
      return;
    }
    if (relativeTo == this) {
      out.xMin = dx;
      out.yMin = dy;
      out.xMax = dx + width;
      out.yMax = dy + height;
      return;
    }
    var r = relativeTo.matA * relativeTo.matD - relativeTo.matB * relativeTo.matC;
    if (r == 0) {
      return;
    }
    var det = 1 / r;
    var rA = relativeTo.matD * det;
    var rB = -relativeTo.matB * det;
    var rC = -relativeTo.matC * det;
    var rD = relativeTo.matA * det;
    var rX = this.absX - relativeTo.absX;
    var rY = this.absY - relativeTo.absY;
    var x = dx * this.matA + dy * this.matC + rX;
    var y = dx * this.matB + dy * this.matD + rY;
    out.xMin = x * rA + y * rC;
    out.xMax = x * rA + y * rC;
    out.yMin = x * rB + y * rD;
    out.yMax = x * rB + y * rD;
    x = dx + width * this.matA + dy * this.matC + rX;
    y = dx + width * this.matB + dy * this.matD + rY;
    out.xMin = x * rA + y * rC;
    out.xMax = x * rA + y * rC;
    out.yMin = x * rB + y * rD;
    out.yMax = x * rB + y * rD;
    x = dx * this.matA + dy + height * this.matC + rX;
    y = dx * this.matB + dy + height * this.matD + rY;
    out.xMin = x * rA + y * rC;
    out.xMax = x * rA + y * rC;
    out.yMin = x * rB + y * rD;
    out.yMax = x * rB + y * rD;
    x = dx + width * this.matA + dy + height * this.matC + rX;
    y = dx + width * this.matB + dy + height * this.matD + rY;
    out.xMin = x * rA + y * rC;
    out.xMax = x * rA + y * rC;
    out.yMin = x * rB + y * rD;
    out.yMax = x * rB + y * rD;
  }

  function getObjectsCount(): Int {
    var k = 0;
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      // getObjectsCount@3098
      k = k + c.getObjectsCount() + 1;
    }
    return k;
  }

  function localToGlobal(_: h2d.col.PointImpl): h2d.col.PointImpl {
    this.syncPos();
    if (pt == null) {
      pt = new h2d.col.PointImpl@447(0, 0);
    }
    var px = pt.x * this.matA + pt.y * this.matC + this.absX;
    var py = pt.x * this.matB + pt.y * this.matD + this.absY;
    pt.x = px;
    pt.y = py;
    return pt;
  }

  function globalToLocal(_: h2d.col.PointImpl): h2d.col.PointImpl {
    this.syncPos();
    pt.x = pt.x - this.absX;
    pt.y = pt.y - this.absY;
    var invDet = 1 / this.matA * this.matD - this.matB * this.matC;
    var px = pt.x * this.matD - pt.y * this.matC * invDet;
    var py = -pt.x * this.matB + pt.y * this.matA * invDet;
    pt.x = px;
    pt.y = py;
    return pt;
  }

  function getScene(): h2d.Scene {
    var p = this;
    while (p.parent != null) {
      p = p.parent;
    }
    // check@14
    if (h2d.$Scene.check(p)) {
    }
    return null;
  }

  function set_visible(_: Bool): Bool {
    if (this.visible == b) {
      return b;
    }
    this.visible = b;
    if (this.parentContainer != null) {
      this.parentContainer.lastFrame(this);
    }
    return b;
  }

  function addChild(_: h2d.Object) {
    this.addChildAt(s, this.children.length);
  }

  function addChildAt(pos: h2d.Object, _: Int) {
    if (0 > pos) {
      pos = 0;
    }
    if (pos > this.children.length) {
      pos = this.children.length;
    }
    var p = this;
    while (p != null) {
      if (p == s) {
        // thrown@23
        throw thrown("Recursive addChild")
      }
      p = p.parent;
    }
    if (s.parent != null) {
      var old = s.allocated;
      s.allocated = false;
      s.parent.visible(s);
      s.allocated = old;
    }
    // insert@72
    this.children.insert(pos, s);
    if (!this.allocated) {
      if (s.allocated) {
        s.rotation();
      }
    }
    s.parent = p;
    s.parentContainer = this.parentContainer;
    s.posChanged = true;
    if (this.allocated) {
      if (!s.allocated) {
        s.scaleY();
      } else {
        s.scaleX(true);
      }
    }
    if (this.parentContainer != null) {
      this.parentContainer.lastFrame(p);
    }
    if (s.dom != null) {
      // onParentChanged@3792
      s.dom.onParentChanged(null);
    }
  }

  function onContentChanged() {
    if (this.parentContainer != null) {
      this.parentContainer.lastFrame(this);
    }
  }

  function onHierarchyMoved(_: Bool) {
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      c.scaleX(parentChanged);
    }
  }

  function onAdd() {
    this.allocated = true;
    if (this.filter != null) {
      this.filter.resolutionScale(this);
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      c.scaleY();
    }
  }

  function onRemove() {
    this.allocated = false;
    if (this.filter != null) {
      this.filter.useScreenResolution(this);
    }
    var i = this.children.length - 1;
    while (0 <= i) {
      reg6--;
      if (this.children.length <= i) {
        var c = null;
      }
      c = this.children.array[i];
      if (c != null) {
        c.rotation();
      }
    }
  }

  function getMatrix(_: h2d.col.Matrix) {
    m.a = this.matA;
    m.b = this.matB;
    m.c = this.matC;
    m.d = this.matD;
    m.x = this.absX;
    m.y = this.absY;
  }

  function removeChild(_: h2d.Object) {
    // remove@74
    if (this.children.remove(s)) {
      if (s.allocated) {
        s.rotation();
      }
      s.parent = null;
      if (s.parentContainer != null) {
        s.alpha(null);
      }
      s.posChanged = true;
      if (s.dom != null) {
        // onParentChanged@3792
        s.dom.onParentChanged(this.dom);
      }
      if (this.parentContainer != null) {
        this.parentContainer.lastFrame(this);
      }
    }
  }

  function setParentContainer(_: h2d.Object) {
    this.parentContainer = c;
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var s = null;
      }
      s = this.children.array[0];
      0++;
      s.alpha(c);
    }
  }

  function scrollToPos(_: h2d.col.PointImpl): Bool {
    return false;
  }

  function removeChildren() {
    while (this.children.length > 0) {
      // getChildAt@3137
      this.removeChild(this.getChildAt(0));
    }
  }

  function remove() {
    if (this.parent != null) {
      this.parent.visible(this);
    }
  }

  function drawTo(_: h3d.mat.Texture) {
    // getScene@3101
    var s = this.getScene();
    var needDispose = if (s == null) {
      true;
    } else {
      false;
    };
    if (s == null) {
      s = new h2d.Scene@1077();
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = t;
    // <none>@334
    // drawImplTo@3196
    s.drawImplTo(this, <none>(alloc_array([missing expr], 1)), null);
    if (needDispose) {
      // dispose@3194
      s.dispose();
      this.onRemove();
    }
  }

  function drawToTextures(outputs: hl.types.ArrayObj, _: hl.types.ArrayObj) {
    // getScene@3101
    var s = this.getScene();
    var needDispose = if (s == null) {
      true;
    } else {
      false;
    };
    if (s == null) {
      s = new h2d.Scene@1077();
    }
    // drawImplTo@3196
    s.drawImplTo(this, texs, outputs);
    if (needDispose) {
      // dispose@3194
      s.dispose();
      this.onRemove();
    }
  }

  function draw(_: h2d.RenderContext) {}

  function sync(_: h2d.RenderContext) {
    var changed = this.posChanged;
    if (changed) {
      this.calcAbsPos();
      this.posChanged = false;
    }
    this.lastFrame = ctx.frame;
    var p = 0;
    var len = this.children.length;
    while (len > p) {
      if (this.children.length <= p) {
        var c = null;
      }
      c = this.children.array[p];
      if (c == null) {
        break;
      }
      if (c.lastFrame != ctx.frame) {
        if (changed) {
          c.posChanged = true;
        }
        c.matA(ctx);
      }
      if (this.children.length <= p) {
      }
      if (this.children.array[p] != c) {
        p = 0;
        len = this.children.length;
      }
      p++;
    }
  }

  function syncPos() {
    if (this.parent != null) {
      this.parent.matB();
    }
    if (this.posChanged) {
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
  }

  function calcAbsPos() {
    if (this.parent == null) {
      if (this.rotation == 0) {
        var cr = 1;
        var sr = 0;
        this.matA = this.scaleX;
        this.matB = 0;
        this.matC = 0;
        this.matD = this.scaleY;
      } else {
        // math_cos@16700
        cr = math_cos(this.rotation);
        // math_sin@16701
        sr = math_sin(this.rotation);
        this.matA = this.scaleX * cr;
        this.matB = this.scaleX * sr;
        this.matC = this.scaleY * -sr;
        this.matD = this.scaleY * cr;
      }
      this.absX = this.x;
      this.absY = this.y;
    } else {
      if (this.rotation == 0) {
        this.matA = this.scaleX * this.parent.matA;
        this.matB = this.scaleX * this.parent.matB;
        this.matC = this.scaleY * this.parent.matC;
        this.matD = this.scaleY * this.parent.matD;
      } else {
        // math_cos@16700
        cr = math_cos(this.rotation);
        // math_sin@16701
        sr = math_sin(this.rotation);
        var tmpA = this.scaleX * cr;
        var tmpB = this.scaleX * sr;
        var tmpC = this.scaleY * -sr;
        var tmpD = this.scaleY * cr;
        this.matA = tmpA * this.parent.matA + tmpB * this.parent.matC;
        this.matB = tmpA * this.parent.matB + tmpB * this.parent.matD;
        this.matC = tmpC * this.parent.matA + tmpD * this.parent.matC;
        this.matD = tmpC * this.parent.matB + tmpD * this.parent.matD;
      }
      this.absX = this.x * this.parent.matA + this.y * this.parent.matC + this.parent.absX;
      this.absY = this.x * this.parent.matB + this.y * this.parent.matD + this.parent.absY;
    }
  }

  function emitTile(tile: h2d.RenderContext, _: h2d.Tile) {
    if (h2d.$Object.nullDrawable == null) {
      h2d.$Object.nullDrawable = new h2d.Drawable@432(null);
    }
    if (this.filter != null) {
    }
    if (this.filter.smooth) {
    }
    h2d.$Object.nullDrawable.smooth = null;
    h2d.$Object.nullDrawable.absX = this.absX;
    h2d.$Object.nullDrawable.absY = this.absY;
    h2d.$Object.nullDrawable.matA = this.matA;
    h2d.$Object.nullDrawable.matB = this.matB;
    h2d.$Object.nullDrawable.matC = this.matC;
    h2d.$Object.nullDrawable.matD = this.matD;
    // drawTile@3280
  }

  function clipBounds(bounds: h2d.RenderContext, scaleX: h2d.col.Bounds, scaleY: other, _: other) {
    scaleX = if (scaleX == null) {
      1;
    } else {
      scaleX;
    };
    scaleY = if (scaleY == null) {
      1;
    } else {
      scaleY;
    };
    var view = ctx.tmpBounds;
    var absY = if (ctx.inFilter != null) {
      var f1 = ctx.baseShader.filterMatrixA__;
      var f2 = ctx.baseShader.filterMatrixB__;
      var tmpA = this.matA * f1.x + this.matB * f1.y;
      var tmpB = this.matA * f2.x + this.matB * f2.y;
      var tmpC = this.matC * f1.x + this.matD * f1.y;
      var tmpD = this.matC * f2.x + this.matD * f2.y;
      var tmpX = this.absX * f1.x + this.absY * f1.y + f1.z;
      var tmpY = this.absX * f2.x + this.absY * f2.y + f2.z;
      var matA = tmpA * ctx.viewA + tmpB * ctx.viewC / scaleX;
      var matB = tmpA * ctx.viewB + tmpB * ctx.viewD / scaleY;
      var matC = tmpC * ctx.viewA + tmpD * ctx.viewC / scaleX;
      var matD = tmpC * ctx.viewB + tmpD * ctx.viewD / scaleY;
      var absX = tmpX * ctx.viewA + tmpY * ctx.viewC + ctx.viewX;
      tmpX * ctx.viewB + tmpY * ctx.viewD + ctx.viewY;
    } else {
      matA = this.matA * ctx.viewA + this.matB * ctx.viewC / scaleX;
      matB = this.matA * ctx.viewB + this.matB * ctx.viewD / scaleY;
      matC = this.matC * ctx.viewA + this.matD * ctx.viewC / scaleX;
      matD = this.matC * ctx.viewB + this.matD * ctx.viewD / scaleY;
      absX = this.absX * ctx.viewA + this.absY * ctx.viewC + ctx.viewX;
      this.absX * ctx.viewB + this.absY * ctx.viewD + ctx.viewY;
    };
    view.xMin = 100000000000000000000;
    view.yMin = 100000000000000000000;
    view.xMax = -100000000000000000000;
    view.yMax = -100000000000000000000;
    view.xMin = bounds.xMin * matA + bounds.yMin * matC + absX;
    view.xMax = bounds.xMin * matA + bounds.yMin * matC + absX;
    view.yMin = bounds.xMin * matB + bounds.yMin * matD + absY;
    view.yMax = bounds.xMin * matB + bounds.yMin * matD + absY;
    view.xMin = bounds.xMax * matA + bounds.yMin * matC + absX;
    view.xMax = bounds.xMax * matA + bounds.yMin * matC + absX;
    view.yMin = bounds.xMax * matB + bounds.yMin * matD + absY;
    view.yMax = bounds.xMax * matB + bounds.yMin * matD + absY;
    view.xMin = bounds.xMin * matA + bounds.yMax * matC + absX;
    view.xMax = bounds.xMin * matA + bounds.yMax * matC + absX;
    view.yMin = bounds.xMin * matB + bounds.yMax * matD + absY;
    view.yMax = bounds.xMin * matB + bounds.yMax * matD + absY;
    view.xMin = bounds.xMax * matA + bounds.yMax * matC + absX;
    view.xMax = bounds.xMax * matA + bounds.yMax * matC + absX;
    view.yMin = bounds.xMax * matB + bounds.yMax * matD + absY;
    view.yMax = bounds.xMax * matB + bounds.yMax * matD + absY;
    view.xMin = -1;
    view.yMin = -1;
    view.xMax = 1;
    view.yMax = 1;
    var invDet = 1 / matA * matD - matB * matC;
    var sxMin = view.xMin;
    var syMin = view.yMin;
    var sxMax = view.xMax;
    var syMax = view.yMax;
    view.xMin = 100000000000000000000;
    view.yMin = 100000000000000000000;
    view.xMax = -100000000000000000000;
    view.yMax = -100000000000000000000;
    view.xMin = sxMin - absX * matD - syMin - absY * matC * invDet;
    view.xMax = sxMin - absX * matD - syMin - absY * matC * invDet;
    view.yMin = -sxMin - absX * matB + syMin - absY * matA * invDet;
    view.yMax = -sxMin - absX * matB + syMin - absY * matA * invDet;
    view.xMin = sxMax - absX * matD - syMin - absY * matC * invDet;
    view.xMax = sxMax - absX * matD - syMin - absY * matC * invDet;
    view.yMin = -sxMax - absX * matB + syMin - absY * matA * invDet;
    view.yMax = -sxMax - absX * matB + syMin - absY * matA * invDet;
    view.xMin = sxMin - absX * matD - syMax - absY * matC * invDet;
    view.xMax = sxMin - absX * matD - syMax - absY * matC * invDet;
    view.yMin = -sxMin - absX * matB + syMax - absY * matA * invDet;
    view.yMax = -sxMin - absX * matB + syMax - absY * matA * invDet;
    view.xMin = sxMax - absX * matD - syMax - absY * matC * invDet;
    view.xMax = sxMax - absX * matD - syMax - absY * matC * invDet;
    view.yMin = -sxMax - absX * matB + syMax - absY * matA * invDet;
    view.yMax = -sxMax - absX * matB + syMax - absY * matA * invDet;
    bounds.xMin = bounds.xMin;
    bounds.yMin = bounds.yMin;
    bounds.xMax = bounds.xMax;
    bounds.yMax = bounds.yMax;
  }

  function drawFilters(_: h2d.RenderContext) {
    // pushFilter@3255
    if (!ctx.pushFilter(this)) {
      return;
    }
    var bounds = ctx.tmpBounds;
    var total = new h2d.col.Bounds@598();
    this.filter.enable(ctx, this);
    var scaleY = if (this.filter.useScreenResolution) {
      var s = ctx.scene;
      var scaleX = s.viewportScaleX * this.filter.resolutionScale;
      s.viewportScaleY * this.filter.resolutionScale;
    } else {
      scaleX = this.filter.resolutionScale;
      this.filter.resolutionScale;
    };
    if (this.filter.autoBounds) {
      var maxExtent = this.filter.boundsExtend;
      bounds.xMin = bounds.xMin * scaleX - maxExtent;
      bounds.yMin = bounds.yMin * scaleY - maxExtent;
      bounds.xMax = bounds.xMax * scaleX + maxExtent;
      bounds.yMax = bounds.yMax * scaleY + maxExtent;
      total.xMin = bounds.xMin;
      total.xMax = bounds.xMax;
      total.yMin = bounds.yMin;
      total.yMax = bounds.yMax;
    } else {
      var scale = h2d.$Object.tmpPoint;
      scale.x = scaleX;
      scale.y = scaleY;
      this.filter.<field6>(this, bounds, scale);
      total.xMin = bounds.xMin;
      total.xMax = bounds.xMax;
      total.yMin = bounds.yMin;
      total.yMax = bounds.yMax;
      scaleX = scale.x;
      scaleY = scale.y;
    }
    // setFilterScale@3256
    ctx.setFilterScale(scaleX, scaleY);
    this.clipBounds(ctx, total, scaleX, scaleY);
    // math_floor@619
    var xMin = math_floor(total.xMin + 0.0000000001);
    // math_floor@619
    var yMin = math_floor(total.yMin + 0.0000000001);
    // math_ceil@621
    var width = math_ceil(total.xMax - xMin - 0.0000000001);
    // math_ceil@621
    var height = math_ceil(total.yMax - yMin - 0.0000000001);
    if (width > 0) {
      if (height > 0) {
      }
    }
    // popFilter@3258
    ctx.popFilter();
    // allocTarget@3741
    var t = allocTarget(ctx.textures, "filterTemp", width, height, false, null, null);
    // pushTarget@3259
    pushTarget(ctx, t, xMin, yMin, width, height);
    // clear@2560
    ctx.engine.clear(0, null, null);
    var oldAlpha = ctx.globalAlpha;
    var shader = ctx.baseShader;
    var oldA.x = shader.filterMatrixA__.x;
    var oldA.y = shader.filterMatrixA__.y;
    var oldA.z = shader.filterMatrixA__.z;
    var oldB.x = shader.filterMatrixB__.x;
    var oldB.y = shader.filterMatrixB__.y;
    var oldB.z = shader.filterMatrixB__.z;
    var invDet = 1 / this.matA * this.matD - this.matB * this.matC;
    var invA = this.matD * invDet * reg10;
    var invB = -this.matB * invDet * reg11;
    var invC = -this.matC * invDet * reg10;
    var invD = this.matA * invDet * reg11;
    var invX = -this.absX * invA + this.absY * invC;
    var invY = -this.absX * invB + this.absY * invD;
    shader.filterMatrixA__.x = invA;
    shader.filterMatrixA__.y = invC;
    shader.filterMatrixA__.z = invX;
    shader.filterMatrixB__.x = invB;
    shader.filterMatrixB__.y = invD;
    shader.filterMatrixB__.z = invY;
    ctx.globalAlpha = 1;
    this.drawContent(ctx);
    // fromTexture@8488
    var finalTile = fromTexture(t);
    finalTile.dx = reg23 / reg10;
    finalTile.dy = reg24 / reg11;
    var prev = finalTile;
    finalTile = this.filter.<field7>(ctx, prev);
    if (finalTile != null) {
      if (finalTile != prev) {
        finalTile.dx = finalTile.dx + reg23 / reg10;
        finalTile.dy = finalTile.dy + reg24 / reg11;
      }
      finalTile.width = finalTile.width / reg10;
      finalTile.height = finalTile.height / reg11;
    }
    shader.filterMatrixA__.x = oldA.x;
    shader.filterMatrixA__.y = oldA.y;
    shader.filterMatrixA__.z = oldA.z;
    shader.filterMatrixB__.x = oldB.x;
    shader.filterMatrixB__.y = oldB.y;
    shader.filterMatrixB__.z = oldB.z;
    // popTarget@3261
    ctx.popTarget();
    // popFilter@3258
    ctx.popFilter();
    ctx.globalAlpha = oldAlpha;
    if (finalTile == null) {
      return;
    }
    this.drawFiltered(ctx, finalTile);
  }

  function drawFiltered(tile: h2d.RenderContext, _: h2d.Tile) {
    var oldAlpha = ctx.globalAlpha;
    ctx.currentBlend = null;
    ctx.inFilterBlend = this.blendMode;
    ctx.globalAlpha = ctx.globalAlpha * this.alpha;
    this.emitTile(ctx, tile);
    ctx.globalAlpha = oldAlpha;
    ctx.inFilterBlend = null;
    ctx.currentBlend = null;
  }

  function drawRec(_: h2d.RenderContext) {
    if (!this.visible) {
      return;
    }
    if (this.posChanged) {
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
    if (this.filter != null) {
    }
    if (this.filter.autoBounds()) {
      // drawFilters@3123
      this.drawFilters(ctx);
    } else {
      var old = ctx.globalAlpha;
      ctx.globalAlpha = ctx.globalAlpha * this.alpha;
      this.drawContent(ctx);
      ctx.globalAlpha = old;
    }
  }

  function drawContent(_: h2d.RenderContext) {
    if (ctx.front2back) {
      var i = this.children.length;
      while (i > 0) {
        reg6--;
        if (this.children.length <= reg6) {
        }
        this.children.array[reg6].posChanged(ctx);
      }
      this.draw(ctx);
    } else {
      this.draw(ctx);
      while (this.children.length > 0) {
        if (this.children.length <= 0) {
          var c = null;
        }
        c = this.children.array[0];
        0++;
        c.posChanged(ctx);
      }
    }
  }

  function set_x(_: Float): Float {
    this.posChanged = true;
    this.x = v;
    return v;
  }

  function set_y(_: Float): Float {
    this.posChanged = true;
    this.y = v;
    return v;
  }

  function set_scaleX(_: Float): Float {
    this.posChanged = true;
    this.scaleX = v;
    return v;
  }

  function set_scaleY(_: Float): Float {
    this.posChanged = true;
    this.scaleY = v;
    return v;
  }

  function set_rotation(_: Float): Float {
    this.posChanged = true;
    this.rotation = v;
    return v;
  }

  function move(dy: Float, _: Float) {
    // math_cos@16700
    // math_sin@16701
    this.posChanged = true;
    this.x = this.x + dx * math_cos(this.rotation) - dy * math_sin(this.rotation);
    // math_sin@16701
    // math_cos@16700
    this.posChanged = true;
    this.y = this.y + dx * math_sin(this.rotation) + dy * math_cos(this.rotation);
  }

  function setPosition(y: Float, _: Float) {
    this.posChanged = true;
    this.x = x;
    this.posChanged = true;
    this.y = y;
  }

  function rotate(_: Float) {
    this.posChanged = true;
    this.rotation = this.rotation + v;
  }

  function scale(_: Float) {
    this.posChanged = true;
    this.scaleX = this.scaleX * v;
    this.posChanged = true;
    this.scaleY = this.scaleY * v;
  }

  function setScale(_: Float) {
    this.posChanged = true;
    this.scaleX = v;
    this.posChanged = true;
    this.scaleY = v;
  }

  function getChildAt(_: Int): h2d.Object {
    if (this.children.length <= n) {
    }
    return this.children.array[n];
  }

  function getChildIndex(_: h2d.Object): Int {
    while (this.children.length > 0) {
      var i = 0;
      i++;
      if (this.children.length <= i) {
      }
      if (this.children.array[i] == o) {
        return i;
      }
    }
    return -1;
  }

  function getObjectByName(_: <none>): h2d.Object {
    if (this.name == name) {
      return this;
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      // getObjectByName@3139
      var o = c.getObjectByName(name);
      if (o != null) {
        return o;
      }
    }
    return null;
  }

  function get_numChildren(): Int {
    return this.children.length;
  }

  function iterator(): hxd.impl.ArrayIterator_h2d_Object {
    return new hxd.impl.ArrayIterator_h2d_Object@11175(this.children);
  }

  function toString(): <none> {
    // getClass@15771
    // getClassName@15770
    var c = getClassName(getClass(this));
    if (this.name == null) {
      return c;
    }
    // __add__@21
    // __add__@21
    // __add__@21
    return this.name + "(" + c + ")";
  }

  function contentChanged(_: h2d.Object) {}

  function constraintSize(maxHeight: Float, _: Float) {}

  function __string(): hl.Bytes {
    // toString@3142
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

