// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.$PlayerInfo extends hl.Class {
  var ref: domkit.CompPlayerInfo;

  dynamic function isSameEquippedItemKinds(b: hl.types.ArrayObj): Bool {
    if (a == null) {
    }
    if (b == null) {
    }
    if (false != false) {
      return false;
    }
    if (a.length != b.length) {
      return false;
    }
    while (a.length > 0) {
      var i = 0;
      i++;
      if (a.length <= i) {
        var ea = null;
      }
      ea = a.array[i];
      if (b.length <= i) {
        var eb = null;
      }
      eb = b.array[i];
      // getKind@6667
      // getKind@6667
      if (ea.getKind() != eb.getKind()) {
        return false;
      }
    }
    return true;
  }

  dynamic function __constructor__() {
    // get_game@8357
    this.player = this.get_game().me;
    if (this.player.storage == null) {
    } else {
      if (this.player.storage. == null) {
        this.player.storage. = this.player.storage;
      }
    }
    this.storageExchange = this.player.storage;
    // __constructor__@15824
    __constructor__(this);
  }
}

class ui.win.menu.$EquipableItem extends hl.Class {
  var ref: domkit.CompEquipableItem;

  dynamic function __constructor__(qty: st.ItemBase, isAdd: other, parent: Bool, _: h2d.Object) {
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

class ui.win.menu.$EquipmentsWidget extends hl.Class {
  var ref: domkit.CompEquipmentsWidget;

  dynamic function __constructor__(access: st.Player, parent: other, _: h2d.Object) {
    this.equipPoints = 0;
    this.player = player;
    this.access = access;
    // __constructor__@15474
    __constructor__(this, parent);
  }
}

class ui.win.menu.$LoadoutStorage extends hl.Class {
  var ref: domkit.CompLoadoutStorage;

  dynamic function __constructor__(storage: st.Player, parent: other, _: h2d.Object) {
    this.hideEmpty = true;
    this.player = player;
    // __constructor__@15881
    __constructor__(this, storage, parent);
    // closure : <none>@24465
    if (player.<none> == null) {
    } else {
      // closure : <none>@21644
    }
    // addHideFilter@15514
    this.addHideFilter(player.<none>.<none>);
  }
}

class ui.win.menu.$SelectCusto extends hl.Class {
  var ref: domkit.CompSelectCusto;

  dynamic function __constructor__(_: other) {
    if (this.onApplyCusto == null) {
      // closure : onApplyCusto@22184
      this.onApplyCusto = this.onApplyCusto;
    }
    if (this.onCustoOver == null) {
      // closure : onCustoOver@22185
      this.onCustoOver = this.onCustoOver;
    }
    if (this.onCustoOut == null) {
      // closure : onCustoOut@22186
      this.onCustoOut = this.onCustoOut;
    }
    this.current = current;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
  }
}

class ui.win.menu.$PersonaModelView extends hl.Class {
  var ref: domkit.CompPersonaModelView;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@15474
    __constructor__(this, parent);
  }
}

class ui.win.menu.$PlayerProgression extends hl.Class {
  var ref: domkit.CompPlayerProgression;

  dynamic function __constructor__(parent: st.Player, _: h2d.Object) {
    this.player = player;
    // __constructor__@8666
    __constructor__(reg3, parent);
    this.rankValue = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-progression", reg3, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-progression", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "content"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "top"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "level"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "rank-value";
    new dynobj@10325()["id"] = "rank-value";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rankValue = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "mid"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ranks"});
    // getAttributes@25966
    while (reg3.getAttributes().length > 0) {
      if (reg3.getAttributes().length <= 0) {
        var a = null;
      }
      a = reg3.getAttributes().array[0];
      0++;
      // get@532
      var inf = $Data.attribute.byId.get(a.kind);
      if (a.level == $Const.PlayerAttributeMaxLevel) {
        var isMax = true;
      }
      isMax = false;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (a.kind == null) {
      }
      // __add__@21
      // appendClasses@3805
      tmp.appendClasses("rank " + a.kind, null);
      // closure capture
      <construct0>().0 = a;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@25969
      tmp.obj.getTipContent = (_: other) -> {
        // getAttributeTip@25967
        return reg0.1.getAttributeTip(reg0.0.kind);
      };
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getTile@13707
      var __attrib = ui.$BaseUI.current.getTile(inf.icon);
      // set_src@18779
      set_src(tmp.obj, __attrib);
      // initStyle@3802
      tmp.initStyle("src", __attrib);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // appendClasses@3805
      tmp.appendClasses(null, {level: true, max: isMax});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "value"});
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = [unknown enum variant];
      alloc_array([missing expr], 3)[1] = a.exp;
      // getToLevel@18878
      alloc_array([missing expr], 3)[2] = a.getToLevel(a.level);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // appendClasses@3805
      tmp.appendClasses(null, {ico: true, max: isMax});
      // loadCache@11798
      // toTile@7803
      __attrib = get_loader().loadCache("ui/icons/PathMaxlevel.png", hxd.res.$Image).toTile();
      // set_src@18779
      set_src(tmp.obj, __attrib);
      // initStyle@3802
      tmp.initStyle("src", __attrib);
    }
    var sum = 0;
    // getAttributes@25966
    var attributes = reg3.getAttributes();
    while (attributes.length > 0) {
      if (attributes.length <= 0) {
        a = null;
      }
      a = attributes.array[0];
      0++;
      sum = sum + a.level;
    }
    // fmt@504
    // set_text@8414
  }
}

class ui.win.menu.PlayerInfo extends ui.win.menu.MenuWindow {
  var player: st.Player;
  var storageExchange: other;
  var lastKnownEquipment: hl.types.ArrayObj;
  var lastKnownSkills: hl.types.ArrayObj;
  var modelView: ui.win.menu.PersonaModelView;
  var view: h2d.Flow;
  var health: ui.comp.Icon;
  var circle: ui.comp.RadialFillIcon;
  var temperature: ui.comp.Icon;
  var radioactivity: ui.comp.Icon;
  var equipments: ui.win.menu.EquipmentsWidget;
  var storage: ui.win.menu.LoadoutStorage;
  var skills: ui.comp.SkillsEditor;
  static var ref: domkit.CompPlayerInfo;

  static function isSameEquippedItemKinds(a: hl.types.ArrayObj, b: hl.types.ArrayObj): Bool {
    if (a == null) {
    }
    if (b == null) {
    }
    if (false != false) {
      return false;
    }
    if (a.length != b.length) {
      return false;
    }
    while (a.length > 0) {
      var i = 0;
      i++;
      if (a.length <= i) {
        var ea = null;
      }
      ea = a.array[i];
      if (b.length <= i) {
        var eb = null;
      }
      eb = b.array[i];
      // getKind@6667
      // getKind@6667
      if (ea.getKind() != eb.getKind()) {
        return false;
      }
    }
    return true;
  }

  static function __constructor__(_: ui.win.menu.PlayerInfo) {
    // get_game@8357
    this.player = this.get_game().me;
    if (this.player.storage == null) {
    } else {
      if (this.player.storage. == null) {
        this.player.storage. = this.player.storage;
      }
    }
    this.storageExchange = this.player.storage;
    // __constructor__@15824
    __constructor__(this);
  }

  function init() {
    // init@15827
    this.init();
    var pstorage = this.storageExchange;
    this.view = null;
    this.health = null;
    this.circle = null;
    this.temperature = null;
    this.radioactivity = null;
    this.equipments = null;
    this.storage = null;
    this.skills = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-info", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "view";
    new dynobj@10325()["id"] = "view";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.view = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "status"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Health";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "health"});
    this.health = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    // loadCache@11798
    // toTile@7803
    alloc_array([missing expr], 2)[1] = get_loader().loadCache("ui/icons/HealthCircle.png", hxd.res.$Image).toTile();
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "circle";
    new dynobj@10325()["id"] = "circle";
    // createNew@3842
    tmp = createNew("radial-fill-icon", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), new dynobj@10325());
    this.circle = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Temperature";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "temperature"});
    this.temperature = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Radioactivity";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "radioactivity"});
    this.radioactivity = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "main"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "body"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "left"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow equipment-win"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this.player;
    alloc_array([missing expr], 2)[1] = pstorage;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("equipments-widget", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "equipments"});
    this.equipments = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow inventory-win"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "inventory"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2 header"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel points"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll equipments"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this.player;
    alloc_array([missing expr], 2)[1] = pstorage;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("loadout-storage", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "storage"});
    this.storage = tmp.obj;
    // set_small@15479
    // set_selectable@15477
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "right"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow progression-win"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.player;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("player-progression", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow assets-win"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwincontent"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.player.selfCorpo;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("corpo-assets", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow skills-win"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "skills-cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("skills-editor", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "skills"});
    this.skills = tmp.obj;
    this.storage.equipmentWidget = this.equipments;
    this.modelView = new ui.win.menu.PersonaModelView@14014(null);
    // addChildAt@8323
    this.view.addChildAt(this.modelView, 0);
    if (this.player.persona == null) {
    } else {
      if (this.player.persona. == null) {
        this.player.persona. = this.player.persona;
      }
    }
    // getPreset@20188
    this.skills.presetSetup = getPreset(this.player.persona, [unknown enum variant]);
    // closure : <none>@25892
    this.skills.onModified = this.<none>;
    // closure : <none>@25894
    this.health.getTipContent = () -> {
      return new ui.comp.tip.HealthTip@15910(null);
    };
    // closure : <none>@25895
    this.temperature.getTipContent = () -> {
      return new ui.comp.tip.TemperatureTip@17643(null);
    };
    // closure : <none>@25898
    this.radioactivity.getTipContent = () -> {
      return new ui.comp.tip.RadioactivityTip@17644(null);
    };
    // getSkillsFromItems@10489
    var uniqueSkills = getSkillsFromItems(this.equipments.equipmentPreset);
    if (this.player.persona.skillsPreset == null) {
    }
    // setup@15387
    this.skills.setup(uniqueSkills, this.player.persona.skillsPreset.array, null);
  }

  function refreshModelView() {
    // rebuild@15473
    this.modelView.rebuild();
  }

  function refreshSkills() {
    // getSkillsFromItems@10489
    var uniqueSkills = getSkillsFromItems(this.equipments.equipmentPreset);
    if (this.player.persona.skillsPreset == null) {
    }
    // setup@15387
    this.skills.setup(uniqueSkills, this.player.persona.skillsPreset.array, null);
    // get_game@8357
    // refreshSkills@13868
    this.get_game().ui.skillBar.refreshSkills();
  }

  function refreshEquipment(_: other) {
    sameKinds = if (sameKinds == null) {
      false;
    } else {
      sameKinds;
    };
    // updateCache@22154
    this.equipments.updateCache();
    if (sameKinds) {
      // refreshValues@22155
      this.equipments.refreshValues();
    } else {
      // rebuild@15473
      this.equipments.rebuild();
      // onEquipmentModified@10111
      this.player.persona.onEquipmentModified(null);
      // rebuild@15873
      this.storage.rebuild();
    }
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // getMaxHealth@10050
    // set_progress@14087
  }

  function regularUpdate(_: Float) {
    // regularUpdate@10252
    this.regularUpdate(dt);
    var persona = this.player.persona;
    if (persona.equipmentPreset == null) {
    }
    if (persona.equipmentPreset.array != this.lastKnownEquipment) {
      if (persona.equipmentPreset == null) {
      }
      // isSameEquippedItemKinds@16548
      var sameKinds = isSameEquippedItemKinds(this.lastKnownEquipment, persona.equipmentPreset.array);
      if (persona.equipmentPreset == null) {
      }
      this.lastKnownEquipment = persona.equipmentPreset.array;
      // refreshEquipment@22148
      this.refreshEquipment(sameKinds);
    }
    if (persona.skillsPreset == null) {
    }
    if (persona.skillsPreset.array != this.lastKnownSkills) {
      if (persona.skillsPreset == null) {
      }
      this.lastKnownSkills = persona.skillsPreset.array;
      // refreshSkills@22147
      this.refreshSkills();
    }
    // getAttributeFromEquipment@10142
    // set_visible@3102
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    if (null == null) {
    } else {
      // closure : <none>@25901
    }
    // getWindow@13701
    if (ui.$BaseUI.current.getWindow(ui.win.menu.$SelectCusto, null.<none>) != null) {
      if (ui.$BaseUI.current.getWindow(ui.win.menu.$SelectCusto, null.<none>) != null) {
        if (ui.$BaseUI.current.getWindow(ui.win.menu.$SelectCusto, null.<none>).parent != null) {
          ui.$BaseUI.current.getWindow(ui.win.menu.$SelectCusto, null.<none>).parent.visible(ui.$BaseUI.current.getWindow(ui.win.menu.$SelectCusto, null.<none>));
        }
      }
    }
  }
}

class ui.win.menu.PersonaModelView extends ui.comp.DynElement {
  var select: ui.win.menu.SelectCusto;
  var viewer: ui.comp.NpcSceneViewer;
  var toggle: ui.comp.Button;
  var clothes: ui.comp.CustoButton;
  var respawnButton: ui.comp.Button;
  static var ref: domkit.CompPersonaModelView;

  static function __constructor__(parent: ui.win.menu.PersonaModelView, _: h2d.Object) {
    // __constructor__@15474
    __constructor__(this, parent);
  }

  function init() {
    // init@15471
    this.init();
    // get_game@8357
    // getSkin@10112
    var custo = this.get_game().me.persona.getSkin();
    // get_game@8357
    // getCustomizedPrefabNpc@10062
    var prefab = this.get_game().me.persona.getCustomizedPrefabNpc();
    this.viewer = null;
    this.toggle = null;
    this.clothes = null;
    this.respawnButton = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("persona-model-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("persona-model-view", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = prefab;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("npc-scene-viewer", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "viewer"});
    this.viewer = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "ToggleHelmet";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "toggle";
    new dynobj@10325()["id"] = "toggle";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.toggle = tmp.obj;
    // closure : toggleHelmet@22170
    tmp.obj.onClick = this.toggleHelmet;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = Kind(custo.id);
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "clothes";
    new dynobj@10325()["id"] = "clothes";
    // createNew@3842
    tmp = createNew("custo-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.clothes = tmp.obj;
    // closure : selectCloth@22171
    tmp.obj.onClick = this.selectCloth;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "StartMenuRespawn";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "respawn-button";
    new dynobj@10325()["id"] = "respawnButton";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.respawnButton = tmp.obj;
    // closure : onRespawn@22173
    tmp.obj.onClick = this.onRespawn;
    // toggleClass@3797
    this.toggle.dom.toggleClass("on", $Main.PREFS.forceShowHelmet);
    if (this.viewer.obj != null) {
      // set_showHelmet@22174
      // get_game@8357
      if (this.get_game().me.persona.tpsObj != null) {
      }
      // set_showGear@22175
      // get_game@8357
      if (this.get_game().me.persona.tpsObj != null) {
      }
      // set_showWatch@22176
    }
    // get_game@8357
    if (this.get_game().me.persona.location.constructorIndex == 0) {
    }
    // set_visible@3102
  }

  function toggleHelmet() {
    $Main.PREFS.forceShowHelmet = !$Main.PREFS.forceShowHelmet;
    savePrefs();
    // toggleClass@3797
    this.toggle.dom.toggleClass("on", $Main.PREFS.forceShowHelmet);
    // set_showHelmet@22174
  }

  function selectCloth() {
    this.select = new ui.win.menu.SelectCusto@14015([missing expr]);
    // closure : <none>@25801
    this.select.onApplyCusto = this.<none>;
  }

  function dispose() {
    if (this.select != null) {
      if (this.select != null) {
        if (this.select.parent != null) {
          this.select.parent.visible(this.select);
        }
      }
    }
    this.select = null;
  }

  function onRespawn() {
    // get_game@8357
    var persona = this.get_game().me.persona;
    // getMaxHealth@10050
    // takeDamages@10022
    persona.takeDamages(persona.getMaxHealth());
  }
}

class ui.win.menu.SelectCusto extends ui.Window {
  var current: other;
  var curBtn: ui.comp.CustoButton;
  static var ref: domkit.CompSelectCusto;

  dynamic function onApplyCusto(_: other) {}

  dynamic function onCustoOver(_: other) {}

  dynamic function onCustoOut() {}

  static function __constructor__(current: ui.win.menu.SelectCusto, _: other) {
    if (this.onApplyCusto == null) {
      // closure : onApplyCusto@22184
      this.onApplyCusto = this.onApplyCusto;
    }
    if (this.onCustoOver == null) {
      // closure : onCustoOver@22185
      this.onCustoOver = this.onCustoOver;
    }
    if (this.onCustoOut == null) {
      // closure : onCustoOut@22186
      this.onCustoOut = this.onCustoOut;
    }
    this.current = current;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
  }

  function init() {
    // alloc_array@333
    // <none>@334
    var unlocked = <none>(alloc_array([missing expr], 0));
    while ($Data.custo.all.length > 0) {
      reg12++;
      if ($Data.custo.all.length <= 0) {
        var c = null;
      }
      c = $Data.custo.all.array[0];
      if (c.group != this.current.group) {
        continue;
      }
      // get_game@8357
      // hasCusto@11426
      if (reg1.get_game().me.progress.hasCusto(c.id)) {
        // push@64
      }
    }
    var locked = 5 - unlocked.length % 5;
    this.curBtn = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("select-custo", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("select-custo", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2 gtitle"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwincontent content"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "header"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = Kind(this.current.id);
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("custo-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "curBtn"});
    this.curBtn = tmp.obj;
    // closure : tryClose@10240
    if (reg1.tryClose == null) {
    } else {
      // closure : <none>@24324
    }
    tmp.obj.onClick = reg1.tryClose.<none>;
    if (get_isAdmin()) {
      if (this.current.group == 0) {
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        alloc_array([missing expr], 2)[1] = "Debug";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {class: "debug"});
        // closure : openDebugCusto@22183
        tmp.obj.onClick = reg1.openDebugCusto;
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "rows"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "custos"});
    while (unlocked.length > 0) {
      if (unlocked.length <= 0) {
        c = null;
      }
      c = unlocked.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = Kind(c.id);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("custo-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // set_tipText@8648
      if (c == this.current) {
      }
      // appendClasses@3805
      tmp.appendClasses(null, {current: false, notext: true});
      // closure capture
      <construct0>().0 = c;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26756
      tmp.obj.onClick = (_: other) -> {
        // applyCusto@22182
        reg0.1.applyCusto(reg0.0);
      };
      // closure capture
      <construct0>().0 = c;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26757
      tmp.obj.onOver = (_: other) -> {
        reg0.1.onCustoOver(reg0.0);
      };
      // closure : <none>@26758
      tmp.obj.onOut = this.<none>;
    }
    var i = 0;
    while (locked > i) {
      i++;
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = null;
      alloc_array([missing expr], 3)[1] = null;
      // loadCache@11798
      // toTile@7803
      alloc_array([missing expr], 3)[2] = get_loader().loadCache("ui/icons/AppearenceSelectorEmpty.png", hxd.res.$Image).toTile();
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), {class: "locked"});
    }
    if (this.current.group == 5) {
    }
    // toggleClass@3797
    this.dom.toggleClass("trail", false);
  }

  function applyCusto(_: other) {
    this.onApplyCusto(c);
    // tryClose@10240
  }

  function openDebugCusto() {
    // get_game@8357
    if (null == null) {
    } else {
      // closure : <none>@26759
    }
    // getWindow@13701
    var win = this.get_game().ui.getWindow(ui.win.debug.$DebugPersonaCusto, null.<none>);
    if (win == null) {
      win = new ui.win.debug.DebugPersonaCusto@14003();
    }
  }
}

class ui.win.menu.EquipmentsWidget extends ui.comp.DynElement {
  var equipmentPreset: hl.types.ArrayObj;
  var equipPoints: Float;
  var access: other;
  var player: st.Player;
  var textEquipPoints: ui.comp.FmtText;
  var itemViews: hl.types.ArrayObj;
  static var ref: domkit.CompEquipmentsWidget;

  static function __constructor__(player: ui.win.menu.EquipmentsWidget, access: st.Player, parent: other, _: h2d.Object) {
    this.equipPoints = 0;
    this.player = player;
    this.access = access;
    // __constructor__@15474
    __constructor__(this, parent);
  }

  function updateCache() {
    if (this.player.persona.equipmentPreset == null) {
      // alloc_array@333
      // <none>@334
      this.equipmentPreset = <none>(alloc_array([missing expr], 0));
    } else {
      if (this.player.persona.equipmentPreset == null) {
      }
      // copy@78
      this.equipmentPreset = this.player.persona.equipmentPreset.array.copy();
    }
  }

  function refreshValues() {
    if (this.itemViews.length != this.equipmentPreset.length) {
      return;
    }
    while (this.itemViews.length > 0) {
      if (this.itemViews.length <= 0) {
        var iv = null;
      }
      iv = this.itemViews.array[0];
      var i = 0;
      i++;
      if (this.equipmentPreset.length <= i) {
      }
      var item = this.equipmentPreset.array[i].<field13>();
      if (!iv.it.inf(item)) {
        // set_it@15885
        // refreshTip@8650
        iv.refreshTip();
      }
    }
  }

  function init() {
    // init@15471
    this.init();
    this.textEquipPoints = null;
    // alloc_array@333
    // <none>@334
    this.itemViews = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("equipments-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("equipments-widget", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2 header"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "textEquipPoints"});
    this.textEquipPoints = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel points"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll equipments"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist storageContent"});
    // getEquipmentPreset@22157
    while (this.getEquipmentPreset().length > 0) {
      if (this.getEquipmentPreset().length <= 0) {
        var e = null;
      }
      e = this.getEquipmentPreset().array[0];
      var i = 0;
      i++;
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = e.item;
      alloc_array([missing expr], 3)[1] = e.count;
      alloc_array([missing expr], 3)[2] = false;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("equipable-item", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), {id: "itemViews"});
      // push@64
      // closure capture
      <construct0>().0 = e.item;
      // closure capture
      <construct0>().1 = i;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@23078
      tmp.obj.onClick = (_: other) -> {
        // onUnequip@22158
        reg0.2.onUnequip(reg0.0, reg0.1);
      };
    }
    // updatePoints@22161
    this.updatePoints();
  }

  function getEquipmentPreset(): hl.types.ArrayObj {
    if (this.equipmentPreset == null) {
      // updateCache@22154
      reg1.updateCache();
    }
    // alloc_array@333
    // <none>@334
    while (this.equipmentPreset.length > 0) {
      if (this.equipmentPreset.length <= 0) {
      }
      0++;
      // getInfo@6670
      if (this.equipmentPreset.array[0].getInfo().props.flags && 1 << 3 != 0) {
        // get_game@8357
        // consumableCount@7141
      }
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function onUnequip(index: st.ItemBase, _: Int) {
    while (this.equipmentPreset.length > 0) {
      if (this.equipmentPreset.length <= 0) {
      }
      0++;
      if (this.equipmentPreset.array[0].<field13>().inf(item)) {
        break;
      }
    }
    var e = this.equipmentPreset.array[0];
    if (e == null) {
      if (this.equipmentPreset.length <= index) {
      }
      e = this.equipmentPreset.array[index];
    } else {
      // indexOf@75
      index = this.equipmentPreset.indexOf(e, null);
    }
    // remove@74
    // get_game@8357
    // playSfx@13683
    // rebuild@15473
    this.rebuild();
    // rpcUnequipItem@10192
    this.player.persona.rpcUnequipItem(e.<field13>(), index, null);
  }

  function equipItem(_: st.ItemBase) {
    if (it.<field11>(null) == null) {
    } else {
      if (it.<field11>(null). == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(it.<field11>(null)).hasNext()) {
      var k = new haxe.iterators.MapKeyValueIterator@12961(it.<field11>(null)).next().key;
      var val = new haxe.iterators.MapKeyValueIterator@12961(it.<field11>(null)).next().value;
      // indexOf@75
      var idx = st.dat.$XPTypes.requirementAttributes.indexOf(k, null);
      if (0 <= idx) {
        if (st.dat.$XPTypes.attributes.length <= idx) {
          var xpAttrib = null;
        }
        xpAttrib = st.dat.$XPTypes.attributes.array[idx];
        // getAttribute@11331
        var xp = this.player.progress.getAttribute(xpAttrib, null);
        if (xp != null) {
          // get_game@8357
          // get@532
          // popText@13743
          return;
        }
      }
    }
    // getTag@6652
    var tag = it.getTag(9, true);
    if (tag != null) {
      while (this.equipmentPreset.length > 0) {
        if (this.equipmentPreset.length <= 0) {
          it = null;
        }
        it = this.equipmentPreset.array[0];
        var i = 0;
        i++;
        // hasTag@6651
        if (it.hasTag(tag)) {
          // onUnequip@22158
          this.onUnequip(it, i);
          break;
        }
      }
    }
    var eq = it.<field15>();
    var index = this.equipmentPreset.length;
    // push@64
    // get_game@8357
    // playSfx@13683
    // rebuild@15473
    this.rebuild();
    // rpcEquipItem@10191
    this.player.persona.rpcEquipItem(it, index, null);
  }

  function replaceItem(newIt: st.ItemBase, _: st.ItemBase) {
    // indexOfItem@23079
    var index = indexOfItem(this.equipmentPreset, oldIt);
    if (index == -1) {
      // thrown@23
      throw thrown("Item not found")
    }
    if (this.equipmentPreset.length <= index) {
      // __expand@84
      this.equipmentPreset.__expand(index);
    }
    this.equipmentPreset.array[index] = newIt.<field15>();
    // rebuild@15473
    this.rebuild();
    // rpcSwapEquipItem@10193
    rpcSwapEquipItem(this.player.persona, oldIt, newIt, index, null);
  }

  function updatePoints() {
    this.equipPoints = 0;
    while (this.equipmentPreset.length > 0) {
      if (this.equipmentPreset.length <= 0) {
        var e = null;
      }
      e = this.equipmentPreset.array[0];
      0++;
      // getAttribute@10521
      this.equipPoints = this.equipPoints + e.getAttribute("PersonaEquipCost", null, null);
    }
    // fmt@504
    // getMaxEquipmentsPoints@11336
    // set_text@8414
  }

  function willReplace(_: st.ItemBase): st.ItemBase {
    // hasFlag@6655
    if (item.hasFlag(4)) {
      return null;
    }
    while (this.equipmentPreset.length > 0) {
      if (this.equipmentPreset.length <= 0) {
        var e = null;
      }
      e = this.equipmentPreset.array[0];
      0++;
      // getKind@6667
      // getKind@6667
      if (item.getKind() == e.getKind()) {
        return e.<field13>();
      }
    }
    return null;
  }
}

class ui.win.menu.LoadoutStorage extends ui.comp.Storage {
  var equipmentWidget: ui.win.menu.EquipmentsWidget;
  var player: st.Player;
  static var ref: domkit.CompLoadoutStorage;

  static function __constructor__(player: ui.win.menu.LoadoutStorage, storage: st.Player, parent: other, _: h2d.Object) {
    this.hideEmpty = true;
    this.player = player;
    // __constructor__@15881
    __constructor__(this, storage, parent);
    // closure : <none>@24465
    if (player.<none> == null) {
    } else {
      // closure : <none>@21644
    }
    // addHideFilter@15514
    this.addHideFilter(player.<none>.<none>);
  }

  function init() {
    // init@15874
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("loadout-storage", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("loadout-storage", null);
    }
    // closure : <none>@24466
    if (this.<none> == null) {
    } else {
      // closure : <none>@22847
    }
    this.onSelect = this.<none>.<none>;
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var it = _tmp_it;
    if ([missing expr].props.flags && 1 << 3 != 0) {
    }
    return new ui.win.menu.EquipableItem@14921(it.it, null, true, null);
  }
}

class ui.win.menu.PlayerProgression extends ui.comp.Element {
  var player: st.Player;
  var rankValue: ui.comp.FmtText;
  static var ref: domkit.CompPlayerProgression;

  static function __constructor__(player: ui.win.menu.PlayerProgression, parent: st.Player, _: h2d.Object) {
    this.player = player;
    // __constructor__@8666
    __constructor__(reg3, parent);
    this.rankValue = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-progression", reg3, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-progression", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "content"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "top"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "level"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "rank-value";
    new dynobj@10325()["id"] = "rank-value";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rankValue = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "mid"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ranks"});
    // getAttributes@25966
    while (reg3.getAttributes().length > 0) {
      if (reg3.getAttributes().length <= 0) {
        var a = null;
      }
      a = reg3.getAttributes().array[0];
      0++;
      // get@532
      var inf = $Data.attribute.byId.get(a.kind);
      if (a.level == $Const.PlayerAttributeMaxLevel) {
        var isMax = true;
      }
      isMax = false;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (a.kind == null) {
      }
      // __add__@21
      // appendClasses@3805
      tmp.appendClasses("rank " + a.kind, null);
      // closure capture
      <construct0>().0 = a;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@25969
      tmp.obj.getTipContent = (_: other) -> {
        // getAttributeTip@25967
        return reg0.1.getAttributeTip(reg0.0.kind);
      };
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getTile@13707
      var __attrib = ui.$BaseUI.current.getTile(inf.icon);
      // set_src@18779
      set_src(tmp.obj, __attrib);
      // initStyle@3802
      tmp.initStyle("src", __attrib);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // appendClasses@3805
      tmp.appendClasses(null, {level: true, max: isMax});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "value"});
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = [unknown enum variant];
      alloc_array([missing expr], 3)[1] = a.exp;
      // getToLevel@18878
      alloc_array([missing expr], 3)[2] = a.getToLevel(a.level);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // appendClasses@3805
      tmp.appendClasses(null, {ico: true, max: isMax});
      // loadCache@11798
      // toTile@7803
      __attrib = get_loader().loadCache("ui/icons/PathMaxlevel.png", hxd.res.$Image).toTile();
      // set_src@18779
      set_src(tmp.obj, __attrib);
      // initStyle@3802
      tmp.initStyle("src", __attrib);
    }
    var sum = 0;
    // getAttributes@25966
    var attributes = reg3.getAttributes();
    while (attributes.length > 0) {
      if (attributes.length <= 0) {
        a = null;
      }
      a = attributes.array[0];
      0++;
      sum = sum + a.level;
    }
    // fmt@504
    // set_text@8414
  }

  function getAttributes(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while ($Data.attribute.all.length > 0) {
      reg10++;
      if ($Data.attribute.all.length <= 0) {
        var a = null;
      }
      a = $Data.attribute.all.array[0];
      if (a.group == 12) {
        // getAttribute@11331
        // push@64
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function getAttributeTip(_: <none>): h2d.Object {
    // get@532
    var inf = $Data.attribute.byId.get(a);
    var tip = new ui.comp.tip.TitleTip@2945(null, inf.name, inf.props.desc, null);
    var tmp = tip.dom;
    return tip;
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.EquipableItem {
  return new ui.win.menu.EquipableItem@14921(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // onUnequip@22158
  reg0.2.onUnequip(reg0.0, reg0.1);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.EquipmentsWidget {
  return new ui.win.menu.EquipmentsWidget@14018(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(i: st.Player, _: st.ItemAmount): Bool {
  // canEquip@10138
  return !i.persona.canEquip(reg1.it);
}

static function <none>(it: ui.win.menu.LoadoutStorage, _: st.ItemAmount) {
  if (it.equipmentWidget == null) {
    return;
  }
  // willReplace@22162
  var replacedItem = it.equipmentWidget.willReplace(reg1.it);
  if (replacedItem != null) {
    // getMaxEquipmentsPoints@11336
    // transition@8364
    it.equipmentWidget.transition("error");
    return;
    // replaceItem@22160
    it.equipmentWidget.replaceItem(replacedItem, reg1.it);
  } else {
    // getMaxEquipmentsPoints@11336
    // transition@8364
    it.equipmentWidget.transition("error");
    return;
    // equipItem@22159
    it.equipmentWidget.equipItem(reg1.it);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.LoadoutStorage {
  return new ui.win.menu.LoadoutStorage@14019(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(b: ui.win.menu.PersonaModelView, _: Bool) {
  if (reg1) {
    // rebuild@15473
    b.rebuild();
  }
}

static function <none>(c: ui.win.menu.PersonaModelView, _: other) {
  // get_game@8357
  // closure : <none>@25802
  // setCusto@10185
  c.get_game().me.persona.setCusto(reg1.id, c.<none>);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PersonaModelView {
  return new ui.win.menu.PersonaModelView@14014(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(accepted: ui.win.menu.PlayerInfo, _: Bool) {
  if (!reg1) {
    // refreshSkills@22147
    accepted.refreshSkills();
  }
}

static function <none>(_: ui.win.menu.PlayerInfo) {
  // get_game@8357
  // refreshSkills@13868
  reg0.get_game().ui.skillBar.refreshSkills();
  // closure : <none>@25893
  // rpcSetSkills@10194
  reg0.player.persona.rpcSetSkills(reg0.skills.presetSetup, reg0.<none>);
}

static function <none>(): h2d.Object {
  return new ui.comp.tip.HealthTip@15910(null);
}

static function <none>(): h2d.Object {
  return new ui.comp.tip.TemperatureTip@17643(null);
}

static function <none>(): h2d.Object {
  return new ui.comp.tip.RadioactivityTip@17644(null);
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: other): h2d.Object {
  // getAttributeTip@25967
  return reg0.1.getAttributeTip(reg0.0.kind);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PlayerProgression {
  return new ui.win.menu.PlayerProgression@17717(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // applyCusto@22182
  reg0.1.applyCusto(reg0.0);
}

static function <none>(_: other) {
  reg0.1.onCustoOver(reg0.0);
}

static function <none>(_: ui.win.menu.SelectCusto) {
  reg0.onCustoOut();
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

