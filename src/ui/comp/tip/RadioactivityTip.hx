// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.tip.$RadioactivityTip extends hl.Class {
  var ref: domkit.CompRadioactivityTip;

  dynamic function __constructor__(_: h2d.Object) {
    // get_game@8357
    var persona = this.get_game().me.persona;
    // get@532
    var inf = $Data.icon.byId.get("Radioactivity");
    // getTile@13707
    // __constructor__@15401
    __constructor__(this, ui.$BaseUI.current.getTile(inf.icon), inf.text, inf.desc, parent);
    var attrib = null;
    // getAttributeFromEquipment@10142
    var radioactivityProtec = persona.getAttributeFromEquipment("RadioactivityProtection");
    if (radioactivityProtec != 0) {
      attrib = {kind: "RadioactivityProtection", value: radioactivityProtec};
    }
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("radioactivity-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("radioactivity-tip", null);
    }
    if (attrib != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    }
    if (attrib != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glist"});
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = attrib.kind;
      alloc_array([missing expr], 2)[1] = attrib.value;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    }
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.tip.RadioactivityTip {
  return new ui.comp.tip.RadioactivityTip@17644(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

