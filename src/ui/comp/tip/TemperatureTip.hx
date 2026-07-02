// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.tip.$TemperatureTip extends hl.Class {
  var ref: domkit.CompTemperatureTip;

  dynamic function __constructor__(_: h2d.Object) {
    // get_game@8357
    var persona = this.get_game().me.persona;
    // get@532
    var inf = $Data.icon.byId.get("Temperature");
    // getTile@13707
    // __constructor__@15401
    __constructor__(this, ui.$BaseUI.current.getTile(inf.icon), inf.text, inf.desc, parent);
    // alloc_array@333
    // <none>@334
    var attribs = <none>(alloc_array([missing expr], 0));
    // getAttributeFromEquipment@10142
    var heatProtec = persona.getAttributeFromEquipment("HeatProtection");
    if (heatProtec != 0) {
      // push@64
    }
    // getAttributeFromEquipment@10142
    var coldProtec = persona.getAttributeFromEquipment("ColdProtection");
    if (coldProtec != 0) {
      // push@64
    }
    this.temperatureRange = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("temperature-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("temperature-tip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "temperature-range";
    new dynobj@10325()["id"] = "temperature-range";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.temperatureRange = tmp.obj;
    if (attribs.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "attribs glist"});
      while (attribs.length > 0) {
        if (attribs.length <= 0) {
          var a = null;
        }
        a = attribs.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = a.kind;
        alloc_array([missing expr], 2)[1] = a.value;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      }
    }
    var min = $Const.PersonaBaseColdProtection;
    var max = $Const.PersonaBaseHeatProtection;
    if (persona.equipmentPreset == null) {
    }
    while (persona.equipmentPreset.array.length > 0) {
      reg41++;
      if (persona.equipmentPreset.array.length <= 0) {
        var e = null;
      }
      e = persona.equipmentPreset.array.array[0];
      // getAttribute@10521
      min = min - e.getAttribute("ColdProtection", null, null);
      // getAttribute@10521
      max = max + e.getAttribute("HeatProtection", null, null);
    }
    // convertTemperature@20781
    // math_round@16697
    min = math_round(convertTemperature(min));
    // convertTemperature@20781
    // math_round@16697
    max = math_round(convertTemperature(max));
    // set_text@8414
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.tip.TemperatureTip {
  return new ui.comp.tip.TemperatureTip@17643(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

