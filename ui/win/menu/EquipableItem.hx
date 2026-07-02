// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.EquipableItem extends ui.comp.ItemView {
  var qtyText: ui.comp.FmtText;
  var equipCost: ui.comp.FmtText;
  var moveIco: ui.comp.Icon;
  static var ref: domkit.CompEquipableItem;

  static function __constructor__(item: ui.win.menu.EquipableItem, qty: st.ItemBase, isAdd: other, parent: Bool, _: h2d.Object) {
    // __constructor__@15901
    __constructor__(this, item, null, parent);
    this.qtyText = null;
    this.equipCost = null;
    this.moveIco = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("equipable-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("equipable-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "qtyContent"});
    if (qty != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "qtyText"});
      this.qtyText = tmp.obj;
      if (qty == null) {
      } else {
        // string@388
      }
      // __add__@21
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "costContent"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "equipCost"});
    this.equipCost = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "moveIco"});
    this.moveIco = tmp.obj;
    var eCost = item.<field9>("PersonaEquipCost", null, null);
    // fmt@504
    // set_text@8414
    if (this.qtyText != null) {
      if (qty != null) {
      }
      // set_visible@3102
      if (qty == null) {
      } else {
        // string@388
      }
      // __add__@21
      // set_text@8414
    }
    if (isAdd) {
    }
    // set@10261
    this.moveIco.set("Remove");
  }
}

