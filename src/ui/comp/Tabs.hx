// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.Tabs extends ui.comp.Element {
  var current: ui.comp.Button;
  var content: h2d.Flow;
  static var ref: domkit.CompTabs;

  static function __constructor__(parent: ui.comp.Tabs, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.content = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("tabs", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("tabs", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "content"});
    this.content = tmp.obj;
  }

  function set_current(_: ui.comp.Button): ui.comp.Button {
    this.current = t;
    // addClass@3794
    this.current.dom.addClass("tab");
    while (this.content.children.length > 0) {
      if (this.content.children.length <= 0) {
        var e = null;
      }
      e = this.content.children.array[0];
      0++;
      // check@14
      if (ui.comp.$Button.check(e)) {
      }
      if (null != null) {
        if (e == this.current) {
        }
        // set_selected@10289
      }
    }
    return t;
  }

  function addTab(selected: ui.comp.Button, _: other) {
    // addChild@3103
    this.content.addChild(t);
    var _onCLick = t.onClick;
    // closure capture
    <construct0>().0 = t;
    // closure capture
    <construct0>().1 = _onCLick;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@27403
    t.onClick = (_: other) -> {
      // set_current@15609
      reg0.1();
    };
    if (this.content.children.length != 1) {
    }
    if (selected) {
      // set_current@15609
    }
  }
}

class ui.comp.$Tabs extends hl.Class {
  var ref: domkit.CompTabs;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.content = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("tabs", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("tabs", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "content"});
    this.content = tmp.obj;
  }
}

static function <none>(_: other) {
  // set_current@15609
  reg0.1();
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Tabs {
  return new ui.comp.Tabs@2926(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

