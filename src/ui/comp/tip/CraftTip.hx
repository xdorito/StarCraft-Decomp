// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.tip.$CraftTip extends hl.Class {
  var ref: domkit.CompCraftTip;

  dynamic function __constructor__(factory: <none>, parent: ent.b.Factory, _: h2d.Object) {
    // get@532
    var inf = $Data.craft.byId.get(craft);
    if (inf.outputs.length <= 0) {
    }
    // get_item@1800
    var item = get_item(inf.outputs.array[0]);
    // __constructor__@15401
    __constructor__(this, null, item.name, null, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("craft-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("craft-tip", null);
    }
    if (factory != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "titleProps"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "time"});
      // getAutoTime@20629
      // formatTime@20759
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "energy"});
      // toInt@812
      // getEnergyCost@20631
      // ftos@618
      // __alloc__@16
      // get@532
      // __add__@21
      // set_text@8414
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = craft;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("craft-recipe", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    if (item.id == null) {
    }
    // prependTitle@15398
    this.prependTitle(new ui.comp.ItemIcon@2231(null, null));
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.tip.CraftTip {
  return new ui.comp.tip.CraftTip@13687(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

