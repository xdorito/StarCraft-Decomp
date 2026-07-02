// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$ItemTypes extends hl.Class {
  var ref: domkit.CompItemTypes;

  dynamic function __constructor__(parent: st.ItemBase, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-types", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-types", null);
    }
    // getDisplayTypes@6665
    while (item.getDisplayTypes().length > 0) {
      if (item.getDisplayTypes().length <= 0) {
        var t = null;
      }
      t = item.getDisplayTypes().array[0];
      var i = 0;
      i++;
      if (i > 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sep"});
        // set_text@8414
      }
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ItemTypes {
  return new ui.comp.ItemTypes@16111(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

