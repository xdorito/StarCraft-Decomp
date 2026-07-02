// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$ItemView extends hl.Class {
  var ref: domkit.CompItemView;

  dynamic function __constructor__(count: st.ItemBase, parent: other, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@15899
      this.getTipContent = this.getTipContent;
    }
    this.showTip = true;
    this.known = true;
    // __constructor__@8666
    __constructor__(this, parent);
    this.icon = null;
    this.itemName = null;
    this.props = null;
    this.countText = null;
    this.pin = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ico"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = it;
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("item-icon", tmp1, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "icon"});
    this.icon = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("fmt-text", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "itemName"});
    this.itemName = tmp4.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "props";
    new dynobj@10325()["id"] = "props";
    // createNew@3842
    var tmp5 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    var __contentRoot = tmp5;
    this.props = __contentRoot.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "count";
    new dynobj@10325()["id"] = "countText";
    // createNew@3842
    var tmp6 = createNew("fmt-text", __contentRoot, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.countText = tmp6.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "highlight-flow"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "pin";
    new dynobj@10325()["id"] = "pin";
    // createNew@3842
    var tmp8 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.pin = tmp8.obj;
    // loadCache@11798
    // toTile@7803
    var __attrib = get_loader().loadCache("ui/comps/dot.png", hxd.res.$Image).toTile();
    // set_src@18779
    set_src(tmp8.obj, __attrib);
    // initStyle@3802
    tmp8.initStyle("src", __attrib);
    this.dom.contentRoot = __contentRoot.contentRoot;
    // set_it@15885
    // set_count@15889
    if (count == null) {
      // set_visible@3102
    }
    // set_pinned@15886
  }
}

class ui.comp.ItemView extends ui.comp.Element {
  var it: st.ItemBase;
  var count: other;
  var max: other;
  var maxIsRequired: Bool;
  var isCost: Bool;
  var zeroPad: Int;
  var known: Bool;
  var countStr: <none>;
  var suffix: <none>;
  var showTip: Bool;
  var icon: ui.comp.ItemIcon;
  var itemName: ui.comp.FmtText;
  var props: h2d.Flow;
  var countText: ui.comp.FmtText;
  var pin: h2d.Bitmap;
  static var ref: domkit.CompItemView;

  dynamic function getTipContent(): h2d.Object {
    if (!this.showTip) {
      return null;
    }
    if (!this.known) {
      return null;
    }
    return new ui.comp.tip.ItemTip@12389(this.it, null);
  }

  static function __constructor__(it: ui.comp.ItemView, count: st.ItemBase, parent: other, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@15899
      this.getTipContent = this.getTipContent;
    }
    this.showTip = true;
    this.known = true;
    // __constructor__@8666
    __constructor__(this, parent);
    this.icon = null;
    this.itemName = null;
    this.props = null;
    this.countText = null;
    this.pin = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ico"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = it;
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("item-icon", tmp1, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "icon"});
    this.icon = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("fmt-text", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "itemName"});
    this.itemName = tmp4.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "props";
    new dynobj@10325()["id"] = "props";
    // createNew@3842
    var tmp5 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    var __contentRoot = tmp5;
    this.props = __contentRoot.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "count";
    new dynobj@10325()["id"] = "countText";
    // createNew@3842
    var tmp6 = createNew("fmt-text", __contentRoot, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.countText = tmp6.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "highlight-flow"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "pin";
    new dynobj@10325()["id"] = "pin";
    // createNew@3842
    var tmp8 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.pin = tmp8.obj;
    // loadCache@11798
    // toTile@7803
    var __attrib = get_loader().loadCache("ui/comps/dot.png", hxd.res.$Image).toTile();
    // set_src@18779
    set_src(tmp8.obj, __attrib);
    // initStyle@3802
    tmp8.initStyle("src", __attrib);
    this.dom.contentRoot = __contentRoot.contentRoot;
    // set_it@15885
    // set_count@15889
    if (count == null) {
      // set_visible@3102
    }
    // set_pinned@15886
  }

  function set_it(_: st.ItemBase): st.ItemBase {
    if (this.it != null) {
    }
    if (null) {
      return this.it;
    }
    this.it = i;
    // set@14115
    this.icon.set(this.it);
    // set_text@8414
    // get_type@1433
    var type = get_type(this.it.inf);
    while (type != null) {
      if (type.props.flags && 1 << 8 != 0) {
        // toLowerCase@1
        // addClass@3794
        this.dom.addClass(type.id.toLowerCase());
        break;
      }
      // get_parent@1599
      type = get_parent(type);
    }
    return this.it;
  }

  function set_pinned(_: Bool): Bool {
    // set_visible@3102
    return b;
  }

  function addDelta(_: Float) {
    var isNeg = true;
    isNeg = false;
    var str = if (delta == delta) {
      // ftos@618
      // __alloc__@16
      // __add__@21
      "" + __alloc__(ftos(delta, delta), delta);
    } else {
      // fmt@504
      fmt(delta, null, null, null, null);
    };
    if (!isNeg) {
      // __add__@21
      str = "+" + str;
    }
    var tmp = null;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "delta"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // appendClasses@3805
    tmp.appendClasses(null, {neg: isNeg});
    // set_text@8414
    var fl = tmp.obj;
    // getChildIndex@3138
    // addChildAt@8323
    this.addChildAt(fl, this.getChildIndex(this.props) - 1);
  }

  function addCost(_: other) {
    if (price == null) {
      price = this.it.();
    }
    var tmp = this.props.dom;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = price * this.count;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("cost", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {buy: "false"});
    // set_isCost@15893
    // addClass@3794
    this.dom.addClass("cost");
  }

  function set_count(_: other): other {
    if (this.count == v) {
      return v;
    }
    this.count = v;
    // updateText@15898
    this.updateText();
    return v;
  }

  function set_zeroPad(_: Int): Int {
    if (this.zeroPad == v) {
      return v;
    }
    this.zeroPad = v;
    // updateText@15898
    this.updateText();
    return v;
  }

  function set_max(_: other): other {
    if (this.max == v) {
      return v;
    }
    this.max = v;
    // updateText@15898
    this.updateText();
    return v;
  }

  function set_maxIsRequired(_: Bool): Bool {
    if (this.maxIsRequired == b) {
      return b;
    }
    this.maxIsRequired = b;
    // updateText@15898
    this.updateText();
    return b;
  }

  function set_isCost(_: Bool): Bool {
    if (this.isCost == b) {
      return b;
    }
    this.isCost = b;
    // updateText@15898
    this.updateText();
    return b;
  }

  function set_known(_: Bool): Bool {
    if (this.known == b) {
      return b;
    }
    this.known = b;
    // updateText@15898
    this.updateText();
    return b;
  }

  function set_countStr(_: <none>): <none> {
    if (this.countStr == v) {
      return v;
    }
    this.countStr = v;
    // updateText@15898
    this.updateText();
    return v;
  }

  function set_suffix(_: <none>): <none> {
    if (this.suffix == s) {
      return s;
    }
    this.suffix = s;
    // updateText@15898
    this.updateText();
    return s;
  }

  function pad(_: Int): <none> {
    // string@388
    // padZero@19835
    return padZero(string(value), this.zeroPad);
  }

  function updateText() {
    if (this.count == null) {
    }
    if (this.countStr != null) {
      // set_visible@3102
      // pad@15897
      var paddedCount = this.pad(this.count);
      if (this.isCost) {
      }
      // __add__@21
      var txt = "" + paddedCount;
      if (this.max != null) {
        if (this.maxIsRequired) {
          if (this.count != null) {
            if (this.max != null) {
              if (this.max > this.count) {
                // __add__@21
                // __add__@21
                txt = "<bad>" + txt + "</bad>";
              }
            }
          }
        }
        if (this.max == null) {
        } else {
          // string@388
        }
        // __add__@21
        // __add__@21
        txt = txt + " / " + string(this.max);
      }
      if (this.countStr != null) {
      }
      // set_text@8414
      if (this.suffix != null) {
        // __add__@21
        // set_text@8414
      }
    } else {
      // set_visible@3102
    }
    if (this.known) {
    }
    // set_text@8414
  }

  function togglePin(_: other) {
    pin = if (pin != null) {
      pin;
    } else {
      // get_game@8357
      // getKind@6667
      // fromKind@1425
      // contains@108
      !this.get_game().me.pinnedItems.array.contains(fromKind(this.it.getKind()));
    };
    // get_game@8357
    // getKind@6667
    // closure capture
    <construct0>().0 = pin;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@19838
    // pinItem@7091
    this.get_game().me.pinItem(this.it.getKind(), pin, (_: other, _: Bool) -> {
      // get_game@8357
      // regularUpdate@13761
      _.1.get_game().ui.pinnedItemsView.regularUpdate(0);
      // set_pinned@15886
    });
  }
}

static function <none>(_: other, _: Bool) {
  // get_game@8357
  // regularUpdate@13761
  _.1.get_game().ui.pinnedItemsView.regularUpdate(0);
  // set_pinned@15886
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ItemView {
  return new ui.comp.ItemView@4323(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ItemView, v: <none>) {
  // set_suffix@15896
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(o: ui.comp.ItemView, v: other) {
  // set_max@15891
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ItemView, v: Bool) {
  o.showTip = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(o: ui.comp.ItemView, v: other) {
  // set_count@15889
}

static function <none>(o: ui.comp.ItemView, v: Bool) {
  // set_maxIsRequired@15892
}

static function <none>(o: ui.comp.ItemView, v: Bool) {
  // set_isCost@15893
}

static function <none>(o: ui.comp.ItemView, v: Int) {
  // set_zeroPad@15890
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ItemView, v: Bool) {
  // set_known@15894
}

static function <none>(o: ui.comp.ItemView, v: <none>) {
  // set_countStr@15895
}

static function <none>(o: ui.comp.ItemView, v: Bool) {
  // set_pinned@15886
}

