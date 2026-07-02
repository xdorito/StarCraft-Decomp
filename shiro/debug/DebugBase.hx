// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.debug.$DebugBaseComp extends hl.Class {
  var ref: domkit.CompDebugBaseComp;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8355
    __constructor__(this, parent);
    this.init();
  }
}

class shiro.debug.$DebugBaseInteractiveComp extends hl.Class {
  var ref: domkit.CompDebugBaseInteractiveComp;

  dynamic function __constructor__(parent: <none>, _: h2d.Object) {
    if (this.onClick == null) {
      // closure : onClick@12295
      this.onClick = this.onClick;
    }
    if (this.onRightClick == null) {
      // closure : onRightClick@12296
      this.onRightClick = this.onRightClick;
    }
    if (this.onOver == null) {
      // closure : onOver@12297
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@12298
      this.onOut = this.onOut;
    }
    this.propagateOver = false;
    this.enable = true;
    this.text = text;
    // __constructor__@12288
    __constructor__(this, parent);
    // set_enableInteractive@8338
    this.interactive.enableRightButton = true;
    // closure : <none>@21737
    this.interactive.onClick = this.<none>;
    // closure : <none>@21738
    this.interactive.onOver = this.<none>;
    // closure : <none>@21739
    this.interactive.onOut = this.<none>;
    // closure : <none>@21740
    this.interactive.onMove = this.<none>;
    // closure : <none>@21741
    this.interactive.onCheck = this.<none>;
  }
}

class shiro.debug.$DebugBaseInputComp extends hl.Class {
  var ref: domkit.CompDebugBaseInputComp;

  dynamic function __constructor__(defaultText: <none>, allowEdit: <none>, parent: other, _: h2d.Object) {
    if (allowEdit == null) {
    }
    if (this.onChange == null) {
      // closure : onChange@12305
      this.onChange = this.onChange;
    }
    this.labelText = labelText;
    this.defaultText = defaultText;
    this.allowEdit = true;
    // __constructor__@12288
    __constructor__(this, parent);
  }
}

class shiro.debug.$DebugBaseTooltipComp extends hl.Class {
  var ref: domkit.CompDebugBaseTooltipComp;

  dynamic function __constructor__(anchor: h2d.Object, parent: h2d.Object, _: h2d.Object) {
    if (this.onOver == null) {
      // closure : onOver@12533
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@12534
      this.onOut = this.onOut;
    }
    if (this.hide == null) {
      // closure : hide@12535
      this.hide = this.hide;
    }
    this.content = content;
    this.anchor = anchor;
    // __constructor__@12300
    __constructor__(this, null, parent);
    this.propagateOver = true;
  }
}

class shiro.debug.$DebugBaseCheckboxComp extends hl.Class {
  var ref: domkit.CompDebugBaseCheckboxComp;

  dynamic function __constructor__(_: h2d.Object) {
    if (this.onChange == null) {
      // closure : onChange@12583
      this.onChange = this.onChange;
    }
    // __constructor__@12300
    __constructor__(this, null, parent);
  }
}

class shiro.debug.$DebugBaseInputCheckboxComp extends hl.Class {
  var ref: domkit.CompDebugBaseInputCheckboxComp;

  dynamic function __constructor__(parent: <none>, _: h2d.Object) {
    this.labelText = labelText;
    // __constructor__@12288
    __constructor__(this, parent);
  }
}

class shiro.debug.$DebugBaseDropdownComp extends hl.Class {
  var ref: domkit.CompDebugBaseDropdownComp;

  dynamic function __constructor__(anchor: hl.types.ArrayObj, parent: h2d.Object, _: h2d.Object) {
    if (this.onSelect == null) {
      // closure : onSelect@12609
      this.onSelect = this.onSelect;
    }
    this.enable = true;
    this.items = items;
    this.anchor = anchor;
    // __constructor__@12288
    __constructor__(this, parent);
  }
}

class shiro.debug.$DebugBaseSelectComp extends hl.Class {
  var ref: domkit.CompDebugBaseSelectComp;

  dynamic function __constructor__(defaultText: <none>, getItems: <none>, dropdownParent: Function, parent: h2d.Object, _: h2d.Object) {
    this.labelText = labelText;
    this.defaultText = defaultText;
    this.getItems = getItems;
    this.dropdownParent = dropdownParent;
    // __constructor__@12288
    __constructor__(this, parent);
  }
}

class shiro.debug.DebugBaseComp extends h2d.Flow {
  var : other;
  static var ref: domkit.CompDebugBaseComp;

  static function __constructor__(parent: shiro.debug.DebugBaseComp, _: h2d.Object) {
    // __constructor__@8355
    __constructor__(this, parent);
    this.init();
  }

  function init() {
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-base-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-base-comp", null);
    }
  }

  function rebuild() {
    // removeChildren@8328
    this.removeChildren();
    this.init();
  }
}

class shiro.debug.DebugBaseInputComp extends shiro.debug.DebugBaseComp {
  var labelText: <none>;
  var defaultText: <none>;
  var allowEdit: Bool;
  var inputTxt: h2d.TextInput;
  static var ref: domkit.CompDebugBaseInputComp;

  dynamic function onChange() {}

  static function __constructor__(labelText: shiro.debug.DebugBaseInputComp, defaultText: <none>, allowEdit: <none>, parent: other, _: h2d.Object) {
    if (allowEdit == null) {
    }
    if (this.onChange == null) {
      // closure : onChange@12305
      this.onChange = this.onChange;
    }
    this.labelText = labelText;
    this.defaultText = defaultText;
    this.allowEdit = true;
    // __constructor__@12288
    __constructor__(this, parent);
  }

  function init() {
    // init@12286
    this.init();
    this.inputTxt = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-base-input-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-base-input-comp", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "label-container"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "label"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "input-container"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "inputTxt"});
    this.inputTxt = tmp.obj;
    var __attrib = this.allowEdit;
    // set_edit@21751
    set_edit(tmp.obj, __attrib);
    // initStyle@3802
    tmp.initStyle("edit", __attrib);
    if (!this.allowEdit) {
      // addClass@3794
      this.inputTxt.dom.addClass("disable");
    }
    // closure : <none>@21752
    // delay@2867
    // closure : <none>@21754
    this.inputTxt.onChange = this.<none>;
  }

  function get_text(): <none> {
    return this.inputTxt.text;
  }

  function set_text(_: <none>): <none> {
    // set_text@12331
    return this.inputTxt.set_text(t);
  }
}

class shiro.debug.DebugBaseSelectComp extends shiro.debug.DebugBaseComp {
  var labelText: <none>;
  var defaultText: <none>;
  var getItems: Function;
  var dropdownParent: h2d.Object;
  var dropdown: shiro.debug.DebugBaseDropdownComp;
  var inputTxt: shiro.debug.DebugBaseInteractiveComp;
  static var ref: domkit.CompDebugBaseSelectComp;

  static function __constructor__(labelText: shiro.debug.DebugBaseSelectComp, defaultText: <none>, getItems: <none>, dropdownParent: Function, parent: h2d.Object, _: h2d.Object) {
    this.labelText = labelText;
    this.defaultText = defaultText;
    this.getItems = getItems;
    this.dropdownParent = dropdownParent;
    // __constructor__@12288
    __constructor__(this, parent);
  }

  function onRemove() {
    if (this.dropdown != null) {
      if (this.dropdown != null) {
        if (this.dropdown.parent != null) {
          this.dropdown.parent.visible(this.dropdown);
        }
      }
      this.dropdown = null;
    }
    // onRemove@3108
    this.onRemove();
  }

  function toggleDropdown() {
    if (this.dropdown == null) {
      this.dropdown = new shiro.debug.DebugBaseDropdownComp@2357(this.getItems(), this.inputTxt, this.dropdownParent);
      // closure : <none>@21757
      this.dropdown.onSelect = this.<none>;
    } else {
      if (this.dropdown != null) {
        if (this.dropdown.parent != null) {
          this.dropdown.parent.visible(this.dropdown);
        }
      }
      this.dropdown = null;
    }
  }

  function get_text(): <none> {
    return this.inputTxt.text;
  }

  function set_text(_: <none>): <none> {
    // set_text@12299
    // rebuild@12287
    this.inputTxt.rebuild();
    return this.inputTxt.text;
  }

  function init() {
    // init@12286
    this.init();
    this.inputTxt = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-base-select-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-base-select-comp", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "label-container"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "label"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "input-container"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.defaultText;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "input";
    new dynobj@10325()["id"] = "inputTxt";
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.inputTxt = tmp.obj;
    // closure : toggleDropdown@12604
    tmp.obj.onClick = this.toggleDropdown;
  }
}

class shiro.debug.DebugBaseDropdownComp extends shiro.debug.DebugBaseComp {
  var enable: Bool;
  var items: hl.types.ArrayObj;
  var anchor: h2d.Object;
  static var ref: domkit.CompDebugBaseDropdownComp;

  dynamic function onSelect(_: <none>) {}

  static function __constructor__(items: shiro.debug.DebugBaseDropdownComp, anchor: hl.types.ArrayObj, parent: h2d.Object, _: h2d.Object) {
    if (this.onSelect == null) {
      // closure : onSelect@12609
      this.onSelect = this.onSelect;
    }
    this.enable = true;
    this.items = items;
    this.anchor = anchor;
    // __constructor__@12288
    __constructor__(this, parent);
  }

  function init() {
    // init@12286
    reg1.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-base-dropdown-comp", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-base-dropdown-comp", null);
    }
    while (this.items.length > 0) {
      if (this.items.length <= 0) {
        var item = null;
      }
      item = this.items.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = item;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "dropdown-item"});
      // closure capture
      <construct0>().0 = item;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@21746
      tmp.obj.onClick = (_: other) -> {
        reg0.1.onSelect(reg0.0);
      };
    }
    var bounds = this.anchor.parentContainer(this.parent, null);
    this.posChanged = true;
    this.x = bounds.xMin;
    this.posChanged = true;
    this.y = bounds.yMax;
  }
}

class shiro.debug.DebugBaseInteractiveComp extends shiro.debug.DebugBaseComp {
  var enable: Bool;
  var text: <none>;
  var propagateOver: Bool;
  var textTxt: h2d.Text;
  static var ref: domkit.CompDebugBaseInteractiveComp;

  dynamic function onOver() {}

  dynamic function onOut() {}

  dynamic function onRightClick() {}

  dynamic function onClick() {}

  static function __constructor__(text: shiro.debug.DebugBaseInteractiveComp, parent: <none>, _: h2d.Object) {
    if (this.onClick == null) {
      // closure : onClick@12295
      this.onClick = this.onClick;
    }
    if (this.onRightClick == null) {
      // closure : onRightClick@12296
      this.onRightClick = this.onRightClick;
    }
    if (this.onOver == null) {
      // closure : onOver@12297
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@12298
      this.onOut = this.onOut;
    }
    this.propagateOver = false;
    this.enable = true;
    this.text = text;
    // __constructor__@12288
    __constructor__(this, parent);
    // set_enableInteractive@8338
    this.interactive.enableRightButton = true;
    // closure : <none>@21737
    this.interactive.onClick = this.<none>;
    // closure : <none>@21738
    this.interactive.onOver = this.<none>;
    // closure : <none>@21739
    this.interactive.onOut = this.<none>;
    // closure : <none>@21740
    this.interactive.onMove = this.<none>;
    // closure : <none>@21741
    this.interactive.onCheck = this.<none>;
  }

  function init() {
    // init@12286
    this.init();
    this.textTxt = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-base-interactive-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-base-interactive-comp", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "textTxt"});
    this.textTxt = tmp.obj;
    if (this.text == null) {
      // set_visible@3102
    }
  }

  function set_text(_: <none>): <none> {
    this.text = s;
    return this.text;
  }
}

class shiro.debug.DebugBaseInputCheckboxComp extends shiro.debug.DebugBaseComp {
  var labelText: <none>;
  var inputTxt: shiro.debug.DebugBaseCheckboxComp;
  static var ref: domkit.CompDebugBaseInputCheckboxComp;

  static function __constructor__(labelText: shiro.debug.DebugBaseInputCheckboxComp, parent: <none>, _: h2d.Object) {
    this.labelText = labelText;
    // __constructor__@12288
    __constructor__(this, parent);
  }

  function get_checked(): Bool {
    // get_checked@12584
    return this.inputTxt.get_checked();
  }

  function set_checked(_: Bool): Bool {
    // set_checked@12585
    return this.inputTxt.set_checked(b);
  }

  function init() {
    // init@12286
    this.init();
    this.inputTxt = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-base-input-checkbox-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-base-input-checkbox-comp", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "label-container"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "label"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "input-container"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "input";
    new dynobj@10325()["id"] = "inputTxt";
    // createNew@3842
    tmp = createNew("debug-base-checkbox-comp", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.inputTxt = tmp.obj;
  }
}

class shiro.debug.DebugBaseCheckboxComp extends shiro.debug.DebugBaseInteractiveComp {
  var select: h2d.Bitmap;
  static var ref: domkit.CompDebugBaseCheckboxComp;

  dynamic function onChange(_: Bool) {}

  static function __constructor__(parent: shiro.debug.DebugBaseCheckboxComp, _: h2d.Object) {
    if (this.onChange == null) {
      // closure : onChange@12583
      this.onChange = this.onChange;
    }
    // __constructor__@12300
    __constructor__(this, null, parent);
  }

  function init() {
    // init@12294
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-base-checkbox-comp", this, {class: "checkbox"});
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-base-checkbox-comp", null);
      // initAttributes@3803
      tmp.initAttributes({class: "checkbox"});
    }
    // closure : toggleChecked@12582
    this.onClick = this.toggleChecked;
    var width = 12;
    var borderWidth = 1;
    var gapWidth = borderWidth + 2;
    // fromColor@8485
    var t = fromColor(16777215, width, width, null);
    // fromColor@8485
    t = fromColor(4210752, width - borderWidth * 2, width - borderWidth * 2, null);
    var bg = new h2d.Bitmap@1107(t, this);
    bg.posChanged = true;
    bg.x = borderWidth;
    bg.posChanged = true;
    bg.y = borderWidth;
    // getProperties@8284
    // set_isAbsolute@11079
    // fromColor@8485
    t = fromColor(16777215, width - gapWidth * 2, width - gapWidth * 2, null);
    this.select = new h2d.Bitmap@1107(t, this);
    this.select.posChanged = true;
    this.select.x = gapWidth;
    this.select.posChanged = true;
    this.select.y = gapWidth;
    // getProperties@8284
    // set_isAbsolute@11079
    // set_visible@3102
  }

  function toggleChecked() {
    // get_checked@12584
    // set_checked@12585
    // get_checked@12584
    this.onChange(this.get_checked());
  }

  function get_checked(): Bool {
    return this.select.visible;
  }

  function set_checked(_: Bool): Bool {
    // set_visible@3102
    return this.select.set_visible(b);
  }
}

class shiro.debug.DebugBaseTooltipComp extends shiro.debug.DebugBaseInteractiveComp {
  var content: h2d.Object;
  var anchor: h2d.Object;
  var anchorHover: Bool;
  var maybeHideTooltip: Bool;
  static var ref: domkit.CompDebugBaseTooltipComp;

  dynamic function hide() {}

  dynamic function onOut() {
    if (!this.anchorHover) {
      // set_maybeHideTooltip@12537
    }
  }

  dynamic function onOver() {
    // set_maybeHideTooltip@12537
  }

  static function __constructor__(content: shiro.debug.DebugBaseTooltipComp, anchor: h2d.Object, parent: h2d.Object, _: h2d.Object) {
    if (this.onOver == null) {
      // closure : onOver@12533
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@12534
      this.onOut = this.onOut;
    }
    if (this.hide == null) {
      // closure : hide@12535
      this.hide = this.hide;
    }
    this.content = content;
    this.anchor = anchor;
    // __constructor__@12300
    __constructor__(this, null, parent);
    this.propagateOver = true;
  }

  function init() {
    // init@12294
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-base-tooltip-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-base-tooltip-comp", null);
    }
    if (this.content != null) {
      // check@14
      var contentDyn = if (shiro.debug.$DebugBaseComp.check(this.content)) {
        this.content;
      } else {
        null;
      };
      if (contentDyn != null) {
        contentDyn.maxWidth();
      }
      // addChild@3103
      this.addChild(this.content);
    }
    var pos = this.anchor.parentContainer(this.parent, null);
    // getSize@3090
    var bounds = this.anchor.getSize(null);
    this.posChanged = true;
    this.x = pos.xMin + bounds.xMax - 5;
    this.posChanged = true;
    this.y = pos.yMin + bounds.yMin;
  }

  function set_anchorHover(_: Bool): Bool {
    if (!b) {
    }
    if (!this.dom.hover) {
    }
    // set_maybeHideTooltip@12537
    this.anchorHover = b;
    return b;
  }

  function set_maybeHideTooltip(_: Bool): Bool {
    if (b) {
      if (this.maybeHideTooltip != b) {
        // closure : <none>@21760
        // delay@2867
      }
    }
    this.maybeHideTooltip = b;
    return b;
  }
}

class shiro.debug.$DebugText extends hl.Class {
  var ref: domkit.CompDebugText;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8403
    __constructor__(this, get(), parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-text", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-text", null);
    }
  }
}

class shiro.debug.$DebugBase extends hl.Class {
  var CSS: hxd.res.Resource;
  var DEFAULT_FLOAT_PRECISION: Int;
  var DEFAULT_PERCENT_PRECISION: Int;

  dynamic function format(precision: other): <none> {
    if (precision == null) {
      precision = shiro.debug.$DebugBase.DEFAULT_FLOAT_PRECISION;
    }
    // typeof@15985
    switch (typeof(v).constructorIndex) {
      default:
        // string@388
        // __add__@21
        return "" + string(v);
        // formatFloat@41282
        return formatFloat(v, precision);
        if (h2d.col.$PointImpl != typeof(v).0) {
        }
        if (h3d.$Vector4Impl != typeof(v).0) {
        }
        if (h3d.$VectorImpl != typeof(v).0) {
          // string@388
          // __add__@21
          return "" + string(v);
          // formatFloat@41282
          // __add__@21
          // __add__@21
          // formatFloat@41282
          // __add__@21
          return "x: " + formatFloat(v["x"], precision) + "
y: " + formatFloat(v["y"], precision);
          // formatFloat@41282
          // __add__@21
          // __add__@21
          // formatFloat@41282
          // __add__@21
          // __add__@21
          // formatFloat@41282
          // __add__@21
          // __add__@21
          // formatFloat@41282
          // __add__@21
          return "x: " + formatFloat(v["x"], precision) + "
y: " + formatFloat(v["y"], precision) + "

z: " + formatFloat(v["z"], precision) + "
w: " + formatFloat(v["w"], precision);
        }
        // formatFloat@41282
        // __add__@21
        // __add__@21
        // formatFloat@41282
        // __add__@21
        // __add__@21
        // formatFloat@41282
        // __add__@21
        return "x: " + formatFloat(v["x"], precision) + "
y: " + formatFloat(v["y"], precision) + "
z: " + formatFloat(v["z"], precision);
    }
  }

  dynamic function roundFloat(ndigits: Int): Float {
    var neg = -1;
    v = -v;
    neg = 1;
    // math_isnan@622
    if (!math_isnan(v)) {
      // math_isfinite@623
    }
    if (!math_isfinite(v)) {
      return v;
    }
    // math_pow@620
    var exp = math_pow(10, ndigits);
    // math_ffloor@625
    var rounded = math_ffloor(v * exp + 0.49999) * neg / exp;
    // math_abs@16696
    rounded = 0;
    return rounded;
  }

  dynamic function formatCount(): <none> {
    if (100 > i) {
      // itos@24
      // __alloc__@16
      // __add__@21
      return "" + i;
    }
    // ftos@618
    // __alloc__@16
    // __add__@21
    return __alloc__(ftos(reg1 / 100 / 10, reg1 / 100), reg1 / 100) + "K";
  }

  dynamic function toFloat(): Float {
    // typeof@15985
    switch (typeof(v).constructorIndex) {
      default:
        return 0;
        return v;
    }
  }

  dynamic function formatPercent(): <none> {
    // roundFloat@41283
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "" + __alloc__(ftos(roundFloat(v * 100, shiro.debug.$DebugBase.DEFAULT_FLOAT_PRECISION), shiro.debug.$DebugBase.DEFAULT_FLOAT_PRECISION), shiro.debug.$DebugBase.DEFAULT_FLOAT_PRECISION) + "%";
  }

  dynamic function formatFloat(precision: Int): <none> {
    // roundFloat@41283
    // ftos@618
    // __alloc__@16
    // __add__@21
    return "" + __alloc__(ftos(roundFloat(v, reg4), precision), precision);
  }
}

class shiro.debug.$ArrayExtensions extends hl.Class {

  dynamic function findIndexOf(f: Function): Int {
    var index = -1;
    // get_length@552
    while (arr.get_length() > 0) {
      var i = 0;
      i++;
      var v = arr.array(i);
      if (f(v)) {
        index = i;
        break;
      }
    }
    return index;
  }

  dynamic function toggleExist(elt: Dynamic, b: Bool): Bool {
    // contains@569
    var exists = arr.contains(elt);
    var modified = false;
    if (b) {
    }
    if (!exists) {
      // push@559
      modified = true;
    } else {
      if (!b) {
        if (exists) {
          // remove@570
          modified = true;
        }
      }
    }
    return modified;
  }
}

class shiro.debug.DebugBase {
  static var CSS: hxd.res.Resource;
  static var DEFAULT_FLOAT_PRECISION: Int;
  static var DEFAULT_PERCENT_PRECISION: Int;

  static function format(v: Dynamic, precision: other): <none> {
    if (precision == null) {
      precision = shiro.debug.$DebugBase.DEFAULT_FLOAT_PRECISION;
    }
    // typeof@15985
    switch (typeof(v).constructorIndex) {
      default:
        // string@388
        // __add__@21
        return "" + string(v);
        // formatFloat@41282
        return formatFloat(v, precision);
        if (h2d.col.$PointImpl != typeof(v).0) {
        }
        if (h3d.$Vector4Impl != typeof(v).0) {
        }
        if (h3d.$VectorImpl != typeof(v).0) {
          // string@388
          // __add__@21
          return "" + string(v);
          // formatFloat@41282
          // __add__@21
          // __add__@21
          // formatFloat@41282
          // __add__@21
          return "x: " + formatFloat(v["x"], precision) + "
y: " + formatFloat(v["y"], precision);
          // formatFloat@41282
          // __add__@21
          // __add__@21
          // formatFloat@41282
          // __add__@21
          // __add__@21
          // formatFloat@41282
          // __add__@21
          // __add__@21
          // formatFloat@41282
          // __add__@21
          return "x: " + formatFloat(v["x"], precision) + "
y: " + formatFloat(v["y"], precision) + "

z: " + formatFloat(v["z"], precision) + "
w: " + formatFloat(v["w"], precision);
        }
        // formatFloat@41282
        // __add__@21
        // __add__@21
        // formatFloat@41282
        // __add__@21
        // __add__@21
        // formatFloat@41282
        // __add__@21
        return "x: " + formatFloat(v["x"], precision) + "
y: " + formatFloat(v["y"], precision) + "
z: " + formatFloat(v["z"], precision);
    }
  }

  static function roundFloat(v: Float, ndigits: Int): Float {
    var neg = -1;
    v = -v;
    neg = 1;
    // math_isnan@622
    if (!math_isnan(v)) {
      // math_isfinite@623
    }
    if (!math_isfinite(v)) {
      return v;
    }
    // math_pow@620
    var exp = math_pow(10, ndigits);
    // math_ffloor@625
    var rounded = math_ffloor(v * exp + 0.49999) * neg / exp;
    // math_abs@16696
    rounded = 0;
    return rounded;
  }

  static function formatCount(i: Int): <none> {
    if (100 > i) {
      // itos@24
      // __alloc__@16
      // __add__@21
      return "" + i;
    }
    // ftos@618
    // __alloc__@16
    // __add__@21
    return __alloc__(ftos(reg1 / 100 / 10, reg1 / 100), reg1 / 100) + "K";
  }

  static function toFloat(v: Dynamic): Float {
    // typeof@15985
    switch (typeof(v).constructorIndex) {
      default:
        return 0;
        return v;
    }
  }

  static function formatPercent(v: Float): <none> {
    // roundFloat@41283
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "" + __alloc__(ftos(roundFloat(v * 100, shiro.debug.$DebugBase.DEFAULT_FLOAT_PRECISION), shiro.debug.$DebugBase.DEFAULT_FLOAT_PRECISION), shiro.debug.$DebugBase.DEFAULT_FLOAT_PRECISION) + "%";
  }

  static function formatFloat(v: Float, precision: Int): <none> {
    // roundFloat@41283
    // ftos@618
    // __alloc__@16
    // __add__@21
    return "" + __alloc__(ftos(roundFloat(v, reg4), precision), precision);
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.DebugBaseComp {
  return new shiro.debug.DebugBaseComp@2352(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(e: shiro.debug.DebugBaseInteractiveComp, _: hxd.Event) {
  if (reg1.button == 0) {
  }
  if (e.enable) {
    e.onClick();
    if (reg1.propagate) {
    }
    if (e.propagateOver) {
    }
    reg1.propagate = false;
  } else {
    if (reg1.button == 1) {
      if (e.enable) {
        e.onRightClick();
        if (reg1.propagate) {
        }
        if (e.propagateOver) {
        }
        reg1.propagate = false;
      }
    }
  }
}

static function <none>(_: shiro.debug.DebugBaseInteractiveComp, _: hxd.Event) {
  // set_hover@3798
  _.onOver();
}

static function <none>(_: shiro.debug.DebugBaseInteractiveComp, _: hxd.Event) {
  // set_hover@3798
  _.onOut();
}

static function <none>(e: shiro.debug.DebugBaseInteractiveComp, _: hxd.Event) {
  if (e.propagateOver) {
    reg1.propagate = true;
  }
}

static function <none>(e: shiro.debug.DebugBaseInteractiveComp, _: hxd.Event) {
  if (e.propagateOver) {
    reg1.propagate = true;
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.DebugBaseInteractiveComp {
  return new shiro.debug.DebugBaseInteractiveComp@2358(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.DebugBaseCheckboxComp {
  return new shiro.debug.DebugBaseCheckboxComp@2360(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  reg0.1.onSelect(reg0.0);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.DebugBaseDropdownComp {
  return new shiro.debug.DebugBaseDropdownComp@2357(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.DebugBaseInputCheckboxComp {
  return new shiro.debug.DebugBaseInputCheckboxComp@2359(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: shiro.debug.DebugBaseInputComp) {
  if (reg0.inputTxt != null) {
    // set_text@12331
  }
}

static function <none>(_: shiro.debug.DebugBaseInputComp) {
  if (reg0.inputTxt == null) {
    return;
  }
  if (reg0.defaultText != null) {
    // set_text@12331
    return;
  }
  // set_text@12331
  // closure : <none>@21753
  // delay@2867
}

static function <none>(_: shiro.debug.DebugBaseInputComp) {
  reg0.onChange();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.DebugBaseInputComp {
  return new shiro.debug.DebugBaseInputComp@2355(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(item: shiro.debug.DebugBaseSelectComp, _: <none>) {
  // set_text@12299
  // toggleDropdown@12604
  item.toggleDropdown();
  // rebuild@12287
  item.inputTxt.rebuild();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.DebugBaseSelectComp {
  return new shiro.debug.DebugBaseSelectComp@2356(args.array(0), args.array(1), args.array(2), args.array(3), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: shiro.debug.DebugBaseTooltipComp) {
  if (reg0.maybeHideTooltip) {
    reg0.hide();
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.DebugBaseTooltipComp {
  return new shiro.debug.DebugBaseTooltipComp@2367(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.DebugText {
  return new shiro.debug.DebugText@11713(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

