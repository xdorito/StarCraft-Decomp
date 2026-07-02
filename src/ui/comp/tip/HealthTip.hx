// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.tip.$HealthTip extends hl.Class {
  var ref: domkit.CompHealthTip;

  dynamic function __constructor__(_: h2d.Object) {
    // get_game@8357
    this.persona = this.get_game().me.persona;
    // get@532
    var inf = $Data.icon.byId.get("Health");
    // getTile@13707
    // __constructor__@15401
    __constructor__(this, ui.$BaseUI.current.getTile(inf.icon), inf.text, inf.desc, parent);
    this.healthText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("health-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("health-tip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "health-text";
    new dynobj@10325()["id"] = "health-text";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.healthText = tmp.obj;
    // closure : updateText@24268
    // registerBind@8360
    this.registerBind(this.updateText);
  }
}

class ui.comp.tip.HealthTip extends ui.comp.tip.TitleTip {
  var persona: ent.Persona;
  var healthText: ui.comp.FmtText;
  static var ref: domkit.CompHealthTip;

  static function __constructor__(parent: ui.comp.tip.HealthTip, _: h2d.Object) {
    // get_game@8357
    this.persona = this.get_game().me.persona;
    // get@532
    var inf = $Data.icon.byId.get("Health");
    // getTile@13707
    // __constructor__@15401
    __constructor__(this, ui.$BaseUI.current.getTile(inf.icon), inf.text, inf.desc, parent);
    this.healthText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("health-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("health-tip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "health-text";
    new dynobj@10325()["id"] = "health-text";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.healthText = tmp.obj;
    // closure : updateText@24268
    // registerBind@8360
    this.registerBind(this.updateText);
  }

  function updateText() {
    // getMaxHealth@10050
    var maxHealth = this.persona.getMaxHealth();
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

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.tip.HealthTip {
  return new ui.comp.tip.HealthTip@15910(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

