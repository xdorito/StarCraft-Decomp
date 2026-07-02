// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.PowerContributorGroup extends ui.comp.BaseElement {
  var val: ui.win.ship.ColoredValue;
  static var ref: domkit.CompPowerContributorGroup;

  static function __constructor__(g: ui.win.ship.PowerContributorGroup, parent: other, _: h2d.Object) {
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

