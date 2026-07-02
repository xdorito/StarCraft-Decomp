// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.tip.$CorpoTip extends hl.Class {
  var ref: domkit.CompCorpoTip;

  dynamic function __constructor__(parent: st.Corpo, _: h2d.Object) {
    var desc = if (c.publicDescription == null) {
      $Texts.corpo_no_public_desc;
    } else {
      // htmlEscape@16268
      htmlEscape(c.publicDescription, null);
    };
    // getName@6712
    // __constructor__@15401
    __constructor__(this, null, c.getName(), desc, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-tip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "titleProps"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "members"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CorpoMemberCount";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.tip.CorpoTip {
  return new ui.comp.tip.CorpoTip@12136(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

