// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$ItemSlot extends hl.Class {
  var ref: domkit.CompItemSlot;

  dynamic function __constructor__(parent: <none>, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@22677
      this.getTipContent = this.getTipContent;
    }
    this.type = type;
    // __constructor__@8666
    __constructor__(this, parent);
    this.icon = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-slot", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-slot", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon"});
    this.icon = tmp.obj;
    // toItem@22681
    if (toItem("EmptySlot") == null) {
    } else {
      // getCache@17608
    }
    // setItem@22676
    this.setItem(getCache(toItem("EmptySlot")));
  }
}

class ui.comp.ItemSlot extends ui.comp.Element {
  var type: <none>;
  var item: st.ItemBase;
  var icon: ui.comp.ItemIcon;
  static var ref: domkit.CompItemSlot;

  dynamic function getTipContent(): h2d.Object {
    return new ui.comp.tip.ItemTip@12389(this.item, null);
  }

  static function __constructor__(type: ui.comp.ItemSlot, parent: <none>, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@22677
      this.getTipContent = this.getTipContent;
    }
    this.type = type;
    // __constructor__@8666
    __constructor__(this, parent);
    this.icon = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-slot", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-slot", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon"});
    this.icon = tmp.obj;
    // toItem@22681
    if (toItem("EmptySlot") == null) {
    } else {
      // getCache@17608
    }
    // setItem@22676
    this.setItem(getCache(toItem("EmptySlot")));
  }

  function setItem(_: st.ItemBase) {
    this.item = it;
    // set@14115
    this.icon.set(it);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ItemSlot {
  return new ui.comp.ItemSlot@14475(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

