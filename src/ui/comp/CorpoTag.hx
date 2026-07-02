// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$CorpoTag extends hl.Class {
  var ref: domkit.CompCorpoTag;

  dynamic function __constructor__(parent: st.Corpo, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@19221
      this.getTipContent = this.getTipContent;
    }
    // __constructor__@8666
    __constructor__(this, parent);
    this.c = c;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-tag", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-tag", null);
    }
    if (c.faction == null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "lv"});
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // getName@6712
    // set_text@8414
  }
}

class ui.comp.CorpoTag extends ui.comp.Element {
  var c: st.Corpo;
  static var ref: domkit.CompCorpoTag;

  dynamic function getTipContent(): h2d.Object {
    return new ui.comp.tip.CorpoTip@12136(this.c, null);
  }

  static function __constructor__(c: ui.comp.CorpoTag, parent: st.Corpo, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@19221
      this.getTipContent = this.getTipContent;
    }
    // __constructor__@8666
    __constructor__(this, parent);
    this.c = c;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-tag", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-tag", null);
    }
    if (c.faction == null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "lv"});
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // getName@6712
    // set_text@8414
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.CorpoTag {
  return new ui.comp.CorpoTag@11794(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

