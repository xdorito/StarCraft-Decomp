// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class ui.win.ship.BatteryInfo>

class ui.win.ship.ColoredValue extends ui.comp.FmtText {
  var value: Float;
  static var ref: domkit.CompColoredValue;

  static function __constructor__(parent: ui.win.ship.ColoredValue, _: h2d.Object) {
    // __constructor__@8573
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("colored-value", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("colored-value", null);
    }
    // addClass@3794
    this.dom.addClass("value");
  }

  function set_value(_: Float): Float {
    this.value = v;
    // fmt@504
    // set_text@8414
    // toggleClass@3797
    this.dom.toggleClass("positive", false);
    // toggleClass@3797
    this.dom.toggleClass("negative", false);
    return v;
  }
}

class ui.win.ship.$ColoredValue extends hl.Class {
  var ref: domkit.CompColoredValue;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8573
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("colored-value", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("colored-value", null);
    }
    // addClass@3794
    this.dom.addClass("value");
  }
}

class ui.win.ship.$BatteryInfo extends hl.Class {
  var ref: domkit.CompBatteryInfo;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.ship.$PowerContributorGroup extends hl.Class {
  var ref: domkit.CompPowerContributorGroup;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    switch (g.source.constructorIndex) {
      case 0:
        var m = g.source.0;
        // get@532
        var name = $Data.skill.byId.get(m.kind).name;
      case 1:
        var t = g.source.0;
        // get@532
        if ($Data.itemTag.byId.get(t).props.label != null) {
        }
        name = "Undefined";
    }
    this.val = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("power-contributor-group", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("power-contributor-group", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("colored-value", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "val"});
    this.val = tmp.obj;
    // closure capture
    <construct0>().0 = g;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@25976
    // registerBind@8360
    this.registerBind((_: other) -> {
      if (reg0.0.total != 0) {
      }
      // set_visible@3102
      // set_value@13815
    });
  }
}

// <failed to decompile function <none>@19026>

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.ColoredValue {
  return new ui.win.ship.ColoredValue@2271(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  if (reg0.0.total != 0) {
  }
  // set_visible@3102
  // set_value@13815
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.PowerContributorGroup {
  return new ui.win.ship.PowerContributorGroup@11731(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

