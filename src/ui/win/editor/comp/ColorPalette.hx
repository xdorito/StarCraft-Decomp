// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.comp.ColorPalette extends ui.comp.Element {
  var ui: ui.win.editor.ShipEditor;
  var shades: hl.types.ArrayObj;
  var colorShades: h2d.Flow;
  var customPalette: h2d.Flow;
  static var ref: domkit.CompColorPalette;

  dynamic function onColorOut() {}

  dynamic function onColorChanged(_: other) {}

  dynamic function onColorOver(_: other) {}

  static function __constructor__(parent: ui.win.editor.comp.ColorPalette, _: h2d.Object) {
    if (this.onColorChanged == null) {
      // closure : onColorChanged@15584
      this.onColorChanged = this.onColorChanged;
    }
    if (this.onColorOver == null) {
      // closure : onColorOver@15585
      this.onColorOver = this.onColorOver;
    }
    if (this.onColorOut == null) {
      // closure : onColorOut@15586
      this.onColorOut = this.onColorOut;
    }
    // alloc_array@333
    // <none>@334
    this.shades = <none>(alloc_array([missing expr], 0));
    // get_game@8357
    if (null == null) {
    } else {
      // closure : <none>@20174
    }
    // getWindow@13701
    this.ui = this.get_game().ui.getWindow(ui.win.editor.$ShipEditor, null.<none>);
    // __constructor__@8666
    __constructor__(this, parent);
    this.colorShades = null;
    this.customPalette = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("color-palette", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("color-palette", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sep"});
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "color-group";
    new dynobj@10325()["id"] = "color-shades";
    // createNew@3842
    var tmp3 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.colorShades = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sep"});
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "color-group";
    new dynobj@10325()["id"] = "custom-palette";
    // createNew@3842
    var tmp6 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.customPalette = tmp6.obj;
    // init@15577
    this.init(null);
  }

  function get_editor(): ui.input.editor.EditorController {
    return this.ui.editor;
  }

  function init(_: other) {
    // clear@15582
    reg2.clear();
    // alloc_array@333
    // loadCache@11798
    // getPixels@7797
    alloc_array([missing expr], 2)[0] = get_loader().loadCache("ui/comps/ship_color_shades.png", hxd.res.$Image).getPixels(null, null);
    // loadCache@11798
    // getPixels@7797
    alloc_array([missing expr], 2)[1] = get_loader().loadCache("ui/comps/ship_color_shades_secondary.png", hxd.res.$Image).getPixels(null, null);
    // <none>@334
    var pix = if (<none>(alloc_array([missing expr], 2)).length <= colorIndex) {
      null;
    } else {
      <none>(alloc_array([missing expr], 2)).array[colorIndex];
    };
    while (pix.height > 0) {
      var y = 0;
      y++;
      // alloc_bytes@14396
      // allocI32@53
      var colors = allocI32(alloc_bytes(0), 0);
      while (pix.width > 0) {
        var x = 0;
        x++;
        // getPixel@2912
        var c = pix.getPixel(x, y);
        if (c >> 24 && 255 == 0) {
          continue;
        }
        // push@302
      }
      if (colors.length > 0) {
        var shade = new ui.comp.ColorShade@12601(colors, this.colorShades);
        // closure : changeColor@15580
        if (reg2.changeColor == null) {
        }
        // closure : <none>@20175
        shade.onColorClick = reg2.changeColor.<none>;
        shade.onColorOver = this.onColorOver;
        shade.onColorOut = this.onColorOut;
        // push@64
      }
    }
    alloc_bytes(0)[0 << 2] = 0;
    0++;
    shade = new ui.comp.ColorShade@12601(colors, this.colorShades);
    // closure : changeColor@15580
    if (reg2.changeColor == null) {
    } else {
      // closure : <none>@20175
    }
    shade.onColorClick = reg2.changeColor.<none>;
    shade.onColorOver = this.onColorOver;
    shade.onColorOut = this.onColorOut;
    // push@64
    // alloc_bytes@14396
    // allocI32@53
    var customColors = allocI32(alloc_bytes(0), 0);
    if (this.ui.displayKind.constructorIndex == 2) {
      // get_editor@15576
      // get_decals@14821
      // iterator@2584
      var d = reg2.get_editor().get_decals().iterator();
      while (d.hasNext()) {
        d = d.next();
        if (d.color != 0) {
          if (d.color != d.defaultColor) {
            // indexOf@314
            if (0 > customColors.indexOf(d.color, null)) {
              // push@302
            }
          }
        }
      }
    } else {
      // get_editor@15576
      // getPieces@14867
      // iterator@2584
      var p = reg2.get_editor().getPieces(null).iterator();
      while (p.hasNext()) {
        p = p.next();
        if (colorIndex != null) {
          if (colorIndex == 1) {
          }
        }
        // getCustomColor@14930
        c = p.getCustomColor(false);
        if (c != 0) {
          // indexOf@314
          if (0 > customColors.indexOf(c, null)) {
            // push@302
          }
        }
      }
    }
    // alloc_bytes@14396
    // allocI32@53
    customColors = allocI32(alloc_bytes(0), 0);
    while (customColors.length > 0) {
      if (customColors.length <= 0) {
      }
      0++;
      // closure : <none>@20177
      if (this.<none>(customColors.bytes[0 << 2])) {
        // push@302
      }
    }
    var custom = new ui.comp.ColorShade@12601(customColors, this.customPalette);
    // closure : changeColor@15580
    if (reg2.changeColor == null) {
    } else {
      // closure : <none>@20175
    }
    custom.onColorClick = reg2.changeColor.<none>;
    custom.onColorOver = this.onColorOver;
    custom.onColorOut = this.onColorOut;
    // closure : updateCustomColor@15579
    custom.onRightClick = reg2.updateCustomColor;
    // closure capture
    <construct0>().0 = custom;
    // closure capture
    <construct0>().1 = reg2;
    // closure : <none>@20178
    // addPlusButton@15591
    custom.addPlusButton((_: other) -> {
      // addNewCustomColor@15578
      reg0.1.addNewCustomColor(reg0.0);
    });
    // push@64
  }

  function addNewCustomColor(_: ui.comp.ColorShade) {
    // removePlusButton@15592
    shade.removePlusButton();
    // addColor@15588
    var b = shade.addColor(13684944);
    // localToGlobal@3099
    // localToGlobal@3099
    // newPicker@15375
    var picker = newPicker(this.ui, b.value, this.localToGlobal(null).x - 10, this.localToGlobal(null).y, true);
    // closure capture
    <construct0>().0 = b;
    // closure capture
    <construct0>().1 = picker;
    // closure : <none>@20179
    picker.onChange = (_: other) -> {
      // getValue@15738
      var v = reg0.1.getValue();
      if (v == 0) {
      }
      // set_value@15597
      reg0.0.onOver();
    };
    // closure capture
    <construct0>().0 = shade;
    // closure capture
    <construct0>().1 = b;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@20180
    picker.onCancel = (_: other) -> {
      reg0.1.onOut();
      // removeColorBox@15590
      reg0.0.removeColorBox(reg0.1);
      // closure capture
      <construct0>().0 = reg0.0;
      // closure capture
      <construct0>().1 = reg0.2;
      // closure : <none>@20181
      // addPlusButton@15591
      reg0.0.addPlusButton((_: other) -> {
        // addNewCustomColor@15578
        reg0.1.addNewCustomColor(reg0.0);
      });
    };
    // closure capture
    <construct0>().0 = shade;
    // closure capture
    <construct0>().1 = b;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@20182
    picker.onValidate = (_: other) -> {
      reg0.1.onClick();
      // initCustomSelection@15581
      reg0.2.initCustomSelection();
      // closure capture
      <construct0>().0 = reg0.0;
      // closure capture
      <construct0>().1 = reg0.2;
      // closure : <none>@20183
      // addPlusButton@15591
      reg0.0.addPlusButton((_: other) -> {
        // addNewCustomColor@15578
        reg0.1.addNewCustomColor(reg0.0);
      });
    };
  }

  function updateCustomColor(_: ui.comp.ColorBox) {
    var prevColor = b.value;
    // localToGlobal@3099
    // localToGlobal@3099
    // newPicker@15375
    var picker = newPicker(this.ui, b.value, this.localToGlobal(null).x - 10, this.localToGlobal(null).y, true);
    // closure capture
    <construct0>().0 = b;
    // closure capture
    <construct0>().1 = picker;
    // closure : <none>@20184
    picker.onChange = (_: other) -> {
      // getValue@15738
      // set_value@15597
      reg0.0.onOver();
    };
    // closure capture
    <construct0>().0 = b;
    // closure capture
    <construct0>().1 = prevColor;
    // closure : <none>@20185
    picker.onCancel = (_: other) -> {
      // set_value@15597
      reg0.0.onOut();
    };
    // closure capture
    <construct0>().0 = b;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@20186
    picker.onValidate = (_: other) -> {
      reg0.0.onClick();
      // initCustomSelection@15581
      reg0.1.initCustomSelection();
    };
  }

  function changeColor(_: Int) {
    this.onColorChanged(c);
    // initCustomSelection@15581
    this.initCustomSelection();
  }

  function initCustomSelection() {
    if (this.ui.customSelection != null) {
      // initUI@15551
      this.ui.customSelection.initUI();
    }
  }

  function clear() {
    while (this.shades.length > 0) {
      if (this.shades.length <= 0) {
        var s = null;
      }
      s = this.shades.array[0];
      0++;
      if (s != null) {
        if (s.parent != null) {
          s.parent.visible(s);
        }
      }
    }
    // alloc_array@333
    // <none>@334
    this.shades = <none>(alloc_array([missing expr], 0));
  }

  function update(_: Float) {
    while (this.shades.length > 0) {
      if (this.shades.length <= 0) {
        var s = null;
      }
      s = this.shades.array[0];
      0++;
      // update@15587
      s.update(dt);
    }
  }
}

class ui.win.editor.comp.$ColorPalette extends hl.Class {
  var ref: domkit.CompColorPalette;

  dynamic function __constructor__(_: h2d.Object) {
    if (this.onColorChanged == null) {
      // closure : onColorChanged@15584
      this.onColorChanged = this.onColorChanged;
    }
    if (this.onColorOver == null) {
      // closure : onColorOver@15585
      this.onColorOver = this.onColorOver;
    }
    if (this.onColorOut == null) {
      // closure : onColorOut@15586
      this.onColorOut = this.onColorOut;
    }
    // alloc_array@333
    // <none>@334
    this.shades = <none>(alloc_array([missing expr], 0));
    // get_game@8357
    if (null == null) {
    } else {
      // closure : <none>@20174
    }
    // getWindow@13701
    this.ui = this.get_game().ui.getWindow(ui.win.editor.$ShipEditor, null.<none>);
    // __constructor__@8666
    __constructor__(this, parent);
    this.colorShades = null;
    this.customPalette = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("color-palette", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("color-palette", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sep"});
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "color-group";
    new dynobj@10325()["id"] = "color-shades";
    // createNew@3842
    var tmp3 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.colorShades = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sep"});
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "color-group";
    new dynobj@10325()["id"] = "custom-palette";
    // createNew@3842
    var tmp6 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.customPalette = tmp6.obj;
    // init@15577
    this.init(null);
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: Function, _: other) {
  reg0(reg1);
}

static function <none>(ca: ui.win.editor.comp.ColorPalette, _: Int): Bool {
  while (ca.shades.length > 0) {
    if (ca.shades.length <= 0) {
      var s = null;
    }
    s = ca.shades.array[0];
    0++;
    // getColors@15589
    while (s.getColors().length > 0) {
      if (s.getColors().length <= 0) {
        var cb = 0;
      }
      cb = s.getColors().bytes[0 << 2];
      0++;
      if (cb == reg1) {
        return false;
      }
    }
  }
  return true;
}

static function <none>(_: other) {
  // addNewCustomColor@15578
  reg0.1.addNewCustomColor(reg0.0);
}

static function <none>(_: other) {
  // getValue@15738
  var v = reg0.1.getValue();
  if (v == 0) {
  }
  // set_value@15597
  reg0.0.onOver();
}

static function <none>(_: other) {
  // addNewCustomColor@15578
  reg0.1.addNewCustomColor(reg0.0);
}

static function <none>(_: other) {
  reg0.1.onOut();
  // removeColorBox@15590
  reg0.0.removeColorBox(reg0.1);
  // closure capture
  <construct0>().0 = reg0.0;
  // closure capture
  <construct0>().1 = reg0.2;
  // closure : <none>@20181
  // addPlusButton@15591
  reg0.0.addPlusButton((_: other) -> {
    // addNewCustomColor@15578
    reg0.1.addNewCustomColor(reg0.0);
  });
}

static function <none>(_: other) {
  // addNewCustomColor@15578
  reg0.1.addNewCustomColor(reg0.0);
}

static function <none>(_: other) {
  reg0.1.onClick();
  // initCustomSelection@15581
  reg0.2.initCustomSelection();
  // closure capture
  <construct0>().0 = reg0.0;
  // closure capture
  <construct0>().1 = reg0.2;
  // closure : <none>@20183
  // addPlusButton@15591
  reg0.0.addPlusButton((_: other) -> {
    // addNewCustomColor@15578
    reg0.1.addNewCustomColor(reg0.0);
  });
}

static function <none>(_: other) {
  // getValue@15738
  // set_value@15597
  reg0.0.onOver();
}

static function <none>(_: other) {
  // set_value@15597
  reg0.0.onOut();
}

static function <none>(_: other) {
  reg0.0.onClick();
  // initCustomSelection@15581
  reg0.1.initCustomSelection();
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.comp.ColorPalette {
  return new ui.win.editor.comp.ColorPalette@2923(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

