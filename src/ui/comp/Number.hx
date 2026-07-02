// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$Number extends hl.Class {
  var ref: domkit.CompNumber;

  dynamic function __constructor__(_: h2d.Object) {
    if (this.onChange == null) {
      // closure : onChange@19673
      this.onChange = this.onChange;
    }
    this.pushTime = 0;
    this.digits = 0;
    this.enableMinus = true;
    this.enablePlus = true;
    this.allowed = true;
    this.minValue = 0;
    // __constructor__@8666
    __constructor__(this, parent);
    this.minus = null;
    this.inputGroup = null;
    this.fixedText = null;
    this.input = null;
    this.plus = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("number", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("number", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "NumberMinus";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "minus";
    new dynobj@10325()["id"] = "minus";
    // createNew@3842
    var tmp1 = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.minus = tmp1.obj;
    // closure : <none>@25171
    tmp1.obj.onRightClick = this.<none>;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "inputGroup";
    new dynobj@10325()["id"] = "inputGroup";
    // createNew@3842
    var tmp2 = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.inputGroup = tmp2.obj;
    // closure : <none>@25172
    tmp2.obj.onClick = this.<none>;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "fixedText"});
    this.fixedText = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("input", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "input"});
    this.input = tmp4.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "NumberPlus";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "plus";
    new dynobj@10325()["id"] = "plus";
    // createNew@3842
    var tmp5 = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.plus = tmp5.obj;
    // closure : <none>@25173
    tmp5.obj.onRightClick = this.<none>;
    // closure : <none>@25174
    this.minus.interactive.onPush = this.<none>;
    // closure : <none>@25175
    this.minus.interactive.onRelease = this.<none>;
    // closure : <none>@25176
    this.plus.interactive.onPush = this.<none>;
    // closure : <none>@25177
    this.plus.interactive.onRelease = this.<none>;
    // closure : <none>@25178
    this.input.onFocusLost = this.<none>;
    // set_value@19660
    // closure : <none>@25179
    this.input.onOver = this.<none>;
    // closure : <none>@25180
    this.input.onOut = this.<none>;
    // closure : <none>@25181
    this.input.onTextInput = this.<none>;
    // closure : <none>@25182
    this.minus.onOver = this.<none>;
    this.plus.onOver = this.<none>;
    // closure : <none>@25183
    this.minus.onOut = this.<none>;
    this.plus.onOut = this.<none>;
    // closure : <none>@25184
    // registerBind@8360
    this.registerBind(this.<none>);
    // set_focus@19658
  }
}

class ui.comp.Number extends ui.comp.Element {
  var value: Int;
  var maxValue: other;
  var minValue: other;
  var allowed: Bool;
  var enablePlus: Bool;
  var enableMinus: Bool;
  var digits: Int;
  var padZeros: Int;
  var invert: Bool;
  var focus: Bool;
  var pushDelta: ui.comp.Button;
  var pushTime: Float;
  var minus: ui.comp.Button;
  var inputGroup: ui.comp.Element;
  var fixedText: ui.comp.FmtText;
  var input: h2d.TextInput;
  var plus: ui.comp.Button;
  static var ref: domkit.CompNumber;

  dynamic function onChange() {}

  static function __constructor__(parent: ui.comp.Number, _: h2d.Object) {
    if (this.onChange == null) {
      // closure : onChange@19673
      this.onChange = this.onChange;
    }
    this.pushTime = 0;
    this.digits = 0;
    this.enableMinus = true;
    this.enablePlus = true;
    this.allowed = true;
    this.minValue = 0;
    // __constructor__@8666
    __constructor__(this, parent);
    this.minus = null;
    this.inputGroup = null;
    this.fixedText = null;
    this.input = null;
    this.plus = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("number", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("number", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "NumberMinus";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "minus";
    new dynobj@10325()["id"] = "minus";
    // createNew@3842
    var tmp1 = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.minus = tmp1.obj;
    // closure : <none>@25171
    tmp1.obj.onRightClick = this.<none>;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "inputGroup";
    new dynobj@10325()["id"] = "inputGroup";
    // createNew@3842
    var tmp2 = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.inputGroup = tmp2.obj;
    // closure : <none>@25172
    tmp2.obj.onClick = this.<none>;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "fixedText"});
    this.fixedText = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("input", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "input"});
    this.input = tmp4.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "NumberPlus";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "plus";
    new dynobj@10325()["id"] = "plus";
    // createNew@3842
    var tmp5 = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.plus = tmp5.obj;
    // closure : <none>@25173
    tmp5.obj.onRightClick = this.<none>;
    // closure : <none>@25174
    this.minus.interactive.onPush = this.<none>;
    // closure : <none>@25175
    this.minus.interactive.onRelease = this.<none>;
    // closure : <none>@25176
    this.plus.interactive.onPush = this.<none>;
    // closure : <none>@25177
    this.plus.interactive.onRelease = this.<none>;
    // closure : <none>@25178
    this.input.onFocusLost = this.<none>;
    // set_value@19660
    // closure : <none>@25179
    this.input.onOver = this.<none>;
    // closure : <none>@25180
    this.input.onOut = this.<none>;
    // closure : <none>@25181
    this.input.onTextInput = this.<none>;
    // closure : <none>@25182
    this.minus.onOver = this.<none>;
    this.plus.onOver = this.<none>;
    // closure : <none>@25183
    this.minus.onOut = this.<none>;
    this.plus.onOut = this.<none>;
    // closure : <none>@25184
    // registerBind@8360
    this.registerBind(this.<none>);
    // set_focus@19658
  }

  function set_enable(_: Bool): Bool {
    // set_enable@8663
    this.enablePlus = b;
    // update@19661
    this.update();
    this.enableMinus = b;
    // update@19661
    this.update();
    if (!b) {
      // set_focus@19658
    }
    return b;
  }

  function get_valueFloat(): Float {
    // math_pow@620
    return this.value / math_pow(10, this.digits);
  }

  function set_valueFloat(_: Float): Float {
    // math_pow@620
    // set_value@19660
    return v;
  }

  function set_focus(_: Bool): Bool {
    if (!this.enable) {
      return false;
    }
    this.focus = v;
    if (v) {
      // set_visible@3102
      // get_valueFloat@19656
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@12331
      // focus@12341
      this.input.focus();
      // set_visible@3102
    } else {
      // set_visible@3102
      // set_visible@3102
    }
    return this.focus;
  }

  function set_padZeros(_: Int): Int {
    if (this.padZeros == v) {
      return v;
    }
    this.padZeros = v;
    // update@19661
    this.update();
    // itos@24
    // __alloc__@16
    // __add__@21
    // setClassKind@3806
    this.dom.setClassKind("count", "" + this.padZeros);
    return this.padZeros;
  }

  function set_value(_: Int): Int {
    if (this.maxValue != null) {
      if (this.maxValue != null) {
        if (v > this.maxValue) {
          v = this.maxValue;
        }
      }
    }
    if (this.minValue != null) {
      if (this.minValue != null) {
        if (this.minValue > v) {
          v = this.minValue;
        }
      }
    }
    this.value = v;
    // update@19661
    this.update();
    this.onChange();
    return v;
  }

  function update() {
    if (!this.enable) {
      // set_enable@8663
      // set_enable@8663
      return;
    }
    if (this.digits > 0) {
      // math_pow@620
      var p = math_pow(10, this.digits);
      // itos@24
      // __alloc__@16
      // __add__@21
      // ftos@618
      // __alloc__@16
      // __add__@21
      // lpad@2504
      // __add__@21
      // set_text@8414
    } else {
      if (this.padZeros > 0) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // padZero@19835
        // set_text@8414
      } else {
        // itos@24
        // __alloc__@16
        // __add__@21
        // set_text@8414
      }
    }
    if (this.enableMinus) {
      if (this.minValue != null) {
      }
      if (this.minValue != null) {
      }
    }
    var m = if (this.value > this.minValue) {
      true;
    } else {
      false;
    };
    if (this.enablePlus) {
      if (this.maxValue != null) {
      }
      if (this.maxValue != null) {
      }
    }
    p = if (this.maxValue > this.value) {
      true;
    } else {
      false;
    };
    if (this.invert) {
      // set_enable@8663
      // set_enable@8663
    } else {
      // set_enable@8663
      // set_enable@8663
    }
  }

  function delta(rightClick: Bool, _: other) {
    rightClick = if (rightClick == null) {
      false;
    } else {
      rightClick;
    };
    // isDown@15802
    var shift = isDown(16);
    if (rightClick) {
    }
    var c = if (shift) {
      100;
    } else {
      if (shift) {
        1000;
      } else {
        if (rightClick) {
          10;
        } else {
          1;
        };
      };
    };
    if (!inc) {
      c = -c;
    }
    if (this.invert) {
      c = c * -1;
    }
    // set_value@19660
  }

  function dec(_: Dynamic) {}

  function get_inputWidth(): other {
    return this.input.inputWidth;
  }

  function set_inputWidth(_: other): other {
    this.input.inputWidth = v;
    return v;
  }

  function set_allowed(_: Bool): Bool {
    // toggleClass@3797
    this.dom.toggleClass("notallowed", !b);
    this.allowed = b;
    return b;
  }

  function set_enablePlus(_: Bool): Bool {
    this.enablePlus = v;
    // update@19661
    this.update();
    return v;
  }

  function set_enableMinus(_: Bool): Bool {
    this.enableMinus = v;
    // update@19661
    this.update();
    return v;
  }

  function set_invert(_: Bool): Bool {
    this.invert = v;
    // update@19661
    this.update();
    return v;
  }

  function set_maxValue(_: other): other {
    this.maxValue = v;
    if (v != null) {
      if (this.value > v) {
        // set_value@19660
      }
    }
    // update@19661
    this.update();
    return v;
  }

  function set_minValue(_: other): other {
    this.minValue = v;
    if (v != null) {
      if (v > this.value) {
        // set_value@19660
      }
    }
    // update@19661
    this.update();
    return v;
  }

  function sync(_: h2d.RenderContext) {
    if (this.pushDelta != null) {
      this.pushTime = this.pushTime + ctx.elapsedTime;
      if (this.pushDelta.enable) {
        if (this.pushDelta == this.plus) {
        }
        // delta@19662
        this.delta(false, false);
        this.pushTime = this.pushTime - $Const.NumberPushTimeRepeat;
      }
    }
    // sync@8661
    this.sync(ctx);
  }
}

static function <none>(_: ui.comp.Number) {
  // delta@19662
  reg0.delta(false, true);
}

static function <none>(_: ui.comp.Number) {
  // set_focus@19658
}

static function <none>(_: ui.comp.Number) {
  // delta@19662
  reg0.delta(true, true);
}

static function <none>(e: ui.comp.Number, _: hxd.Event) {
  if (reg1.button == 0) {
  }
  if (!e.minus.enable) {
    return;
  }
  e.pushDelta = e.minus;
  e.pushTime = 0;
  // delta@19662
  e.delta(false, false);
}

static function <none>(_: ui.comp.Number, _: hxd.Event) {
  _.pushDelta = null;
}

static function <none>(e: ui.comp.Number, _: hxd.Event) {
  if (reg1.button == 0) {
  }
  if (!e.plus.enable) {
    return;
  }
  e.pushDelta = e.plus;
  e.pushTime = 0;
  // delta@19662
  e.delta(true, false);
}

static function <none>(_: ui.comp.Number, _: hxd.Event) {
  _.pushDelta = null;
}

static function <none>(_: ui.comp.Number, _: hxd.Event) {
  if (_.input.text == "") {
    return;
  }
  // parseFloat@390
  // math_pow@620
  var v = parseFloat(_.input.text) * math_pow(10, _.digits);
  if (v != _.value) {
    // set_value@19660
  }
}

static function <none>(_: ui.comp.Number, _: hxd.Event) {
  _.onOver();
}

static function <none>(_: ui.comp.Number, _: hxd.Event) {
  _.onOut();
}

static function <none>(e: ui.comp.Number, _: hxd.Event) {
  if (e.digits > 0) {
    if (reg1.charCode == 46) {
      return;
    }
  }
  if (48 <= reg1.charCode) {
  }
  if (reg1.charCode > 57) {
    reg1.cancel = true;
  }
}

static function <none>(_: ui.comp.Number) {
  reg0.onOver();
}

static function <none>(_: ui.comp.Number) {
  reg0.onOut();
}

static function <none>(_: ui.comp.Number) {
  // hasFocus@12345
  if (!reg0.input.hasFocus()) {
    if (reg0.focus) {
      // set_focus@19658
    }
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Number {
  return new ui.comp.Number@12224(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Number, v: Bool) {
  o.invert = v;
  // update@19661
  o.update();
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(o: ui.comp.Number, v: other) {
  o.input.inputWidth = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Number, v: Int) {
  // set_padZeros@19659
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

