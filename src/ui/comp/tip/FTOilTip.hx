// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.tip.$FTOilTip extends hl.Class {
  var ref: domkit.CompFtoilTip;

  dynamic function __constructor__(_: h2d.Object) {
    // get_game@8357
    this.ship = this.get_game().me.currentShip;
    // get@532
    var inf = $Data.icon.byId.get("FTOil");
    // getTile@13707
    // __constructor__@15401
    __constructor__(this, ui.$BaseUI.current.getTile(inf.icon), inf.text, inf.desc, parent);
    this.ftoilText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ftoil-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ftoil-tip", null);
    }
    if (this.ship != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    }
    if (this.ship != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "ftoil-text";
      new dynobj@10325()["id"] = "ftoil-text";
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.ftoilText = tmp.obj;
    }
    // closure : updateText@23684
    // registerBind@8360
    this.registerBind(this.updateText);
  }
}

class ui.comp.tip.FTOilTip extends ui.comp.tip.TitleTip {
  var ship: ent.Ship;
  var ftoilText: ui.comp.FmtText;
  static var ref: domkit.CompFtoilTip;

  static function __constructor__(parent: ui.comp.tip.FTOilTip, _: h2d.Object) {
    // get_game@8357
    this.ship = this.get_game().me.currentShip;
    // get@532
    var inf = $Data.icon.byId.get("FTOil");
    // getTile@13707
    // __constructor__@15401
    __constructor__(this, ui.$BaseUI.current.getTile(inf.icon), inf.text, inf.desc, parent);
    this.ftoilText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ftoil-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ftoil-tip", null);
    }
    if (this.ship != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    }
    if (this.ship != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "ftoil-text";
      new dynobj@10325()["id"] = "ftoil-text";
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.ftoilText = tmp.obj;
    }
    // closure : updateText@23684
    // registerBind@8360
    this.registerBind(this.updateText);
  }

  function updateText() {
    if (this.ship != null) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.tip.FTOilTip {
  return new ui.comp.tip.FTOilTip@15473(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

