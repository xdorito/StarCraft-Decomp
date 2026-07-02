// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$GeneratorView extends hl.Class {
  var ref: domkit.CompGeneratorView;

  dynamic function __constructor__(_: ent.b.Generator) {
    // __constructor__@23082
    __constructor__(this, g);
  }
}

class ui.win.b.$GeneratorAccess extends hl.Class {

  dynamic function __constructor__(inAllow: st.Storage, outAllow: other, b: other, storageId: ent.b.ProductionBuilding, isOutput: Int, _: Bool) {
    // __constructor__@23104
    __constructor__(this, st, inAllow, outAllow, b, storageId, isOutput);
  }
}

class ui.win.b.GeneratorView extends ui.win.b.ProductionBuildingView {
  static var ref: domkit.CompGeneratorView;

  static function __constructor__(g: ui.win.b.GeneratorView, _: ent.b.Generator) {
    // __constructor__@23082
    __constructor__(this, g);
  }

  function get_generator(): ent.b.Generator {
    return this.building;
  }

  function init() {
    var g = this.building;
    // hasFluidFuel@24175
    this.showInputCap = !g.hasFluidFuel();
    this.showCraft = true;
    // init@23084
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("generator-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("generator-view", null);
    }
    // hasFluidFuel@24175
    if (g.hasFluidFuel()) {
      if (this.addAllBtn != null) {
        if (this.addAllBtn != null) {
          if (this.addAllBtn.parent != null) {
            this.addAllBtn.parent.visible(this.addAllBtn);
          }
        }
      }
    }
  }

  function createInputAccess(): ui.win.b.ProductionStorageAccess {
    var g = this.building;
    if (g.fuel == 0) {
      return null;
    }
    // getStorageConfig@24173
    var conf = if (g.getStorageConfig().length <= 0) {
      null;
    } else {
      g.getStorageConfig().array[0];
    };
    return new ui.win.b.GeneratorAccess@15833(conf.s, conf.allowInput, conf.allowOutput, g, 0, false);
  }

  function onCraftChoice() {
    // closure : <none>@24213
    var calcActiveTime = this.<none>;
    var access = new logic.StorageFilterAccess@15837([missing expr]);
    // closure : setFuel@24165
    new dynobj@10325()["title"] = $Texts.building_select_fuel;
    if (access == null) {
    } else {
      if (access. == null) {
      }
    }
    new dynobj@10325()["access"] = access;
    // closure : <none>@24223
    new dynobj@10325()["filter"] = this.<none>;
    new dynobj@10325()["showCounts"] = false;
    // closure : <none>@24225
    new dynobj@10325()["customCountText"] = calcActiveTime.<none>;
  }

  function onAddAll() {
    // addAllFuel@24201
    this.building.addAllFuel();
  }

  function canAdd(): Bool {
    var g = this.building;
    if (g != null) {
    }
    if (null == null) {
      return false;
    }
    // get@1423
    if (get(g.fuel) != null) {
    }
    // toItem@22681
    var it = toItem(null);
    if (it == null) {
    } else {
      // getCache@17608
    }
    if (this.inputAccess.storage.<field48>(getCache(it)) > 0) {
      // get_game@8357
      if (it == null) {
      } else {
        // getCache@17608
      }
      // consumableCount@7141
    }
    if (this.get_game().me.storage.consumableCount(getCache(it)) > 0) {
    }
    return false;
  }

  function getCraftItem(): st.ItemBase {
    // get@1423
    if (get(this.building.fuel) != null) {
    }
    if (null != null) {
    }
    // toItem@22681
    if (toItem("EmptyFuel") == null) {
    } else {
      // getCache@17608
    }
    return getCache(toItem("EmptyFuel"));
  }

  function setFuel(_: st.ItemBase) {
    // getKind@6667
    // closure : <none>@24226
    // selectFuel@24200
    this.building.selectFuel(it.getKind(), this.<none>);
  }
}

class ui.win.b.GeneratorAccess extends ui.win.b.ProductionStorageAccess {

  static function __constructor__(st: ui.win.b.GeneratorAccess, inAllow: st.Storage, outAllow: other, b: other, storageId: ent.b.ProductionBuilding, isOutput: Int, _: Bool) {
    // __constructor__@23104
    __constructor__(this, st, inAllow, outAllow, b, storageId, isOutput);
  }

  function getItems(): hl.types.ArrayObj {
    var g = this.building;
    if (g.fuel == 0) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // get@1423
    // alloc_array@333
    if (get(g.fuel) != null) {
    }
    alloc_array([missing expr], 1)[0] = {kind: null, required: 1};
    // <none>@334
    return <none>(alloc_array([missing expr], 1));
  }
}

static function <none>(fuel: ui.win.b.GeneratorView, _: st.ItemBase): Float {
  // getInfo@6670
  // getItemBuildingAttribute@20667
  // getPowerConsumption@24178
  return getItemBuildingAttribute(reg1.getInfo(), fuel.building.inf.id, "FuelConversion", null) / fuel.building.getPowerConsumption();
}

static function <none>(i: ui.win.b.GeneratorView, _: st.ItemBase): Bool {
  // getInfo@6670
  // isCompatibleWithBuilding@24224
  return isCompatibleWithBuilding(reg1.getInfo(), i.building.inf.id);
}

static function <none>(i: Function, _: st.ItemBase): <none> {
  // formatTime@20759
  return formatTime(i(reg1), true, null, null);
}

static function <none>(b: ui.win.b.GeneratorView, _: Bool) {
  if (reg1) {
    // rebuild@10243
    b.rebuild();
  }
}

