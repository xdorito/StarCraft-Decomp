// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.tip.$BatteryTip extends hl.Class {
  var ref: domkit.CompBatteryTip;

  dynamic function __constructor__(_: h2d.Object) {
    // get@532
    var inf = $Data.icon.byId.get("Battery");
    // getTile@13707
    // __constructor__@15401
    __constructor__(this, ui.$BaseUI.current.getTile(inf.icon), inf.text, inf.desc, parent);
    this.capacity = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("battery-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("battery-tip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "capacity";
    new dynobj@10325()["id"] = "capacity";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.capacity = tmp.obj;
    // get_game@8357
    var systems = this.get_game().me.currentShip.systems;
    // closure capture
    <construct0>().0 = systems;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@19033
    // registerBind@8360
    this.registerBind((_: other) -> {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // get_game@8357
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
    });
  }
}

static function <none>(_: other) {
  // itos@24
  // __alloc__@16
  // __add__@21
  // __add__@21
  // get_game@8357
  // ftos@618
  // __alloc__@16
  // __add__@21
  // set_text@8414
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.tip.BatteryTip {
  return new ui.comp.tip.BatteryTip@11747(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

