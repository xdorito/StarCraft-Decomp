// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.Attribute extends ui.comp.Element {
  var diff: other;
  var value: Float;
  var minValue: other;
  var max: other;
  var showTip: Bool;
  var inf: other;
  var flags: Int;
  var label: <none>;
  var tfLabel: ui.comp.FmtText;
  var diffTxt: ui.comp.FmtText;
  var valueTxt: ui.comp.FmtText;
  static var ref: domkit.CompAttribute;

  dynamic function getTipContent(): h2d.Object {
    if (this.showTip) {
      if (this.inf.props.desc != null) {
        return new ui.comp.tip.TitleTip@2945(null, this.inf.name, this.inf.props.desc, null);
      }
    }
    return null;
  }

  static function smartRound(v: Float): Int {
    // math_ceil@621
    return math_ceil(v - 0.000000001);
    // math_floor@619
    return math_floor(v + 0.000000001);
  }

  static function __constructor__(kind: ui.comp.Attribute, value: <none>, flags: other, parent: other, _: h2d.Object) {
    if (value == null) {
    }
    if (this.getTipContent == null) {
      // closure : getTipContent@14130
      this.getTipContent = this.getTipContent;
    }
    this.showTip = true;
    if (flags != null) {
    }
    flags = 0;
    // get@532
    this.inf = $Data.attribute.byId.get(kind);
    // __constructor__@8666
    __constructor__(this, parent);
    var unit1 = if (this.inf.unit != null) {
      this.inf.unit;
    } else {
      if (this.inf.props.flags && 1 << 12 != 0) {
        "%";
      } else {
        null;
      };
    };
    if (flags && 8 != 0) {
      unit1 = "%";
    }
    this.tfLabel = null;
    this.diffTxt = null;
    this.valueTxt = null;
    var tmp1 = this.dom;
    if (tmp1 == null) {
      // create@3841
      tmp1 = create("attribute", this, null);
      this.dom = tmp1;
    } else {
      // get@3835
      tmp1.component = get("attribute", null);
    }
    if (this.inf.icon != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      var tmp = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ico"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      var tmp2 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getTile@13707
      var __attrib = ui.$BaseUI.current.getTile(this.inf.icon);
      // set_src@18779
      set_src(tmp2.obj, __attrib);
      // initStyle@3802
      tmp2.initStyle("src", __attrib);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name-cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "name";
    new dynobj@10325()["id"] = "tf-label";
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tfLabel = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "diff-cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "diff";
    new dynobj@10325()["id"] = "diffTxt";
    // createNew@3842
    var tmp5 = createNew("fmt-text", tmp4, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.diffTxt = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "value-cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "value";
    new dynobj@10325()["id"] = "valueTxt";
    // createNew@3842
    var tmp8 = createNew("fmt-text", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.valueTxt = tmp8.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp9 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unit"});
    if (unit1 != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp9, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    if (flags && 1 != 0) {
      if (this.inf.props.shipName != null) {
      }
    }
    // set_label@14123
    this.flags = flags;
    // set_value@14125
    // set_visible@3102
    // toLowerCase@1
    // addClass@3794
    this.dom.addClass(kind.toLowerCase());
    if (flags && 2 != 0) {
      // addClass@3794
      this.dom.addClass("bonus");
    }
    if (unit1 == "%") {
      // addClass@3794
      this.dom.addClass("pct");
    }
    // indexOf@75
    var i = st.dat.$XPTypes.requirementAttributes.indexOf(kind, null);
    if (0 <= i) {
      var xpAttrib = if (st.dat.$XPTypes.attributes.length <= i) {
        null;
      } else {
        st.dat.$XPTypes.attributes.array[i];
      };
      // get_game@8357
      var xp = if (this.get_game().me != null) {
        // getAttribute@11331
        this.get_game().me.progress.getAttribute(xpAttrib, null);
      } else {
        null;
      };
      if (xp != null) {
        if (0 != null) {
          // addClass@3794
          this.dom.addClass("insufficient");
        }
      }
    }
  }

  function get_kind(): <none> {
    return this.inf.id;
  }

  function set_label(_: <none>): <none> {
    // set_text@8414
    this.name = v;
    return v;
  }

  function set_diff(_: other): other {
    if (v == null) {
      v = 0;
    }
    // fmt@14128
    var str = this.fmt(v, null);
    if (v != null) {
      // __add__@21
      str = "+" + str;
    }
    var moreIsGood = if (this.inf.props.flags && 1 << 7 == 0) {
      true;
    } else {
      false;
    };
    var isBonus = if (moreIsGood) {
      if (v != null) {
        true;
      } else {
        false;
      };
    } else {
      if (v != null) {
        true;
      } else {
        false;
      };
    };
    // toggleClass@3797
    this.diffTxt.dom.toggleClass("positive", isBonus);
    // toggleClass@3797
    this.diffTxt.dom.toggleClass("negative", !isBonus);
    // set_text@8414
    if (v != null) {
    }
    if (v != 0) {
    }
    // set_visible@3102
    this.diff = v;
    return v;
  }

  function set_value(_: Float): Float {
    // get_kind@14122
    // formatAttributeValue@18893
    this.value = formatAttributeValue(this.get_kind(), v);
    if (this.value == 0) {
    }
    if (this.inf.props.flags && 1 << 9 != 0) {
    }
    // set_visible@3102
    // updateTxt@14129
    this.updateTxt();
    return this.value;
  }

  function set_minValue(_: other): other {
    this.minValue = v;
    // updateTxt@14129
    this.updateTxt();
    return this.minValue;
  }

  function set_max(_: other): other {
    this.max = v;
    // updateTxt@14129
    this.updateTxt();
    return this.max;
  }

  function fmt(isMax: Float, _: other): <none> {
    isMax = if (isMax == null) {
      false;
    } else {
      isMax;
    };
    if (this.inf.props.flags && 1 << 14 != 0) {
      v = v * 100;
    }
    if (this.inf.props.flags && 1 << 1 == 0) {
    }
    var val = if (this.inf.props.flags && 1 << 12 != 0) {
      // smartRound@14131
      // itos@24
      // __alloc__@16
      // __add__@21
      "" + smartRound(v);
    } else {
      // fmt@504
      fmt(v, 3, isMax, null, null);
    };
    // formatNumberString@503
    return formatNumberString(val);
  }

  function updateTxt() {
    var attribFlags = this.inf.props.flags;
    var value = if (attribFlags && 1 << 3 != 0) {
      -this.value;
    } else {
      this.value;
    };
    // fmt@14128
    var str = this.fmt(value, null);
    if (attribFlags && 1 << 2 == 0) {
    }
    if (this.flags && 4 != 0) {
      // __add__@21
      str = "+" + str;
    }
    if (attribFlags && 1 << 4 != 0) {
      // __add__@21
      str = "×" + str;
    }
    if (this.minValue != null) {
      // fmt@14128
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      str = "[" + this.fmt(this.minValue, null) + "-" + str + "]";
    }
    if (this.max != null) {
      // fmt@14128
      // __add__@21
      // __add__@21
      str = str + " / " + this.fmt(this.max, true);
    }
    if (attribFlags && 1 << 5 != 0) {
      str = "";
    }
    // set_text@8414
    if (attribFlags && 1 << 8 == 0) {
    }
    // set_visible@3102
  }
}

class ui.comp.$Attribute extends hl.Class {
  var ref: domkit.CompAttribute;

  dynamic function smartRound(): Int {
    // math_ceil@621
    return math_ceil(v - 0.000000001);
    // math_floor@619
    return math_floor(v + 0.000000001);
  }

  dynamic function __constructor__(value: <none>, flags: other, parent: other, _: h2d.Object) {
    if (value == null) {
    }
    if (this.getTipContent == null) {
      // closure : getTipContent@14130
      this.getTipContent = this.getTipContent;
    }
    this.showTip = true;
    if (flags != null) {
    }
    flags = 0;
    // get@532
    this.inf = $Data.attribute.byId.get(kind);
    // __constructor__@8666
    __constructor__(this, parent);
    var unit1 = if (this.inf.unit != null) {
      this.inf.unit;
    } else {
      if (this.inf.props.flags && 1 << 12 != 0) {
        "%";
      } else {
        null;
      };
    };
    if (flags && 8 != 0) {
      unit1 = "%";
    }
    this.tfLabel = null;
    this.diffTxt = null;
    this.valueTxt = null;
    var tmp1 = this.dom;
    if (tmp1 == null) {
      // create@3841
      tmp1 = create("attribute", this, null);
      this.dom = tmp1;
    } else {
      // get@3835
      tmp1.component = get("attribute", null);
    }
    if (this.inf.icon != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      var tmp = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ico"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      var tmp2 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getTile@13707
      var __attrib = ui.$BaseUI.current.getTile(this.inf.icon);
      // set_src@18779
      set_src(tmp2.obj, __attrib);
      // initStyle@3802
      tmp2.initStyle("src", __attrib);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name-cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "name";
    new dynobj@10325()["id"] = "tf-label";
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tfLabel = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "diff-cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "diff";
    new dynobj@10325()["id"] = "diffTxt";
    // createNew@3842
    var tmp5 = createNew("fmt-text", tmp4, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.diffTxt = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "value-cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "value";
    new dynobj@10325()["id"] = "valueTxt";
    // createNew@3842
    var tmp8 = createNew("fmt-text", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.valueTxt = tmp8.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp9 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unit"});
    if (unit1 != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp9, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    if (flags && 1 != 0) {
      if (this.inf.props.shipName != null) {
      }
    }
    // set_label@14123
    this.flags = flags;
    // set_value@14125
    // set_visible@3102
    // toLowerCase@1
    // addClass@3794
    this.dom.addClass(kind.toLowerCase());
    if (flags && 2 != 0) {
      // addClass@3794
      this.dom.addClass("bonus");
    }
    if (unit1 == "%") {
      // addClass@3794
      this.dom.addClass("pct");
    }
    // indexOf@75
    var i = st.dat.$XPTypes.requirementAttributes.indexOf(kind, null);
    if (0 <= i) {
      var xpAttrib = if (st.dat.$XPTypes.attributes.length <= i) {
        null;
      } else {
        st.dat.$XPTypes.attributes.array[i];
      };
      // get_game@8357
      var xp = if (this.get_game().me != null) {
        // getAttribute@11331
        this.get_game().me.progress.getAttribute(xpAttrib, null);
      } else {
        null;
      };
      if (xp != null) {
        if (0 != null) {
          // addClass@3794
          this.dom.addClass("insufficient");
        }
      }
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Attribute {
  return new ui.comp.Attribute@2227(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  if (v.0 == null) {
  } else {
    // closure : <none>@18411
  }
  // parseNone@8584
  return v.1.parseNone(v.0.<none>, reg1);
}

static function <none>(o: ui.comp.Attribute, v: other) {
  // set_diff@14124
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Attribute, v: Float) {
  // set_value@14125
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  if (v.0 == null) {
  } else {
    // closure : <none>@18411
  }
  // parseNone@8584
  return v.1.parseNone(v.0.<none>, reg1);
}

static function <none>(o: ui.comp.Attribute, v: other) {
  // set_minValue@14126
}

static function <none>(v: other, _: other): other {
  if (v.0 == null) {
  } else {
    // closure : <none>@18411
  }
  // parseNone@8584
  return v.1.parseNone(v.0.<none>, reg1);
}

static function <none>(o: ui.comp.Attribute, v: other) {
  // set_max@14127
}

static function <none>(o: ui.comp.Attribute, v: Bool) {
  o.showTip = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

