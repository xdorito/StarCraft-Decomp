// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$FarmView extends hl.Class {
  var ref: domkit.CompFarmView;

  dynamic function __constructor__(_: ent.Element) {
    // __constructor__@19740
    __constructor__(this, el.parentState);
  }
}

class ui.win.b.$FarmConfig extends hl.Class {
  var ref: domkit.CompFarmConfig;

  dynamic function __constructor__(_: ent.Element) {
    // __constructor__@23256
    __constructor__(this, el);
  }
}

class ui.win.b.$SupplementsStorageAccess extends hl.Class {

  dynamic function __constructor__(inputConfig: st.Storage, outputConfig: other, _: other) {
    // __constructor__@19628
    __constructor__(this, s, inputConfig, outputConfig);
    // alloc_array@333
    // <none>@334
    this.items = <none>(alloc_array([missing expr], 0));
    while ($Data.item.all.length > 0) {
      reg13++;
      if ($Data.item.all.length <= 0) {
        var i = null;
      }
      i = $Data.item.all.array[0];
      // _hasTag@20645
      if (_hasTag(i, "FarmSupplement")) {
        // push@64
      }
    }
  }
}

class ui.win.b.$SupplementsStorage extends hl.Class {
  var ref: domkit.CompSupplementsStorage;

  dynamic function __constructor__(s: ent.b.Farm, zoneId: ui.win.b.SupplementsStorageAccess, parent: other, _: h2d.Object) {
    this.farm = farm;
    this.zoneId = zoneId;
    if (s == null) {
    } else {
      if (s. == null) {
        s. = s;
      }
    }
    // __constructor__@15881
    __constructor__(this, s, parent);
    if (zoneId != null) {
      // closure capture
      <construct0>().0 = farm;
      // closure capture
      <construct0>().1 = zoneId;
      // closure : <none>@27392
      if ((i: other, _: st.ItemAmount) -> {
        if (i.0.zones.array.length <= i.1) {
        }
        if (i.0.zones.array.array[i.1] != null) {
          // hasSupplement@21932
        }
        if (!null != null) {
        }
        if (!null) {
        }
        return false;
      } == null) {
      } else {
        // closure : <none>@21644
      }
      // addHideFilter@15514
      this.addHideFilter((i: other, _: st.ItemAmount) -> {
        if (i.0.zones.array.length <= i.1) {
        }
        if (i.0.zones.array.array[i.1] != null) {
          // hasSupplement@21932
        }
        if (!null != null) {
        }
        if (!null) {
        }
        return false;
      }.<none>);
    }
  }
}

class ui.win.b.$ZoneConfig extends hl.Class {
  var ref: domkit.CompZoneConfig;

  dynamic function __constructor__(id: ent.Element, _: Int) {
    this.zoneId = id;
    // __constructor__@23256
    __constructor__(this, el);
  }
}

class ui.win.b.$LiquidStorageAccess extends hl.Class {

  dynamic function __constructor__(_: ent.SpaceBase) {
    // __constructor__@19628
    __constructor__(this, null, null, null);
    this.spaceBase = sb;
  }
}

class ui.win.b.FarmView extends ui.win.b.BuildingWindow {
  static var ref: domkit.CompFarmView;

  static function __constructor__(el: ui.win.b.FarmView, _: ent.Element) {
    // __constructor__@19740
    __constructor__(this, el.parentState);
  }

  function get_farm(): ent.b.Farm {
    return this.building;
  }

  function init() {
    // init@19741
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("farm-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("farm-view", null);
    }
  }
}

class ui.win.b.FarmConfig extends ui.win.b.FarmView {
  var temperature: ui.comp.Select;
  var light: ui.comp.Select;
  var suppCap: ui.comp.FmtText;
  static var ref: domkit.CompFarmConfig;

  static function __constructor__(el: ui.win.b.FarmConfig, _: ent.Element) {
    // __constructor__@23256
    __constructor__(this, el);
  }

  function init() {
    // init@23258
    this.init();
    var tempTexts = $Texts.building_farm_temperature;
    var lightTexts = $Texts.building_farm_light;
    // getStorageConfig@21831
    var conf = this.building.getStorageConfig();
    if (conf.length <= 0) {
    }
    if (conf.length <= 0) {
    }
    if (conf.length <= 0) {
    }
    this.temperature = null;
    this.light = null;
    this.suppCap = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("farm-config", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("farm-config", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "settings"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "temperature"});
    this.temperature = tmp.obj;
    // closure : <none>@23268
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
    tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "light"});
    this.light = tmp.obj;
    // closure : <none>@23269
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "supplements"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "suppCap"});
    this.suppCap = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unit"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glist"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this.building;
    alloc_array([missing expr], 2)[1] = new ui.win.b.SupplementsStorageAccess@15019(conf.array[0].s, conf.array[0].allowInput, conf.array[0].allowOutput);
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("supplements-storage", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // set_small@15479
    // set_index@18921
    // set_index@18921
  }

  function update(_: Float) {
    // update@19743
    this.update(dt);
    if (this.building != null) {
    }
    if (null != null) {
    }
    var working = if (null) {
      true;
    } else {
      false;
    };
    // set_enable@8663
    // set_enable@8663
    if (this.temperature.index != this.building.tempSetting) {
      // set_index@18921
    }
    if (this.light.index != this.building.lightSetting) {
      // set_index@18921
    }
    if (this.building.storage == null) {
    } else {
      if (this.building.storage. == null) {
        this.building.storage. = this.building.storage;
      }
    }
    // formatStorageCapacity@20778
    // set_text@8414
  }
}

class ui.win.b.SupplementsStorageAccess extends logic.StoragePlayerAccess {
  var items: hl.types.ArrayObj;

  static function __constructor__(s: ui.win.b.SupplementsStorageAccess, inputConfig: st.Storage, outputConfig: other, _: other) {
    // __constructor__@19628
    __constructor__(this, s, inputConfig, outputConfig);
    // alloc_array@333
    // <none>@334
    this.items = <none>(alloc_array([missing expr], 0));
    while ($Data.item.all.length > 0) {
      reg13++;
      if ($Data.item.all.length <= 0) {
        var i = null;
      }
      i = $Data.item.all.array[0];
      // _hasTag@20645
      if (_hasTag(i, "FarmSupplement")) {
        // push@64
      }
    }
  }

  function getContent(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var content = <none>(alloc_array([missing expr], 0));
    while (this.items.length > 0) {
      if (this.items.length <= 0) {
        var i = null;
      }
      i = this.items.array[0];
      0++;
      if (i == null) {
      }
      // getCache@17608
      // consumableCount@19626
      var count = this.consumableCount(getCache(i));
      if (count == 0) {
        // isItemKnown@11356
        if (!$Game._inst.me.progress.isItemKnown(i)) {
          continue;
        }
      }
      if (i == null) {
      }
      // push@64
    }
    return content;
  }
}

class ui.win.b.SupplementsStorage extends ui.comp.Storage {
  var farm: ent.b.Farm;
  var zoneId: other;
  static var ref: domkit.CompSupplementsStorage;

  static function __constructor__(farm: ui.win.b.SupplementsStorage, s: ent.b.Farm, zoneId: ui.win.b.SupplementsStorageAccess, parent: other, _: h2d.Object) {
    this.farm = farm;
    this.zoneId = zoneId;
    if (s == null) {
    } else {
      if (s. == null) {
        s. = s;
      }
    }
    // __constructor__@15881
    __constructor__(this, s, parent);
    if (zoneId != null) {
      // closure capture
      <construct0>().0 = farm;
      // closure capture
      <construct0>().1 = zoneId;
      // closure : <none>@27392
      if ((i: other, _: st.ItemAmount) -> {
        if (i.0.zones.array.length <= i.1) {
        }
        if (i.0.zones.array.array[i.1] != null) {
          // hasSupplement@21932
        }
        if (!null != null) {
        }
        if (!null) {
        }
        return false;
      } == null) {
      } else {
        // closure : <none>@21644
      }
      // addHideFilter@15514
      this.addHideFilter((i: other, _: st.ItemAmount) -> {
        if (i.0.zones.array.length <= i.1) {
        }
        if (i.0.zones.array.array[i.1] != null) {
          // hasSupplement@21932
        }
        if (!null != null) {
        }
        if (!null) {
        }
        return false;
      }.<none>);
    }
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var it = _tmp_it;
    var item = null;
    item = null;
    var tmp = null;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = it.it;
    alloc_array([missing expr], 2)[1] = it.count;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("modifiable-item", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "item"});
    item = tmp.obj;
    if (this.zoneId != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Close";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "remove"});
      // closure capture
      <construct0>().0 = it;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@27393
      tmp.obj.onClick = (_: other) -> {
        // removeSupplement@23271
        reg0.1.removeSupplement(reg0.0.it);
      };
    }
    var comp = tmp.obj;
    // closure capture
    <construct0>().0 = it;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@27394
    item.canSetValue = (val: other, _: Int) -> {
      // canTransfer@21832
      return val.1.farm.canTransfer(val.0.it, val.0.count - reg1);
    };
    // closure capture
    <construct0>().0 = it;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@27395
    item.setValue = (val: other, prev: Int, _: Int) -> {
      // transfer@21833
      val.1.farm.transfer(val.0.it, reg2 - prev);
      // rebuild@15873
      val.1.rebuild();
    };
    return comp;
  }

  function removeSupplement(_: st.ItemBase) {
    // closure : <none>@27396
    // removeSupplement@21894
    this.farm.removeSupplement(this.zoneId, sup, this.<none>);
  }

  function init() {
    // init@15874
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("supplements-storage", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("supplements-storage", null);
    }
  }
}

class ui.win.b.ZoneConfig extends ui.win.b.FarmView {
  var zoneId: Int;
  var liquidChoice: ui.comp.ItemView;
  static var ref: domkit.CompZoneConfig;

  static function __constructor__(el: ui.win.b.ZoneConfig, id: ent.Element, _: Int) {
    this.zoneId = id;
    // __constructor__@23256
    __constructor__(this, el);
  }

  function get_zone(): ent.b.PlotZone {
    if (this.building.zones.array.length <= this.zoneId) {
    }
    return this.building.zones.array.array[this.zoneId];
  }

  function init() {
    this.showPowerInfo = false;
    this.showBaseRecap = false;
    // init@23258
    this.init();
    // getStorageConfig@21831
    var conf = this.building.getStorageConfig();
    if (conf.length <= 0) {
    }
    if (conf.length <= 0) {
    }
    if (conf.length <= 0) {
    }
    if (this.building.zones.array.length <= this.zoneId) {
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    var supCountText = this.building.zones.array.array[this.zoneId].supplements.array.length + "/" + $Const.FarmZoneSupplementCount;
    if (this.building.zones.array.length <= this.zoneId) {
    }
    var remaining = if ($Const.FarmZoneSupplementCount - this.building.zones.array.array[this.zoneId].supplements.array.length > 0) {
      true;
    } else {
      false;
    };
    this.liquidChoice = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("zone-config", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("zone-config", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "set-liquid"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup liquid"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "big"});
    // get_game@8357
    // allowConfig@5712
    var __attrib = this.building.allowConfig(this.get_game().me);
    // initStyle@3802
    tmp.initStyle("enable", __attrib);
    // closure : openSelectLiquid@27620
    tmp.obj.onClick = this.openSelectLiquid;
    if (this.building.zones.array.length <= this.zoneId) {
    }
    if (this.building.zones.array.array[this.zoneId].liquid != null) {
    } else {
      if ("EmptyLiquid" == null) {
      } else {
        // getCache@17608
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = getCache("EmptyLiquid");
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "liquidChoice"});
    this.liquidChoice = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sup-count"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glist supplements"});
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = this.building;
    alloc_array([missing expr], 3)[1] = new ui.win.b.SupplementsStorageAccess@15019(conf.array[0].s, conf.array[0].allowInput, conf.array[0].allowOutput);
    alloc_array([missing expr], 3)[2] = this.zoneId;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("supplements-storage", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
    // set_small@15479
    if (remaining) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = null;
      alloc_array([missing expr], 2)[1] = $Texts.building_farm_filter_supplement;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {class: "filter"});
      // get_game@8357
      // allowConfig@5712
      __attrib = this.building.allowConfig(this.get_game().me);
      // initStyle@3802
      tmp.initStyle("enable", __attrib);
      // closure : openSelectSupplement@27622
      tmp.obj.onClick = this.openSelectSupplement;
    }
  }

  function getSubtitle(): <none> {
    return $Texts.building_farm_zone({id: this.zoneId + 1});
  }

  function update(_: Float) {
    // update@19743
    this.update(dt);
    if (this.building.zones.array.length <= this.zoneId) {
    }
    if (this.building.zones.array.array[this.zoneId].liquid != null) {
      // check@14
      if (ent.$SpaceBase.check(this.building.parentState)) {
      }
      if (this.building.zones.array.length <= this.zoneId) {
      }
      // getKind@6667
      // getAvailableFluidQuantity@17183
      // set_count@15889
      // check@14
      if (ent.$SpaceBase.check(this.building.parentState)) {
      }
      if (this.building.zones.array.length <= this.zoneId) {
      }
      // getKind@6667
      // getTotalFluidCapacity@17185
      // set_max@15891
    }
  }

  function openSelectLiquid() {
    // closure : setLiquid@27621
    new dynobj@10325()["title"] = $Texts.building_select_liquid;
    if ([missing expr]) {
    }
    if (new ui.win.b.LiquidStorageAccess@19797(null) == null) {
    } else {
      if (new ui.win.b.LiquidStorageAccess@19797(null). == null) {
      }
    }
    new dynobj@10325()["access"] = new ui.win.b.LiquidStorageAccess@19797(null);
    // closure : <none>@27627
    new dynobj@10325()["filter"] = this.<none>;
    // closure : <none>@27628
    new dynobj@10325()["customCountText"] = this.<none>;
  }

  function setLiquid(_: st.ItemBase) {
    // closure capture
    <construct0>().0 = liquid;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@27629
    // setLiquid@21892
    this.building.setLiquid(this.zoneId, liquid, (b: other, _: Bool) -> {
      if (reg1) {
        // rebuild@10243
        b.1.rebuild();
        // setLiquidVisuals@21851
        b.1.building.setLiquidVisuals(b.1.zoneId, b.0);
      }
    });
  }

  function openSelectSupplement() {
    // getStorageConfig@21831
    var conf = this.building.getStorageConfig();
    // closure : setSupplement@27623
    new dynobj@10325()["title"] = $Texts.building_farm_filter_supplement;
    if (conf.length <= 0) {
    }
    if (conf.length <= 0) {
    }
    if (conf.length <= 0) {
    }
    if (new ui.win.b.SupplementsStorageAccess@15019(conf.array[0].s, conf.array[0].allowInput, conf.array[0].allowOutput) == null) {
    } else {
      if (new ui.win.b.SupplementsStorageAccess@15019(conf.array[0].s, conf.array[0].allowInput, conf.array[0].allowOutput). == null) {
      }
    }
    new dynobj@10325()["access"] = new ui.win.b.SupplementsStorageAccess@15019(conf.array[0].s, conf.array[0].allowInput, conf.array[0].allowOutput);
    // closure : <none>@27630
    new dynobj@10325()["filter"] = this.<none>;
    new dynobj@10325()["hideEmpty"] = false;
  }

  function setSupplement(_: st.ItemBase) {
    // closure : <none>@27631
    // setSupplement@21893
    this.building.setSupplement(this.zoneId, sup, this.<none>);
  }
}

class ui.win.b.LiquidStorageAccess extends logic.StoragePlayerAccess {
  var spaceBase: ent.SpaceBase;

  static function __constructor__(sb: ui.win.b.LiquidStorageAccess, _: ent.SpaceBase) {
    // __constructor__@19628
    __constructor__(this, null, null, null);
    this.spaceBase = sb;
  }

  function getContent(): hl.types.ArrayObj {
    var fluids = _hx_new();
    // closure : <none>@42649
    if ((c: ent.b.Cistern) -> {
      if (c.tank.content != 0) {
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@20152
    }
    // getBuildings@17164
    var cisterns = this.spaceBase.getBuildings(ent.b.$Cistern, (c: ent.b.Cistern) -> {
      if (c.tank.content != 0) {
      }
      return false;
    }.<none>);
    while (cisterns.length > 0) {
      if (cisterns.length <= 0) {
        var c = null;
      }
      c = cisterns.array[0];
      0++;
      // get@1423
      if (get(c.tank.content) != null) {
        var item = get(c.tank.content).id;
      }
      item = null;
      // isItemKnown@11356
      if (!$Game._inst.me.progress.isItemKnown(item)) {
        continue;
      }
      if (item == null) {
      }
      // getCache@17608
      // add@20254
      add(fluids, getCache(item), c.tank.quantity);
    }
    return fluids;
  }
}

static function <none>(v: ui.win.b.FarmConfig, _: Int) {
  // setTemperature@21890
  v.building.setTemperature(reg1);
}

static function <none>(v: ui.win.b.FarmConfig, _: Int) {
  // setLight@21891
  v.building.setLight(reg1);
}

static function <none>(i: other, _: st.ItemAmount): Bool {
  if (i.0.zones.array.length <= i.1) {
  }
  if (i.0.zones.array.array[i.1] != null) {
    // hasSupplement@21932
  }
  if (!null != null) {
  }
  if (!null) {
  }
  return false;
}

static function <none>(_: other) {
  // removeSupplement@23271
  reg0.1.removeSupplement(reg0.0.it);
}

static function <none>(val: other, _: Int): Bool {
  // canTransfer@21832
  return val.1.farm.canTransfer(val.0.it, val.0.count - reg1);
}

static function <none>(val: other, prev: Int, _: Int) {
  // transfer@21833
  val.1.farm.transfer(val.0.it, reg2 - prev);
  // rebuild@15873
  val.1.rebuild();
}

static function <none>(b: ui.win.b.SupplementsStorage, _: Bool) {
  if (reg1) {
    // getWindow@8358
    b.getWindow(null).lineHeight();
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.SupplementsStorage {
  return new ui.win.b.SupplementsStorage@15020(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(i: ui.win.b.ZoneConfig, _: st.ItemBase): Bool {
  // hasTag@6651
  if (reg1.hasTag("FarmLiquid")) {
    // get_game@8357
    // getKind@6667
    // isItemKnown@11356
  }
  if (i.get_game().me.progress.isItemKnown(reg1.getKind())) {
  }
  return false;
}

static function <none>(i: ui.win.b.ZoneConfig, _: st.ItemBase): <none> {
  // check@14
  if (ent.$SpaceBase.check(i.building.parentState)) {
  }
  // getKind@6667
  // getAvailableFluidQuantity@17183
  // itos@24
  // __alloc__@16
  // __add__@21
  // check@14
  if (ent.$SpaceBase.check(i.building.parentState)) {
  }
  // getKind@6667
  // getTotalFluidCapacity@17185
  // itos@24
  // __alloc__@16
  // __add__@21
  return null.getAvailableFluidQuantity(reg1.getKind()) + " / " + null.getTotalFluidCapacity(reg1.getKind());
}

static function <none>(b: other, _: Bool) {
  if (reg1) {
    // rebuild@10243
    b.1.rebuild();
    // setLiquidVisuals@21851
    b.1.building.setLiquidVisuals(b.1.zoneId, b.0);
  }
}

static function <none>(i: ui.win.b.ZoneConfig, _: st.ItemBase): Bool {
  // hasTag@6651
  if (reg1.hasTag("FarmSupplement")) {
    if (i.building.zones.array.length <= i.zoneId) {
    }
    // hasSupplement@21932
  }
  if (!i.building.zones.array.array[i.zoneId].hasSupplement(reg1)) {
  }
  return false;
}

static function <none>(b: ui.win.b.ZoneConfig, _: Bool) {
  if (reg1) {
    // rebuild@10243
    b.rebuild();
  }
}

static function <none>(c: ent.b.Cistern): Bool {
  if (c.tank.content != 0) {
  }
  return false;
}

