// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.CraftFluxItem extends ui.comp.Element {
  static var ref: domkit.CompCraftFluxItem;

  static function __constructor__(it: ui.comp.CraftFluxItem, qty: st.ItemBase, parent: other, _: h2d.Object) {
    if (qty != null) {
    }
    if (qty != 0) {
    }
    if (qty != null) {
      if (qty == 1) {
        qty = null;
      }
    }
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("craft-flux-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("craft-flux-item", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = it;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
    // set_text@8414
    if (qty != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "qty"});
      if (qty == null) {
      } else {
        // string@388
      }
      // __add__@21
      // set_text@8414
    }
  }
}

