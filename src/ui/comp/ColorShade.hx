// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.ColorBox extends ui.comp.Element {
  var value: Int;
  var bmpFx: h2d.Bitmap;
  var color: h2d.Bitmap;
  var corner: h2d.Bitmap;
  static var ref: domkit.CompColorBox;

  static function __constructor__(value: ui.comp.ColorBox, selected: other, parent: other, _: h2d.Object) {
    if (value == null) {
    }
    // __constructor__@8666
    __constructor__(this, parent);
    this.color = null;
    this.corner = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("color-box", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("color-box", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "color"});
    this.color = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "corner"});
    this.corner = tmp.obj;
    // loadCache@11798
    // toTile@7803
    var __attrib = get_loader().loadCache("ui/comps/corner.png", hxd.res.$Image).toTile();
    // set_src@18779
    set_src(tmp.obj, __attrib);
    // initStyle@3802
    tmp.initStyle("src", __attrib);
    // set_value@15597
    // set_visible@3102
  }

  function set_value(_: Int): Int {
    if (c != 0) {
      // fromColor@8485
      // set_tile@10266
    } else {
      // loadCache@11798
      // toTile@7803
      // set_tile@10266
    }
    this.value = c;
    return c;
  }

  function playSelectFx() {
    if (this.bmpFx != null) {
      if (this.bmpFx != null) {
        if (this.bmpFx.parent != null) {
          this.bmpFx.parent.visible(this.bmpFx);
        }
      }
    }
    // getSize@3090
    var size = this.color.getSize(null);
    this.bmpFx = new h2d.Bitmap@1107([missing expr], this);
  }

  function update(_: Float) {
    if (this.bmpFx != null) {
      this.bmpFx.alpha = this.bmpFx.alpha - dt * 8;
      if (this.bmpFx != null) {
        if (this.bmpFx.parent != null) {
          this.bmpFx.parent.visible(this.bmpFx);
        }
      }
      this.bmpFx = null;
    }
  }
}

class ui.comp.$ColorBox extends hl.Class {
  var ref: domkit.CompColorBox;

  dynamic function __constructor__(selected: other, parent: other, _: h2d.Object) {
    if (value == null) {
    }
    // __constructor__@8666
    __constructor__(this, parent);
    this.color = null;
    this.corner = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("color-box", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("color-box", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "color"});
    this.color = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "corner"});
    this.corner = tmp.obj;
    // loadCache@11798
    // toTile@7803
    var __attrib = get_loader().loadCache("ui/comps/corner.png", hxd.res.$Image).toTile();
    // set_src@18779
    set_src(tmp.obj, __attrib);
    // initStyle@3802
    tmp.initStyle("src", __attrib);
    // set_value@15597
    // set_visible@3102
  }
}

class ui.comp.$CustomColorBox extends hl.Class {
  var ref: domkit.CompCustomColorBox;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@15600
    __constructor__(this, null, false, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("custom-color-box", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("custom-color-box", null);
    }
    // loadCache@11798
    // toTile@7803
    // set_tile@10266
  }
}

class ui.comp.$ColorShade extends hl.Class {
  var ref: domkit.CompColorShade;

  dynamic function __constructor__(parent: hl.types.ArrayBytes_Int, _: h2d.Object) {
    if (this.onRightClick == null) {
      // closure : onRightClick@15593
      this.onRightClick = this.onRightClick;
    }
    if (this.onColorClick == null) {
      // closure : onColorClick@15594
      this.onColorClick = this.onColorClick;
    }
    if (this.onColorOver == null) {
      // closure : onColorOver@15595
      this.onColorOver = this.onColorOver;
    }
    if (this.onColorOut == null) {
      // closure : onColorOut@15596
      this.onColorOut = this.onColorOut;
    }
    // alloc_array@333
    // <none>@334
    this.boxes = <none>(alloc_array([missing expr], 0));
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("color-shade", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("color-shade", null);
    }
    if (colors != null) {
      while (colors.length > 0) {
        if (colors.length <= 0) {
          var c = 0;
        }
        c = colors.bytes[0 << 2];
        0++;
        // addColor@15588
      }
    }
  }
}

class ui.comp.$ColorGroup extends hl.Class {
  var ref: domkit.CompColorGroup;

  dynamic function __constructor__(onColorClick: hl.types.ArrayBytes_Int, parent: Function, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.shades = <none>(alloc_array([missing expr], 0));
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("color-group", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("color-group", null);
    }
    var count = 12;
    while (colors.length / count + 1 > 0) {
      var i = 0;
      i++;
      var shade = new ui.comp.ColorShade@12601([missing expr], this);
      shade.onColorClick = onColorClick;
      // push@64
    }
  }
}

class ui.comp.ColorGroup extends ui.comp.BaseElement {
  var shades: hl.types.ArrayObj;
  static var ref: domkit.CompColorGroup;

  static function __constructor__(colors: ui.comp.ColorGroup, onColorClick: hl.types.ArrayBytes_Int, parent: Function, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.shades = <none>(alloc_array([missing expr], 0));
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("color-group", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("color-group", null);
    }
    var count = 12;
    while (colors.length / count + 1 > 0) {
      var i = 0;
      i++;
      var shade = new ui.comp.ColorShade@12601([missing expr], this);
      shade.onColorClick = onColorClick;
      // push@64
    }
  }

  function sync(_: h2d.RenderContext) {
    // sync@8362
    this.sync(ctx);
    while (this.shades.length > 0) {
      if (this.shades.length <= 0) {
        var s = null;
      }
      s = this.shades.array[0];
      0++;
      // update@15587
      s.update(ctx.elapsedTime);
    }
  }
}

class ui.comp.ColorShade extends ui.comp.BaseElement {
  var boxes: hl.types.ArrayObj;
  var plusButton: ui.comp.CustomColorBox;
  static var ref: domkit.CompColorShade;

  dynamic function onColorOver(_: other) {}

  dynamic function onColorOut() {}

  dynamic function onColorClick(_: other) {}

  dynamic function onRightClick(_: ui.comp.ColorBox) {}

  static function __constructor__(colors: ui.comp.ColorShade, parent: hl.types.ArrayBytes_Int, _: h2d.Object) {
    if (this.onRightClick == null) {
      // closure : onRightClick@15593
      this.onRightClick = this.onRightClick;
    }
    if (this.onColorClick == null) {
      // closure : onColorClick@15594
      this.onColorClick = this.onColorClick;
    }
    if (this.onColorOver == null) {
      // closure : onColorOver@15595
      this.onColorOver = this.onColorOver;
    }
    if (this.onColorOut == null) {
      // closure : onColorOut@15596
      this.onColorOut = this.onColorOut;
    }
    // alloc_array@333
    // <none>@334
    this.boxes = <none>(alloc_array([missing expr], 0));
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("color-shade", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("color-shade", null);
    }
    if (colors != null) {
      while (colors.length > 0) {
        if (colors.length <= 0) {
          var c = 0;
        }
        c = colors.bytes[0 << 2];
        0++;
        // addColor@15588
      }
    }
  }

  function update(_: Float) {
    while (this.boxes.length > 0) {
      if (this.boxes.length <= 0) {
        var b = null;
      }
      b = this.boxes.array[0];
      0++;
      // update@15599
      b.update(dt);
    }
  }

  function addColor(_: Int): ui.comp.ColorBox {
    var b = new ui.comp.ColorBox@2922(c, null, this);
    // closure capture
    <construct0>().0 = b;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@20168
    b.onClick = (_: other) -> {
      reg0.1.onColorClick(reg0.0.value);
      reg0.0.lineHeight();
    };
    // closure capture
    <construct0>().0 = b;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@20169
    b.onRightClick = (_: other) -> {
      reg0.1.onRightClick(reg0.0);
    };
    // closure capture
    <construct0>().0 = b;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@20170
    b.onOver = (_: other) -> {
      reg0.1.onColorOver(reg0.0.value);
    };
    // closure : <none>@20171
    b.onOut = this.<none>;
    // push@64
    return b;
  }

  function getColors(): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    while (this.boxes.length > 0) {
      if (this.boxes.length <= 0) {
        var b = null;
      }
      b = this.boxes.array[0];
      0++;
      if (b.value != 0) {
        // push@302
      }
    }
    return allocI32(alloc_bytes(0), 0);
  }

  function removeColorBox(_: ui.comp.ColorBox) {
    if (b != null) {
      if (b.parent != null) {
        b.parent.visible(b);
      }
    }
    // remove@74
  }

  function addPlusButton(_: Function) {
    if (this.plusButton != null) {
      if (this.plusButton != null) {
        if (this.plusButton.parent != null) {
          this.plusButton.parent.visible(this.plusButton);
        }
      }
    }
    this.plusButton = new ui.comp.CustomColorBox@12602(this);
    this.plusButton.onClick = onClick;
  }

  function removePlusButton() {
    if (this.plusButton != null) {
      if (this.plusButton != null) {
        if (this.plusButton.parent != null) {
          this.plusButton.parent.visible(this.plusButton);
        }
      }
    }
    this.plusButton = null;
  }
}

class ui.comp.CustomColorBox extends ui.comp.ColorBox {
  static var ref: domkit.CompCustomColorBox;

  static function __constructor__(parent: ui.comp.CustomColorBox, _: h2d.Object) {
    // __constructor__@15600
    __constructor__(this, null, false, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("custom-color-box", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("custom-color-box", null);
    }
    // loadCache@11798
    // toTile@7803
    // set_tile@10266
  }

  function playSelectFx() {}
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ColorBox {
  return new ui.comp.ColorBox@2922(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  reg0.1.onColorClick(reg0.0.value);
  reg0.0.lineHeight();
}

static function <none>(_: other) {
  reg0.1.onRightClick(reg0.0);
}

static function <none>(_: other) {
  reg0.1.onColorOver(reg0.0.value);
}

static function <none>(_: ui.comp.ColorShade) {
  reg0.onColorOut();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ColorGroup {
  return new ui.comp.ColorGroup@12599(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ColorShade {
  return new ui.comp.ColorShade@12601(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.CustomColorBox {
  return new ui.comp.CustomColorBox@12602(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

