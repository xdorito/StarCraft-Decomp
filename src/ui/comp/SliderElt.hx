// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.SliderElt extends ui.comp.Element {
  var intValues: Bool;
  var label: ui.comp.FmtText;
  var slider: ui.comp.Slider;
  var input: h2d.TextInput;
  static var ref: domkit.CompSliderElt;

  dynamic function onSync() {}

  dynamic function onChange() {}

  static function __constructor__(name: ui.comp.SliderElt, minValue: <none>, maxValue: other, parent: other, _: h2d.Object) {
    if (this.onChange == null) {
      // closure : onChange@15629
      this.onChange = this.onChange;
    }
    if (this.onSync == null) {
      // closure : onSync@15630
      this.onSync = this.onSync;
    }
    this.intValues = false;
    // __constructor__@8666
    __constructor__(this, parent);
    this.label = null;
    this.slider = null;
    this.input = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("slider-elt", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("slider-elt", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "label";
    new dynobj@10325()["id"] = "label";
    // createNew@3842
    var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.label = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "slider";
    new dynobj@10325()["id"] = "slider";
    // createNew@3842
    var tmp3 = createNew("slider", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.slider = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "input-container"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "input";
    new dynobj@10325()["id"] = "input";
    // createNew@3842
    var tmp5 = createNew("input", tmp4, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.input = tmp5.obj;
    // set_text@8414
    if (minValue != null) {
    }
    minValue = 0;
    if (maxValue != null) {
    }
    maxValue = 1;
    // set_value@15621
    // closure : <none>@27068
    this.slider.onRelease = this.<none>;
    // closure : <none>@27069
    this.slider.onChange = this.<none>;
    // closure : <none>@27070
    this.input.onFocusLost = this.<none>;
  }

  function get_value(): Float {
    // get_value@15639
    return this.slider.get_value();
  }

  function set_value(_: Float): Float {
    if (this.intValues) {
      // math_round@16697
      v = math_round(v);
    }
    // get_minValue@15623
    // get_maxValue@15625
    v = this.get_minValue();
    v = this.get_maxValue();
    // fmt@18094
    // string@388
    // set_text@12331
    // set_value@15640
    return this.slider.set_value(v);
  }

  function fmtValue(_: Float): Float {
    // fmt@18094
    v = fmt(v);
    return v * 100 / 100;
  }

  function get_minValue(): Float {
    // get_minValue@15637
    return this.slider.get_minValue();
  }

  function set_minValue(_: Float): Float {
    // set_minValue@15635
    return this.slider.set_minValue(v);
  }

  function get_maxValue(): Float {
    // get_maxValue@15638
    return this.slider.get_maxValue();
  }

  function set_maxValue(_: Float): Float {
    // set_maxValue@15636
    return this.slider.set_maxValue(v);
  }

  function hasFocus(): Bool {
    // hasFocus@12345
    return this.input.hasFocus();
  }

  function set_enable(_: Bool): Bool {
    // set_enable@8663
    this.input.canEdit = b;
    this.input.interactive.cancelEvents = !b;
    // set_canEdit@15631
    return b;
  }
}

class ui.comp.$SliderElt extends hl.Class {
  var ref: domkit.CompSliderElt;

  dynamic function __constructor__(minValue: <none>, maxValue: other, parent: other, _: h2d.Object) {
    if (this.onChange == null) {
      // closure : onChange@15629
      this.onChange = this.onChange;
    }
    if (this.onSync == null) {
      // closure : onSync@15630
      this.onSync = this.onSync;
    }
    this.intValues = false;
    // __constructor__@8666
    __constructor__(this, parent);
    this.label = null;
    this.slider = null;
    this.input = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("slider-elt", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("slider-elt", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "label";
    new dynobj@10325()["id"] = "label";
    // createNew@3842
    var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.label = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "slider";
    new dynobj@10325()["id"] = "slider";
    // createNew@3842
    var tmp3 = createNew("slider", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.slider = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "input-container"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "input";
    new dynobj@10325()["id"] = "input";
    // createNew@3842
    var tmp5 = createNew("input", tmp4, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.input = tmp5.obj;
    // set_text@8414
    if (minValue != null) {
    }
    minValue = 0;
    if (maxValue != null) {
    }
    maxValue = 1;
    // set_value@15621
    // closure : <none>@27068
    this.slider.onRelease = this.<none>;
    // closure : <none>@27069
    this.slider.onChange = this.<none>;
    // closure : <none>@27070
    this.input.onFocusLost = this.<none>;
  }
}

static function <none>(_: ui.comp.SliderElt) {
  reg0.onSync();
}

static function <none>(_: ui.comp.SliderElt) {
  // get_value@15639
  // set_value@15621
  reg0.onChange();
}

static function <none>(e: ui.comp.SliderElt, _: hxd.Event) {
  if (e.input.text.length == 1) {
    // charAt@2
  }
  if (e.input.text.charAt(0) != "-") {
    // lastIndexOf@6
  }
  if (e.input.text.lastIndexOf(".", null) == e.input.text.length - 1) {
    return;
  }
  // parseFloat@390
  var v = parseFloat(e.input.text);
  // math_isnan@622
  if (math_isnan(v)) {
    // get_value@15620
    v = e.get_value();
  }
  // set_value@15621
  e.onChange();
  e.onSync();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.SliderElt {
  return new ui.comp.SliderElt@2921(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

