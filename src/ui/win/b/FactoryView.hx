// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$FactoryView extends hl.Class {
  var ref: domkit.CompFactoryView;

  dynamic function __constructor__(_: ent.b.Factory) {
    // __constructor__@23082
    __constructor__(this, f);
  }
}

class ui.win.b.$FactoryAccess extends hl.Class {

  dynamic function __constructor__(inAllow: st.Storage, outAllow: other, b: other, storageId: ent.b.ProductionBuilding, isOutput: Int, _: Bool) {
    // __constructor__@23104
    __constructor__(this, st, inAllow, outAllow, b, storageId, isOutput);
  }
}

class ui.win.b.FactoryView extends ui.win.b.ProductionBuildingView {
  static var ref: domkit.CompFactoryView;

  static function __constructor__(f: ui.win.b.FactoryView, _: ent.b.Factory) {
    // __constructor__@23082
    __constructor__(this, f);
  }

  function get_factory(): ent.b.Factory {
    return this.building;
  }

  function init() {
    this.showCraft = true;
    this.showInputCap = false;
    // init@23084
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("factory-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("factory-view", null);
    }
    // closure : <none>@23242
    var onTip = this.<none>;
    if (this.inputStorage != null) {
      this.inputStorage.getTip = onTip;
    }
    if (this.outputStorage != null) {
      this.outputStorage.getTip = onTip;
    }
    // get_game@8357
    // playSfx@13683
  }

  function onRemove() {
    // onRemove@19742
    this.onRemove();
    // get_game@8357
    // playSfx@13683
  }

  function createInputAccess(): ui.win.b.ProductionStorageAccess {
    var f = this.building;
    if (!f.<field130>()) {
      return null;
    }
    var conf = if (f.<field100>().length <= 0) {
      null;
    } else {
      f.<field100>().array[0];
    };
    return new ui.win.b.FactoryAccess@14995(conf.s, conf.allowInput, conf.allowOutput, f, 0, false);
  }

  function createOutputAccess(): ui.win.b.ProductionStorageAccess {
    var f = this.building;
    if (!f.<field130>()) {
      return null;
    }
    var conf = if (f.<field100>().length <= 1) {
      null;
    } else {
      f.<field100>().array[1];
    };
    return new ui.win.b.FactoryAccess@14995(conf.s, conf.allowInput, conf.allowOutput, f, 1, true);
  }

  function onCraftChoice() {
    var select = new ui.comp.b.SelectCraft@14998(this.building);
    // closure capture
    <construct0>().0 = select;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@23249
    select.recipes.onSelectRecipe = (k: other, _: <none>) -> {
      // setCraft@23239
      k.1.setCraft(reg1);
      if (k.0 != null) {
        if (k.0.parent != null) {
          k.0.parent.visible(k.0);
        }
      }
    };
    // closure capture
    <construct0>().0 = select;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@23250
    select.recipes.onSelectBlueprint = (bp: other, _: st.ItemBase) -> {
      // setBlueprint@23240
      bp.1.setBlueprint(reg1);
      if (bp.0 != null) {
        if (bp.0.parent != null) {
          bp.0.parent.visible(bp.0);
        }
      }
    };
  }

  function onBlueprintChoice() {
    // closure : <none>@23251
  }

  function onTakeAll() {
    // takeAll@21541
    this.building.takeAll();
  }

  function onAddAll() {
    // addIngredients@21542
    this.building.addIngredients();
  }

  function canAdd(): Bool {
    var f = this.building;
    if (!f.<field130>()) {
      return false;
    }
    // get@1734
    while (get(f.currentCraft).inputs.length > 0) {
      reg9++;
      if (get(f.currentCraft).inputs.length <= 0) {
        var i = null;
      }
      i = get(f.currentCraft).inputs.array[0];
      if (i.item == null) {
        var it = null;
      }
      // getCache@17608
      it = getCache(i.item);
      if (this.inputAccess.storage.<field48>(it) > 0) {
        // get_game@8357
        // consumableCount@7141
        if (this.get_game().me.storage.consumableCount(it) > 0) {
          return true;
        }
      }
    }
    return false;
  }

  function getCraftItem(): st.ItemBase {
    // get@1734
    var c = get(this.building.currentCraft);
    if (c == null) {
      // toItem@22681
      if (toItem("EmptyCraft") == null) {
      } else {
        // getCache@17608
      }
      return getCache(toItem("EmptyCraft"));
    }
    // get_category@1745
    if (get_category(c).props.flags && 1 << 6 != 0) {
      if (c.inputs.length <= 0) {
      }
      if (c.inputs.array[0].item == null) {
      } else {
        // getCache@17608
      }
      return getCache(c.inputs.array[0].item);
    }
    if (c.outputs.length <= 0) {
    }
    if (c.outputs.array[0].item == null) {
    } else {
      // getCache@17608
    }
    return getCache(c.outputs.array[0].item);
  }

  function getBlueprintItem(): st.ItemBase {
    // getBlueprint@21511
    return this.building.getBlueprint();
  }

  function setCraft(_: <none>) {
    // closure : <none>@23252
    // selectCraft@21539
    this.building.selectCraft(kind, this.<none>);
  }

  function setBlueprint(_: st.ItemBase) {
    // closure : <none>@23253
    // setBlueprint@21540
    this.building.setBlueprint(bp, this.<none>);
  }
}

class ui.win.b.FactoryAccess extends ui.win.b.ProductionStorageAccess {

  static function __constructor__(st: ui.win.b.FactoryAccess, inAllow: st.Storage, outAllow: other, b: other, storageId: ent.b.ProductionBuilding, isOutput: Int, _: Bool) {
    // __constructor__@23104
    __constructor__(this, st, inAllow, outAllow, b, storageId, isOutput);
  }

  function getItems(): hl.types.ArrayObj {
    var f = this.building;
    // get@1734
    var ios = if (get(f.currentCraft) == null) {
      // alloc_array@333
      // <none>@334
      <none>(alloc_array([missing expr], 0));
    } else {
      if (this.isOutput) {
        // get@1734
        // getOutputItems@20635
        getOutputItems(get(f.currentCraft));
      } else {
        // get@1734
        // getInputItems@20634
        getInputItems(get(f.currentCraft));
      };
    };
    // alloc_array@333
    // <none>@334
    while (ios.length > 0) {
      if (ios.length <= 0) {
        var e = null;
      }
      e = ios.array[0];
      0++;
      // getKind@6667
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }
}

static function <none>(it: ui.win.b.FactoryView, access: st.ItemBase, _: ui.win.b.ProductionStorageAccess): ui.comp.tip.ItemTip {
  var tip = new ui.comp.tip.ItemTip@12389(access, null);
  // getRequired@23102
  var count = reg2.getRequired(access);
  // getProduceTime@21507
  var time = it.building.getProduceTime() / $Const.HOUR;
  // math_floor@619
  var amount = math_floor(count / time * 10) / 10;
  var tmp = tip.dom;
  // alloc_array@333
  // <none>@334
  // alloc@626
  // createNew@3842
  tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "rate"});
  // ftos@618
  // __alloc__@16
  // __add__@21
  // set_text@8414
  return tip;
}

static function <none>(k: other, _: <none>) {
  // setCraft@23239
  k.1.setCraft(reg1);
  if (k.0 != null) {
    if (k.0.parent != null) {
      k.0.parent.visible(k.0);
    }
  }
}

static function <none>(bp: other, _: st.ItemBase) {
  // setBlueprint@23240
  bp.1.setBlueprint(reg1);
  if (bp.0 != null) {
    if (bp.0.parent != null) {
      bp.0.parent.visible(bp.0);
    }
  }
}

static function <none>(b: ui.win.b.FactoryView, _: Bool) {
  if (reg1) {
    // setBlueprint@23240
    b.setBlueprint(null);
  }
}

static function <none>(success: ui.win.b.FactoryView, _: Bool) {
  if (reg1) {
    // rebuild@10243
    success.rebuild();
  }
}

static function <none>(success: ui.win.b.FactoryView, _: Bool) {
  if (reg1) {
    // rebuild@10243
    success.rebuild();
  }
}

