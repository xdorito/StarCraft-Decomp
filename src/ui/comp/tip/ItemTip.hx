// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.tip.$ItemTip extends hl.Class {
  var ref: domkit.CompItemTip;

  dynamic function __constructor__(parent: st.ItemBase, _: h2d.Object) {
    // __constructor__@15401
    __constructor__(this, null, it.<field6>(), null, parent);
    this.item = it;
    // getDesc@6671
    var desc = it.getDesc();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-tip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "titleProps"});
    while (this.item.<field3>([unknown enum variant]).length > 0) {
      if (this.item.<field3>([unknown enum variant]).length <= 0) {
        var p = null;
      }
      p = this.item.<field3>([unknown enum variant]).array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // appendClasses@3805
      tmp.appendClasses(p.className, null);
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "desc"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.item;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-info", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.item;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-types", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // prependTitle@15398
    this.prependTitle(new ui.comp.ItemIcon@2231(it, null));
    // toLowerCase@1
    // addClass@3794
    this.dom.addClass(it.inf.type.toLowerCase());
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.tip.ItemTip {
  return new ui.comp.tip.ItemTip@12389(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

