// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.RadialFillIcon extends ui.comp.Icon {
  var shader: shaders.ui.RadialFill;
  var start: Float;
  var progress: Float;
  var invert: Bool;
  static var ref: domkit.CompRadialFillIcon;

  static function __constructor__(icon: ui.comp.RadialFillIcon, tile: <none>, parent: h2d.Tile, _: h2d.Object) {
    // __constructor__@10269
    __constructor__(this, icon, tile, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("radial-fill-icon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("radial-fill-icon", null);
    }
    this.shader = new shaders.ui.RadialFill@2243();
    // addShader@3336
  }

  function set_start(_: Float): Float {
    this.shader.start__ = v;
    this.start = v;
    return v;
  }

  function set_progress(_: Float): Float {
    this.shader.progress__ = v;
    this.progress = v;
    return v;
  }

  function set_invert(_: Bool): Bool {
    this.shader.constModified = true;
    this.shader.invert__ = b;
    this.invert = b;
    return b;
  }
}

class ui.comp.$RadialFillIcon extends hl.Class {
  var ref: domkit.CompRadialFillIcon;

  dynamic function __constructor__(tile: <none>, parent: h2d.Tile, _: h2d.Object) {
    // __constructor__@10269
    __constructor__(this, icon, tile, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("radial-fill-icon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("radial-fill-icon", null);
    }
    this.shader = new shaders.ui.RadialFill@2243();
    // addShader@3336
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.RadialFillIcon {
  return new ui.comp.RadialFillIcon@2242(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

