// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$PowerTransmitterView extends hl.Class {
  var ref: domkit.CompPowerTransmitterView;

  dynamic function __constructor__(_: ent.b.PowerTransmitter) {
    // __constructor__@19740
    __constructor__(this, t);
  }
}

class ui.win.b.$SelectTransmitter extends hl.Class {
  var ref: domkit.CompSelectTransmitter;

  dynamic function __constructor__(_: ent.b.PowerTransmitter) {
    if (this.onSelectItem == null) {
      // closure : onSelectItem@26065
      this.onSelectItem = this.onSelectItem;
    }
    this.source = source;
    // __constructor__@10257
    __constructor__(this);
    // addClass@3794
    this.dom.addClass("select-window");
    // set_enableClose@10232
    // set_enableModal@10234
  }
}

class ui.win.b.$TransmitterList extends hl.Class {
  var ref: domkit.CompTransmitterList;

  dynamic function __constructor__(parent: hl.types.ArrayObj, _: h2d.Object) {
    // __constructor__@15518
    __constructor__(this, items, parent);
    // get@532
    // closure : <none>@27484
    if ((_: ent.b.PowerTransmitter) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@27485
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.icon.byId.get("Destination_All"), (_: ent.b.PowerTransmitter) -> {
      return true;
    }.<none>);
    // rebuild@15483
    this.rebuild();
  }

  dynamic function getCategoryOrder(): Int {
    if (cat.id != null) {
      if (cat.id.length == 15) {
        // string_compare@2484
      }
    }
    if (string_compare(cat.id.bytes, "Destination_All", cat.id.length) != 0) {
      if (cat.id != null) {
        if (cat.id.length == 22) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cat.id.bytes, "Destination_CorpoBases", cat.id.length) != 0) {
      if (cat.id != null) {
        if (cat.id.length == 20) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cat.id.bytes, "Destination_OwnBases", cat.id.length) != 0) {
      if (cat.id != null) {
        if (cat.id.length == 20) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cat.id.bytes, "Destination_Stations", cat.id.length) != 0) {
      return 0;
      return 0;
      return 2;
      return 1;
    }
    return 3;
  }
}

class ui.win.b.PowerTransmitterView extends ui.win.b.BuildingWindow {
  var targetNetwork: st.base.SpaceBaseNetworks;
  var energyConsumption: ui.comp.FmtText;
  var flux: ui.comp.Select;
  var powerVal: ui.comp.Number;
  static var ref: domkit.CompPowerTransmitterView;

  static function __constructor__(t: ui.win.b.PowerTransmitterView, _: ent.b.PowerTransmitter) {
    // __constructor__@19740
    __constructor__(this, t);
  }

  function get_transmitter(): ent.b.PowerTransmitter {
    return this.building;
  }

  function get_target(): ent.b.PowerTransmitter {
    return this.building.target;
  }

  function init() {
    // init@19741
    this.init();
    this.energyConsumption = null;
    this.flux = null;
    this.powerVal = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("power-transmitter-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("power-transmitter-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup target"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "select big"});
    // closure : selectTarget@26017
    tmp.obj.onClick = this.selectTarget;
    if (this.building.target == null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    if (this.building.target != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // check@14
      if (ent.$SpaceBase.check(this.building.target.parentState)) {
      }
      // getName@17154
      // set_text@8414
    }
    if (this.building.target != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Close";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : clearTarget@26018
      tmp.obj.onClick = this.clearTarget;
    }
    if (this.building.target != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "info"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "row"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "value";
      new dynobj@10325()["id"] = "energyConsumption";
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.energyConsumption = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "config"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "flux"});
      this.flux = tmp.obj;
      // closure : <none>@26063
      tmp.obj.onChange = this.<none>;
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
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "powerVal"});
      this.powerVal = tmp.obj;
      // getAttribute@5722
      // getAttribute@5722
      if (this.building.getAttribute("EnergyTransferCapacity") > this.building.target.getAttribute("EnergyTransferCapacity")) {
      }
      // set_maxValue@19670
      // closure : onPowerChange@26019
      tmp.obj.onChange = this.onPowerChange;
    }
    if (this.building.target != null) {
      if (this.building.isImport) {
      }
      // set_index@18921
      // set_value@19660
      if (this.building.isImport) {
      }
      this.targetNetwork = new st.base.SpaceBaseNetworks@3511(null);
      // bake@17371
      this.targetNetwork.bake();
      // check@14
      if (ent.$SpaceBase.check(this.building.parentState)) {
      }
      // bake@17371
      null.spaceBaseNetworks.bake();
    }
  }

  function regularUpdate(_: Float) {
    // regularUpdate@10252
    this.regularUpdate(dt);
    if (this.building.target != null) {
      if (this.targetNetwork != null) {
        // getEnergyConsumption@17379
        var cons = this.targetNetwork.getEnergyConsumption(null);
        // getEnergyProduction@17380
        var prod = this.targetNetwork.getEnergyProduction(null);
        // itos@24
        // __alloc__@16
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // set_text@8414
      }
    }
  }

  function selectTarget() {
    if (this.building.target != null) {
      return;
    }
    var win = new ui.win.b.SelectTransmitter@17836(this.building);
    // closure : <none>@26068
    win.onSelectItem = this.<none>;
  }

  function clearTarget() {
    // closure : <none>@26070
    // clearTarget@26051
    this.building.clearTarget(this.<none>);
  }

  function onPowerChange() {
    if (this.powerVal.value == this.building.amount) {
      return;
    }
    // closure : <none>@26071
    // setAmount@26053
    this.building.setAmount(this.powerVal.value, this.<none>);
  }

  function onFluxChange(_: Int) {
    if (v != 0) {
    }
    // closure : <none>@26072
    // setFlux@26052
    this.building.setFlux(false, this.<none>);
  }
}

class ui.win.b.SelectTransmitter extends ui.Window {
  var source: ent.b.PowerTransmitter;
  static var ref: domkit.CompSelectTransmitter;

  dynamic function onSelectItem(_: ent.b.PowerTransmitter) {}

  static function __constructor__(source: ui.win.b.SelectTransmitter, _: ent.b.PowerTransmitter) {
    if (this.onSelectItem == null) {
      // closure : onSelectItem@26065
      this.onSelectItem = this.onSelectItem;
    }
    this.source = source;
    // __constructor__@10257
    __constructor__(this);
    // addClass@3794
    this.dom.addClass("select-window");
    // set_enableClose@10232
    // set_enableModal@10234
  }

  function init() {
    // init@10236
    reg1.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("select-transmitter", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("select-transmitter", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1 gtitle"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    var items = <none>(alloc_array([missing expr], 0));
    // get_game@8357
    // getBases@6909
    while (reg1.get_game().me.getBases(null).length > 0) {
      if (reg1.get_game().me.getBases(null).length <= 0) {
        var b = null;
      }
      b = reg1.get_game().me.getBases(null).array[0];
      0++;
      if (b.buildings == null) {
      }
      while (b.buildings.array.length > 0) {
        reg27++;
        if (b.buildings.array.length <= 0) {
          var bb = null;
        }
        bb = b.buildings.array.array[0];
        // check@14
        if (ent.b.$PowerTransmitter.check(bb)) {
          var t = bb;
        }
        t = null;
        // get_game@8357
        // isValidTarget@26029
        if (this.source.isValidTarget(t, reg1.get_game().me)) {
          // push@64
        }
      }
    }
    var list = new ui.win.b.TransmitterList@18841(items, null);
    // set_selectable@15477
    // closure : <none>@26816
    if (this.<none> == null) {
    } else {
      // closure : <none>@26817
    }
    list.onSelect = this.<none>.<none>;
    this.dom.contentRoot.x(list);
  }
}

static function <none>(v: ui.win.b.PowerTransmitterView, _: Int) {
  // onFluxChange@26020
  v.onFluxChange(reg1);
}

static function <none>(b: ui.win.b.PowerTransmitterView, _: Bool) {
  if (reg1) {
    // rebuild@10243
    b.rebuild();
  }
}

static function <none>(d: ui.win.b.PowerTransmitterView, _: ent.b.PowerTransmitter) {
  // closure : <none>@26069
  // setTarget@26050
  d.building.setTarget(reg1, d.<none>);
}

static function <none>(b: ui.win.b.PowerTransmitterView, _: Bool) {
  if (reg1) {
    // rebuild@10243
    b.rebuild();
  }
}

static function <none>(b: ui.win.b.PowerTransmitterView, _: Bool) {
  if (reg1) {
    // rebuild@10243
    b.rebuild();
  }
}

static function <none>(b: ui.win.b.PowerTransmitterView, _: Bool) {
  if (reg1) {
    // rebuild@10243
    b.rebuild();
  }
}

static function <none>(item: ui.win.b.SelectTransmitter, _: ent.b.PowerTransmitter) {
  if (item != null) {
    if (item.parent != null) {
      item.parent.visible(item);
    }
  }
  item.onSelectItem(reg1);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(_: ent.b.PowerTransmitter): Bool {
  return true;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(item: other, _: ent.b.PowerTransmitter): Bool {
  // getCategory@26809
  if (item.0.id == item.1.getCategory(reg1).id) {
  }
  return false;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.TransmitterList {
  return new ui.win.b.TransmitterList@18841(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

