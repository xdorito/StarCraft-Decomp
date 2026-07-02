// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.ui.$DynamicBackground extends hl.Class {
  var ref: domkit.CompDynamicBackground;

  dynamic function __constructor__(parent: h2d.Tile, _: h2d.Object) {
    this.imageOffsetY = 0;
    this.imageOffsetX = 0;
    this._margin = new h3d.Vector4Impl@323(0, 0, 0, 0);
    this.shader = new shiro.ui.DynamicBackgroundShader@11226();
    this.blendMode = [unknown enum variant];
    var tmp = this.dom;
    if (tmp == null) {
      this.dom = [missing expr];
    }
  }
}

class shiro.ui.$DynamicBackgroundShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.pixelPerfect__ = false;
    this.outlineOffset__ = 0;
    this.separateThicknesses__ = false;
    this.outlineThickness__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.outlineColor__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.useOutline__ = false;
    this.useBorderTex__ = false;
    this.gradAlpha__ = 1;
    this.gradAngle__ = 0;
    this.gradColor2__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.gradColor1__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.gradBlendMode__ = 0;
    this.useGradient__ = false;
    this.imgOffset__ = new h3d.VectorImpl@664(0, 0, 0);
    this.imgScale__ = 1;
    this.imgAlpha__ = 1;
    this.imgAngle__ = 0;
    this.imgBounds__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.imgBlendMode__ = 0;
    this.imgScaleMode__ = 0;
    this.useImage__ = false;
    this.shadowColor__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.shadowSpreadRadius__ = new h3d.VectorImpl@664(0, 0, 0);
    this.shadowBlurRadius__ = 0;
    this.shadowOffset__ = new h3d.VectorImpl@664(0, 0, 0);
    this.shadowInset__ = false;
    this.useShadow__ = false;
    this.backgroundColor__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.margins__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.borderSkew__ = new h3d.VectorImpl@664(0, 0, 0);
    this.borderBevel__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.borderRadius__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.smoothSpan__ = 1;
    this.size__ = new h3d.VectorImpl@664(0, 0, 0);
  }
}

class shiro.ui.DynamicBackground extends h2d.ScaleGrid {
  var borderRadius: other;
  var borderBevel: other;
  var borderSkew: other;
  var _margin: h3d.Vector4Impl;
  var imageTile: h2d.Tile;
  var imageOffsetX: Int;
  var imageOffsetY: Int;
  var shader: shiro.ui.DynamicBackgroundShader;
  var : other;
  static var ref: domkit.CompDynamicBackground;

  static function __constructor__(tile: shiro.ui.DynamicBackground, parent: h2d.Tile, _: h2d.Object) {
    this.imageOffsetY = 0;
    this.imageOffsetX = 0;
    this._margin = new h3d.Vector4Impl@323(0, 0, 0, 0);
    this.shader = new shiro.ui.DynamicBackgroundShader@11226();
    this.blendMode = [unknown enum variant];
    var tmp = this.dom;
    if (tmp == null) {
      this.dom = [missing expr];
    }
  }

  function set_smoothSpan(_: Float): Float {
    this.shader.constModified = true;
    if (v == 0) {
    }
    this.shader.pixelPerfect__ = false;
    this.shader.smoothSpan__ = 0.001;
    return reg4;
  }

  function set_borderStyle(_: hl.types.ArrayObj): hl.types.ArrayObj {
    if (v == null) {
      return null;
    }
    while (v.length > 0) {
      if (v.length <= 0) {
        var e = null;
      }
      e = v.array[0];
      0++;
      switch (e.constructorIndex) {
        case 0:
          var top = e.0;
          var right = e.1;
          var bottom = e.2;
          var left = e.3;
          this.borderRadius = {bottom: bottom, left: left, right: right, top: top};
        case 1:
          top = e.0;
          right = e.1;
          bottom = e.2;
          left = e.3;
          this.borderBevel = {bottom: bottom, left: left, right: right, top: top};
        case 2:
          left = e.0;
          right = e.1;
          this.borderSkew = {left: left, right: right};
      }
    }
    return v;
  }

  function set_margin(_: other): other {
    if (v == null) {
      this._margin.x = 0;
      this._margin.y = 0;
      this._margin.z = 0;
      this._margin.w = 0;
    } else {
      this._margin.x = v.top;
      this._margin.y = v.right;
      this._margin.z = v.bottom;
      this._margin.w = v.left;
    }
    return v;
  }

  function set_marginLeft(_: Int): Int {
    this.shader.margins__.w = v;
    return v;
  }

  function set_marginRight(_: Int): Int {
    this.shader.margins__.y = v;
    return v;
  }

  function set_marginTop(_: Int): Int {
    this.shader.margins__.x = v;
    return v;
  }

  function set_marginBottom(_: Int): Int {
    this.shader.margins__.z = v;
    return v;
  }

  function set_background(_: Int): Int {
    this.shader.backgroundColor__.x = v >> 16 && 255 / 255;
    this.shader.backgroundColor__.y = v >> 8 && 255 / 255;
    this.shader.backgroundColor__.z = v && 255 / 255;
    this.shader.backgroundColor__.w = v >> 24 / 255;
    return v;
  }

  function set_backgroundAlpha(_: Float): Float {
    this.shader.backgroundColor__.w = v;
    return v;
  }

  function set_shadow(_: other): other {
    this.shader.constModified = true;
    if (s != null) {
    }
    this.shader.useShadow__ = false;
    if (s != null) {
      this.shader.shadowColor__.x = s.color >> 16 && 255 / 255;
      this.shader.shadowColor__.y = s.color >> 8 && 255 / 255;
      this.shader.shadowColor__.z = s.color && 255 / 255;
      this.shader.shadowColor__.w = s.color >> 24 / 255;
      // set_shadowOffsetX@18140
      // set_shadowOffsetY@18141
      // set_shadowBlurRadius@18142
      // set_shadowSpreadRadiusX@18144
      // set_shadowSpreadRadiusY@18145
      this.shader.constModified = true;
      this.shader.shadowInset__ = s.inset;
    }
    return s;
  }

  function set_shadowInset(_: Bool): Bool {
    this.shader.constModified = true;
    this.shader.shadowInset__ = v;
    return v;
  }

  function set_shadowColor(_: Int): Int {
    this.shader.shadowColor__.x = v >> 16 && 255 / 255;
    this.shader.shadowColor__.y = v >> 8 && 255 / 255;
    this.shader.shadowColor__.z = v && 255 / 255;
    this.shader.shadowColor__.w = v >> 24 / 255;
    return v;
  }

  function set_shadowAlpha(_: Float): Float {
    this.shader.shadowColor__.w = v;
    return v;
  }

  function set_shadowOffsetX(_: Float): Float {
    this.shader.shadowOffset__.x = v;
    return v;
  }

  function set_shadowOffsetY(_: Float): Float {
    this.shader.shadowOffset__.y = v;
    return v;
  }

  function set_shadowBlurRadius(_: Float): Float {
    this.shader.shadowBlurRadius__ = v;
    return v;
  }

  function set_shadowSpreadRadius(_: Float): Float {
    // set_shadowSpreadRadiusX@18144
    // set_shadowSpreadRadiusY@18145
    return v;
  }

  function set_shadowSpreadRadiusX(_: Float): Float {
    this.shader.shadowSpreadRadius__.x = v;
    return v;
  }

  function set_shadowSpreadRadiusY(_: Float): Float {
    this.shader.shadowSpreadRadius__.y = v;
    return v;
  }

  function setTexture(_: h3d.mat.Texture) {
    if (t == null) {
      this.shader.constModified = true;
      this.shader.useImage__ = false;
      this.shader.imgTex__ = null;
    } else {
      this.shader.constModified = true;
      this.shader.useImage__ = true;
      this.shader.imgTex__ = t;
    }
  }

  function set_image(_: other): other {
    if (v != null) {
      try {
        // load@11797
        // toTexture@11785
        // setTexture@18146
        this.setTexture(get_loader().load(v.path).toTexture());
        // set_imageMode@18158
        this.shader.imgBounds__.x = 0;
        this.shader.imgBounds__.y = 0;
        this.shader.imgBounds__.z = 1;
        this.shader.imgBounds__.w = 1;
      }
    }
    return v;
  }

  function set_imageTile(_: h2d.Tile): h2d.Tile {
    if (t != null) {
      // setTexture@18146
      this.setTexture(t.innerTex);
      this.shader.imgBounds__.x = t.u;
      this.shader.imgBounds__.y = t.v;
      this.shader.imgBounds__.z = t.u2;
      this.shader.imgBounds__.w = t.v2;
    }
    this.imageTile = t;
    return t;
  }

  function set_imageTilePos(_: other): other {
    if (this.imageTile == null) {
      return pos;
    }
    if (pos == null) {
      new dynobj@10325()["p"] = 0;
      pos = new dynobj@10325();
    }
    var tex = this.imageTile.innerTex;
    if (pos.y == null) {
      // math_ceil@621
      // math_floor@619
      if (math_ceil(this.imageTile.width + this.imageTile.x) - math_floor(this.imageTile.x) == tex.width) {
      }
    }
    if (false) {
      // math_ceil@621
      // math_floor@619
      // setPosition@8469
      this.imageTile.setPosition(0, pos.p * math_ceil(this.imageTile.height + this.imageTile.y) - math_floor(this.imageTile.y));
    } else {
      // math_ceil@621
      // math_floor@619
      // math_ceil@621
      // math_floor@619
      // setPosition@8469
      this.imageTile.setPosition(pos.p * math_ceil(this.imageTile.width + this.imageTile.x) - math_floor(this.imageTile.x), pos.y * math_ceil(this.imageTile.height + this.imageTile.y) - math_floor(this.imageTile.y));
    }
    // set_imageTile@18148
    return pos;
  }

  function set_imageTilePosX(_: Int): other {
    if (this.imageTile == null) {
      return x;
    }
    // math_ceil@621
    // math_floor@619
    // math_floor@619
    // setPosition@8469
    this.imageTile.setPosition(x * math_ceil(this.imageTile.width + this.imageTile.x) - math_floor(this.imageTile.x), math_floor(this.imageTile.y));
    // set_imageTile@18148
    return x;
  }

  function set_imageTilePosY(_: Int): other {
    if (this.imageTile == null) {
      return y;
    }
    // math_floor@619
    // math_ceil@621
    // math_floor@619
    // setPosition@8469
    this.imageTile.setPosition(math_floor(this.imageTile.x), y * math_ceil(this.imageTile.height + this.imageTile.y) - math_floor(this.imageTile.y));
    // set_imageTile@18148
    return y;
  }

  function set_imageOffsetX(_: Int): Int {
    this.shader.imgOffset__.x = x;
    this.shader.imgOffset__.y = this.imageOffsetY;
    this.shader.imgOffset__.z = 0;
    this.imageOffsetX = x;
    return x;
  }

  function set_imageOffsetY(_: Int): Int {
    this.shader.imgOffset__.x = this.imageOffsetX;
    this.shader.imgOffset__.y = y;
    this.shader.imgOffset__.z = 0;
    this.imageOffsetY = y;
    return y;
  }

  function set_imageAlpha(_: other): other {
    if (v != null) {
    }
    this.shader.imgAlpha__ = 1;
    return 1;
  }

  function set_imageAngle(_: Float): Float {
    this.shader.imgAngle__ = v;
    return v;
  }

  function set_imageScale(_: other): other {
    if (v != null) {
    }
    this.shader.imgScale__ = 1;
    return 1;
  }

  function set_imageBlend(_: other): other {
    this.shader.constModified = true;
    this.shader.imgBlendMode__ = v;
    return v;
  }

  function set_imageMode(_: other): other {
    this.shader.constModified = true;
    this.shader.imgScaleMode__ = v;
    return v;
  }

  function set_gradient(_: other): other {
    if (v == null) {
      this.shader.constModified = true;
      this.shader.useGradient__ = false;
    } else {
      this.shader.constModified = true;
      this.shader.useGradient__ = true;
      this.shader.gradAngle__ = v.angle * 3.141592653589793 / 180;
      this.shader.gradColor1__.x = v.color1 >> 16 && 255 / 255;
      this.shader.gradColor1__.y = v.color1 >> 8 && 255 / 255;
      this.shader.gradColor1__.z = v.color1 && 255 / 255;
      this.shader.gradColor1__.w = v.color1 >> 24 / 255;
      this.shader.gradColor2__.x = v.color2 >> 16 && 255 / 255;
      this.shader.gradColor2__.y = v.color2 >> 8 && 255 / 255;
      this.shader.gradColor2__.z = v.color2 && 255 / 255;
      this.shader.gradColor2__.w = v.color2 >> 24 / 255;
    }
    return v;
  }

  function set_gradientColor1(_: Int): Int {
    this.shader.gradColor1__.x = v >> 16 && 255 / 255;
    this.shader.gradColor1__.y = v >> 8 && 255 / 255;
    this.shader.gradColor1__.z = v && 255 / 255;
    this.shader.gradColor1__.w = v >> 24 / 255;
    return v;
  }

  function set_gradientColor2(_: Int): Int {
    this.shader.gradColor2__.x = v >> 16 && 255 / 255;
    this.shader.gradColor2__.y = v >> 8 && 255 / 255;
    this.shader.gradColor2__.z = v && 255 / 255;
    this.shader.gradColor2__.w = v >> 24 / 255;
    return v;
  }

  function set_gradientAngle(_: Float): Float {
    this.shader.gradAngle__ = v;
    return v;
  }

  function set_gradientAlpha(_: other): other {
    if (v != null) {
    }
    this.shader.gradAlpha__ = 1;
    return v;
  }

  function set_gradientBlend(_: other): other {
    this.shader.constModified = true;
    this.shader.gradBlendMode__ = v;
    return v;
  }

  function set_borderTex(_: <none>): <none> {
    if (v == null) {
      this.shader.constModified = true;
      this.shader.useBorderTex__ = false;
    } else {
      try {
        // load@11797
        // toTexture@11785
        this.shader.borderTex__ = get_loader().load(v).toTexture();
        // set_wrap@2624
        this.shader.constModified = true;
        this.shader.useBorderTex__ = true;
      }
    }
    return v;
  }

  function set_outline(_: other): other {
    if (v == null) {
      this.shader.constModified = true;
      this.shader.useOutline__ = false;
    } else {
      this.shader.constModified = true;
      this.shader.useOutline__ = true;
      this.shader.outlineColor__.x = v.color >> 16 && 255 / 255;
      this.shader.outlineColor__.y = v.color >> 8 && 255 / 255;
      this.shader.outlineColor__.z = v.color && 255 / 255;
      this.shader.outlineColor__.w = v.color >> 24 / 255;
      this.shader.outlineThickness__.x = v.thick;
      this.shader.outlineThickness__.y = v.thick;
      this.shader.outlineThickness__.z = v.thick;
      this.shader.outlineThickness__.w = v.thick;
      this.shader.constModified = true;
      this.shader.separateThicknesses__ = false;
    }
    return v;
  }

  function set_outlineColor(_: Int): Int {
    this.shader.outlineColor__.x = v >> 16 && 255 / 255;
    this.shader.outlineColor__.y = v >> 8 && 255 / 255;
    this.shader.outlineColor__.z = v && 255 / 255;
    this.shader.outlineColor__.w = v >> 24 / 255;
    return v;
  }

  function set_outlineThickness(_: other): other {
    if (v == null) {
      this.shader.outlineThickness__.x = 0;
      this.shader.outlineThickness__.y = 0;
      this.shader.outlineThickness__.z = 0;
      this.shader.outlineThickness__.w = 0;
      this.shader.constModified = true;
      this.shader.separateThicknesses__ = false;
    } else {
      this.shader.outlineThickness__.x = v.top;
      this.shader.outlineThickness__.y = v.right;
      this.shader.outlineThickness__.z = v.bottom;
      this.shader.outlineThickness__.w = v.left;
      this.shader.constModified = true;
      if (v.left == v.top) {
        if (v.left == v.right) {
        }
      }
      if (v.left == v.bottom) {
      }
      this.shader.separateThicknesses__ = true;
    }
    return v;
  }

  function set_outlineOffset(_: Float): Float {
    this.shader.outlineOffset__ = v;
    return v;
  }

  function set_outlineAlpha(_: Float): Float {
    this.shader.outlineColor__.w = v;
    return v;
  }

  function checkUpdate() {}

  function sync(_: h2d.RenderContext) {
    this.posChanged = true;
    this.x = 0;
    this.posChanged = true;
    this.y = 0;
    // check@14
    var flowParent = if (h2d.$Flow.check(this.parent)) {
      this.parent;
    } else {
      null;
    };
    var extraMargin = 0;
    if (this.shader.useShadow__) {
      if (!this.shader.shadowInset__) {
      }
    }
    // math_ceil@621
    extraMargin = math_ceil(this.shader.shadowOffset__.x + this.shader.shadowSpreadRadius__.x + this.shader.shadowBlurRadius__);
    extraMargin = -this.shader.outlineOffset__ + 1;
    if (flowParent != null) {
      if (this == flowParent.background) {
        // math_ceil@621
        // set_width@11158
        // math_ceil@621
        // set_height@11159
        // set_width@11158
        // set_height@11159
        this.posChanged = true;
        this.x = this.x - extraMargin;
        this.posChanged = true;
        this.y = this.y - extraMargin;
      }
    }
    // calcAbsPos@3120
    this.calcAbsPos();
    this.shader.size__.x = this.width;
    this.shader.size__.y = this.height;
    this.shader.size__.z = 0;
    this.shader.margins__.x = this._margin.x;
    this.shader.margins__.y = this._margin.y;
    this.shader.margins__.z = this._margin.z;
    this.shader.margins__.w = this._margin.w;
    this.shader.margins__.x = this.shader.margins__.x + extraMargin;
    this.shader.margins__.y = this.shader.margins__.y + extraMargin;
    this.shader.margins__.z = this.shader.margins__.z + extraMargin;
    this.shader.margins__.w = this.shader.margins__.w + extraMargin;
    if (this.borderRadius != null) {
    }
    var maxRad = this.width / 2;
    var v = this.borderRadius;
    this.shader.borderRadius__.x = v.top;
    this.shader.borderRadius__.y = v.right;
    this.shader.borderRadius__.z = v.bottom;
    this.shader.borderRadius__.w = v.left;
    this.shader.borderRadius__.x = 0;
    this.shader.borderRadius__.y = 0;
    this.shader.borderRadius__.z = 0;
    this.shader.borderRadius__.w = 0;
    if (this.borderBevel != null) {
    }
    var maxBev = this.width / 2;
    v = this.borderBevel;
    this.shader.borderBevel__.x = v.top;
    this.shader.borderBevel__.y = v.right;
    this.shader.borderBevel__.z = v.bottom;
    this.shader.borderBevel__.w = v.left;
    this.shader.borderBevel__.x = 0;
    this.shader.borderBevel__.y = 0;
    this.shader.borderBevel__.z = 0;
    this.shader.borderBevel__.w = 0;
    if (this.borderSkew != null) {
      var maxSkew = this.width / 4;
      v = this.borderSkew;
    }
    this.shader.borderSkew__.x = v.left;
    this.shader.borderSkew__.y = v.right;
    this.shader.borderSkew__.z = 0;
    this.shader.borderSkew__.x = 0;
    this.shader.borderSkew__.y = 0;
    this.shader.borderSkew__.z = 0;
    // sync@11170
    this.sync(ctx);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.ui.DynamicBackground {
  return new shiro.ui.DynamicBackground@11223(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_margin@18129
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: shiro.ui.DynamicBackground, v: Int) {
  // set_marginLeft@18130
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: shiro.ui.DynamicBackground, v: Int) {
  // set_marginRight@18131
}

static function <none>(o: shiro.ui.DynamicBackground, v: Int) {
  // set_marginTop@18132
}

static function <none>(o: shiro.ui.DynamicBackground, v: Int) {
  // set_marginBottom@18133
}

static function <none>(o: shiro.ui.DynamicBackground, v: Int) {
  // set_background@18134
}

static function <none>(_: Function, _: Int, _: Int, _: Float): Int {
  return reg0(reg1, reg2, reg3);
}

static function <none>(o: shiro.ui.DynamicBackground, v: Float) {
  // set_backgroundAlpha@18135
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: shiro.ui.DynamicBackground, v: Float) {
  // set_smoothSpan@18127
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  o.borderRadius = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  o.borderBevel = v;
}

static function <none>(o: shiro.ui.DynamicBackground, v: hl.types.ArrayObj) {
  // set_borderStyle@18128
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_shadow@18136
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(o: shiro.ui.DynamicBackground, v: Bool) {
  // set_shadowInset@18137
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: shiro.ui.DynamicBackground, v: Int) {
  // set_shadowColor@18138
}

static function <none>(o: shiro.ui.DynamicBackground, v: Float) {
  // set_shadowAlpha@18139
}

static function <none>(o: shiro.ui.DynamicBackground, v: Float) {
  // set_shadowOffsetX@18140
}

static function <none>(o: shiro.ui.DynamicBackground, v: Float) {
  // set_shadowOffsetY@18141
}

static function <none>(o: shiro.ui.DynamicBackground, v: Float) {
  // set_shadowBlurRadius@18142
}

static function <none>(o: shiro.ui.DynamicBackground, v: Float) {
  // set_shadowSpreadRadius@18143
}

static function <none>(o: shiro.ui.DynamicBackground, v: Float) {
  // set_shadowSpreadRadiusX@18144
}

static function <none>(o: shiro.ui.DynamicBackground, v: Float) {
  // set_shadowSpreadRadiusY@18145
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_image@18147
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(o: shiro.ui.DynamicBackground, v: h2d.Tile) {
  // set_imageTile@18148
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_imageTilePos@18149
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_imageTilePosX@18150
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_imageTilePosY@18151
}

static function <none>(o: shiro.ui.DynamicBackground, v: Int) {
  // set_imageOffsetX@18152
}

static function <none>(o: shiro.ui.DynamicBackground, v: Int) {
  // set_imageOffsetY@18153
}

static function <none>(v: other, _: other): other {
  if (v.0 == null) {
  } else {
    // closure : <none>@18411
  }
  // parseNone@8584
  return v.1.parseNone(v.0.<none>, reg1);
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_imageAlpha@18154
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: shiro.ui.DynamicBackground, v: Float) {
  // set_imageAngle@18155
}

static function <none>(v: other, _: other): other {
  if (v.0 == null) {
  } else {
    // closure : <none>@18411
  }
  // parseNone@8584
  return v.1.parseNone(v.0.<none>, reg1);
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_imageScale@18156
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_imageBlend@18157
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_imageMode@18158
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_gradient@18159
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(o: shiro.ui.DynamicBackground, v: Int) {
  // set_gradientColor1@18160
}

static function <none>(o: shiro.ui.DynamicBackground, v: Int) {
  // set_gradientColor2@18161
}

static function <none>(o: shiro.ui.DynamicBackground, v: Float) {
  // set_gradientAngle@18162
}

static function <none>(v: other, _: other): other {
  if (v.0 == null) {
  } else {
    // closure : <none>@18411
  }
  // parseNone@8584
  return v.1.parseNone(v.0.<none>, reg1);
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_gradientAlpha@18163
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_gradientBlend@18164
}

static function <none>(o: shiro.ui.DynamicBackground, v: <none>) {
  // set_borderTex@18165
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_outline@18166
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(o: shiro.ui.DynamicBackground, v: Int) {
  // set_outlineColor@18167
}

static function <none>(o: shiro.ui.DynamicBackground, v: other) {
  // set_outlineThickness@18168
}

static function <none>(o: shiro.ui.DynamicBackground, v: Float) {
  // set_outlineOffset@18169
}

static function <none>(o: shiro.ui.DynamicBackground, v: Float) {
  // set_outlineAlpha@18170
}

