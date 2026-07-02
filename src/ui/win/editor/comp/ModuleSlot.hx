// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.comp.$ModuleSlot extends hl.Class {
  var ref: domkit.CompModuleSlot;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.icon = null;
    this.itemName = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("module-slot", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("module-slot", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon"});
    this.icon = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "itemName"});
    this.itemName = tmp.obj;
  }
}

class ui.win.editor.comp.ModuleSlot extends ui.comp.Element {
  var icon: ui.comp.ItemIcon;
  var itemName: ui.comp.FmtText;
  static var ref: domkit.CompModuleSlot;

  static function __constructor__(parent: ui.win.editor.comp.ModuleSlot, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.icon = null;
    this.itemName = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("module-slot", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("module-slot", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon"});
    this.icon = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "itemName"});
    this.itemName = tmp.obj;
  }

  function setItem(_: st.ItemBase) {
    if (it == null) {
    }
    // toggleClass@3797
    this.dom.toggleClass("empty", false);
    // set@14115
    this.icon.set(it);
    if (it == null) {
    } else {
      // getInfo@6670
    }
    // set_text@8414
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.comp.ModuleSlot {
  return new ui.win.editor.comp.ModuleSlot@16710(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

