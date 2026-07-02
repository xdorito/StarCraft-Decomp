// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.filter.$AbstractMask extends hl.Class {

  dynamic function __constructor__(_: h2d.Object) {
    this.bindCount = 0;
    // __constructor__@3853
    __constructor__(this);
    this.hide = new h2d.filter.Hide@12932();
    // set_mask@20592
    this.maskMatrix = new h2d.col.Matrix@1353();
    this.tmpMatrix = new h2d.col.Matrix@1353();
  }
}

class h2d.filter.$Hide extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@3853
    __constructor__(this);
    this.boundsExtend = 1;
  }
}

class h2d.filter.AbstractMask extends h2d.filter.Filter {
  var hide: h2d.filter.Hide;
  var maskMatrix: h2d.col.Matrix;
  var tmpMatrix: h2d.col.Matrix;
  var obj: h2d.Object;
  var bindCount: Int;
  var mask: h2d.Object;
  var maskVisible: Bool;

  static function __constructor__(mask: h2d.filter.AbstractMask, _: h2d.Object) {
    this.bindCount = 0;
    // __constructor__@3853
    __constructor__(this);
    this.hide = new h2d.filter.Hide@12932();
    // set_mask@20592
    this.maskMatrix = new h2d.col.Matrix@1353();
    this.tmpMatrix = new h2d.col.Matrix@1353();
  }

  function set_maskVisible(_: Bool): Bool {
    this.hide.maskVisible = b;
    this.maskVisible = b;
    return b;
  }

  function bind(_: h2d.Object) {
    this.bindCount++;
    this.bindCount = this.bindCount;
    if (this.bindCount == 1) {
      // set_mask@20592
    }
  }

  function unbind(_: h2d.Object) {
    this.bindCount--;
    this.bindCount = this.bindCount;
    if (this.bindCount == 0) {
      // set_mask@20592
    }
  }

  function set_mask(_: h2d.Object): h2d.Object {
    if (this.mask != null) {
      if (this.mask.filter == this.hide) {
        // set_filter@3095
      }
    }
    this.mask = m;
    if (m != null) {
      if (this.bindCount > 0) {
        if (m.filter != null) {
          // isOfType@387
          if (isOfType(m.filter, h2d.filter.$Hide)) {
            // thrown@23
            throw thrown("Same mask can't be part of several filters")
          }
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Can't set mask with filter " + string(m.filter))
        }
        // set_filter@3095
      }
    }
    this.hide.input = null;
    return m;
  }

  function getMaskTexture(tile: h2d.RenderContext, _: h2d.Tile): h3d.mat.Texture {
    var t = if (this.hide.input == null) {
      null;
    } else {
      this.hide.input.innerTex;
    };
    if (t == null) {
      return null;
    }
    // getMatrix@3109
    this.mask.getMatrix(this.maskMatrix);
    this.maskMatrix.x = this.maskMatrix.x + this.maskMatrix.a * this.hide.input.dx + this.maskMatrix.c * this.hide.input.dy;
    this.maskMatrix.y = this.maskMatrix.y + this.maskMatrix.b * this.hide.input.dx + this.maskMatrix.d * this.hide.input.dy;
    // invert@6483
    this.maskMatrix.invert();
    // getMatrix@3109
    this.obj.getMatrix(this.tmpMatrix);
    this.tmpMatrix.x = this.tmpMatrix.x + this.tmpMatrix.a * tile.dx + this.tmpMatrix.c * tile.dy;
    this.tmpMatrix.y = this.tmpMatrix.y + this.tmpMatrix.b * tile.dx + this.tmpMatrix.d * tile.dy;
    // multiply@6493
    this.maskMatrix.multiply(this.tmpMatrix, this.maskMatrix);
    // getFilterScale@3257
    var resolutionScale = ctx.getFilterScale(h2d.$Object.tmpPoint);
    this.maskMatrix.x = this.maskMatrix.x / tile.width / resolutionScale.x;
    this.maskMatrix.y = this.maskMatrix.y / tile.height / resolutionScale.y;
    this.maskMatrix.a = this.maskMatrix.a * tile.width / this.hide.inputWidth;
    this.maskMatrix.c = this.maskMatrix.c * tile.width / this.hide.inputWidth;
    this.maskMatrix.x = this.maskMatrix.x * tile.width / this.hide.inputWidth;
    this.maskMatrix.b = this.maskMatrix.b * tile.height / this.hide.inputHeight;
    this.maskMatrix.d = this.maskMatrix.d * tile.height / this.hide.inputHeight;
    this.maskMatrix.y = this.maskMatrix.y * tile.height / this.hide.inputHeight;
    if (this.smooth) {
    }
    // set_filter@2623
    return t;
  }

  function sync(obj: h2d.RenderContext, _: h2d.Object) {
    this.obj = obj;
    if (this.mask != null) {
    }
    if (this.hide.frame != ctx.frame) {
      var p = obj;
      while (p != null) {
        if (p == this.mask) {
          // thrown@23
          throw thrown("You can't mask with one of the object parents")
        }
        p = p.parent;
      }
      this.hide.input = null;
    }
  }

  function set_resolutionScale(_: Float): Float {
    // set_resolutionScale@3846
    // set_resolutionScale@3846
    return this.set_resolutionScale(v);
  }

  function set_useScreenResolution(_: Bool): Bool {
    // set_useScreenResolution@3847
    // set_useScreenResolution@3847
    return this.set_useScreenResolution(v);
  }
}

class h2d.filter.Hide extends h2d.filter.Filter {
  var frame: Int;
  var input: h2d.Tile;
  var maskVisible: Bool;
  var inputWidth: Int;
  var inputHeight: Int;

  static function __constructor__(_: h2d.filter.Hide) {
    // __constructor__@3853
    __constructor__(this);
    this.boundsExtend = 1;
  }

  function draw(input: h2d.RenderContext, _: h2d.Tile): h2d.Tile {
    this.frame = ctx.frame;
    this.input = input;
    // math_ceil@621
    // math_floor@619
    this.inputWidth = math_ceil(input.width + input.x) - math_floor(input.x);
    // math_ceil@621
    // math_floor@619
    this.inputHeight = math_ceil(input.height + input.y) - math_floor(input.y);
    if (this.maskVisible) {
      return input;
    }
    return null;
  }
}

