// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$ProductionStorageAccess extends hl.Class {

  dynamic function __constructor__(inAllow: st.Storage, outAllow: other, b: other, storageId: ent.b.ProductionBuilding, isOutput: Int, _: Bool) {
    this.building = b;
    this.storageId = storageId;
    this.isOutput = isOutput;
    if (b.configFlags && 1 << 2 != 0) {
    }
    this.hasDrones = false;
    this.items = this.getItems();
    // __constructor__@19628
    __constructor__(this, st, inAllow, outAllow);
  }
}

class ui.win.b.$ProductionStorage extends hl.Class {
  var ref: domkit.CompProductionStorage;

  dynamic function __constructor__(s: ui.win.b.ProductionBuildingView, parent: ui.win.b.ProductionStorageAccess, _: h2d.Object) {
    if (this.getTip == null) {
      // closure : getTip@23098
      this.getTip = this.getTip;
    }
    this.view = view;
    if (s == null) {
    } else {
      if (s. == null) {
        s. = s;
      }
    }
    // __constructor__@15881
    __constructor__(this, s, parent);
    // set_small@15479
  }
}

class ui.win.b.$ProductionBuildingView extends hl.Class {
  var ref: domkit.CompProductionBuildingView;

  dynamic function __constructor__(_: ent.b.ProductionBuilding) {
    this.showOutputCap = true;
    this.showInputCap = true;
    this.showCraft = false;
    // __constructor__@19740
    __constructor__(this, b);
  }
}

class ui.win.b.$ProductionItem extends hl.Class {
  var ref: domkit.CompProductionItem;

  dynamic function __constructor__(count: st.ItemBase, isOutput: Int, required: Bool, parent: other, _: h2d.Object) {
    required = if (required == null) {
      0;
    } else {
      required;
    };
    this.requiredCount = required;
    this.isOutput = isOutput;
    // __constructor__@19676
    __constructor__(this, it, count, null, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("production-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("production-item", null);
    }
    if (required > 1) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // set_text@8414
    }
    if (isOutput) {
    }
    // addClass@3794
    this.dom.addClass("input");
  }
}

class ui.win.b.ProductionBuildingView extends ui.win.b.BuildingWindow {
  var showCraft: Bool;
  var showInputCap: Bool;
  var showOutputCap: Bool;
  var inputAccess: ui.win.b.ProductionStorageAccess;
  var outputAccess: ui.win.b.ProductionStorageAccess;
  var craftChoice: ui.comp.Button;
  var blueprintChoice: ui.comp.Button;
  var progress: ui.comp.ProgressTime;
  var outputCap: ui.comp.FmtText;
  var outputStorage: ui.win.b.ProductionStorage;
  var takeAllBtn: ui.comp.Button;
  var inputCap: ui.comp.FmtText;
  var inputStorage: ui.win.b.ProductionStorage;
  var addAllBtn: ui.comp.Button;
  static var ref: domkit.CompProductionBuildingView;

  static function __constructor__(b: ui.win.b.ProductionBuildingView, _: ent.b.ProductionBuilding) {
    this.showOutputCap = true;
    this.showInputCap = true;
    this.showCraft = false;
    // __constructor__@19740
    __constructor__(this, b);
  }

  function get_prodBuilding(): ent.b.ProductionBuilding {
    return this.building;
  }

  function init() {
    // init@19741
    this.init();
    this.inputAccess = this.createInputAccess();
    this.outputAccess = this.createOutputAccess();
    this.craftChoice = null;
    this.blueprintChoice = null;
    this.progress = null;
    this.outputCap = null;
    this.outputStorage = null;
    this.takeAllBtn = null;
    this.inputCap = null;
    this.inputStorage = null;
    this.addAllBtn = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("production-building-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("production-building-view", null);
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup processing"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "recipe-buttons"});
    if (this.showCraft) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "big";
      new dynobj@10325()["id"] = "craftChoice";
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.craftChoice = tmp.obj;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = this.getCraftItem();
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    if (this.getBlueprintItem() != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "blueprintChoice"});
      this.blueprintChoice = tmp.obj;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = this.getBlueprintItem();
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.building.<field127>();
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("progress-time", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "progress"});
    this.progress = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "storages"});
    if (this.outputAccess != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "outputs"});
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
      if (this.showOutputCap) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "outputCap"});
        this.outputCap = tmp.obj;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unit"});
        // set_text@8414
      }
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = this;
      alloc_array([missing expr], 2)[1] = this.outputAccess;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("production-storage", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "outputStorage"});
      this.outputStorage = tmp.obj;
      // canManuallyTransfer@23103
      if (this.outputAccess.canManuallyTransfer()) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "TakeAll";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "takeAllBtn"});
        this.takeAllBtn = tmp.obj;
      }
    }
    if (this.inputAccess != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "inputs"});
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
      if (this.showInputCap) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "inputCap"});
        this.inputCap = tmp.obj;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unit"});
        // set_text@8414
      }
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = this;
      alloc_array([missing expr], 2)[1] = this.inputAccess;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("production-storage", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "inputStorage"});
      this.inputStorage = tmp.obj;
      // canManuallyTransfer@23103
      if (this.inputAccess.canManuallyTransfer()) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "AddAll";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "addAllBtn"});
        this.addAllBtn = tmp.obj;
      }
    }
    if (this.craftChoice != null) {
      this.craftChoice.onClick = [missing expr];
    }
    if (this.blueprintChoice != null) {
      this.blueprintChoice.onClick = [missing expr];
    }
    if (this.takeAllBtn != null) {
      this.takeAllBtn.onClick = [missing expr];
    }
    if (this.addAllBtn != null) {
      this.addAllBtn.onClick = [missing expr];
    }
  }

  function update(_: Float) {
    // update@19743
    this.update(dt);
    var b = this.building;
    // check@14
    if (ent.$SpaceBase.check(b.parentState)) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
    if (null) {
    }
    var enable = if (!false) {
      // check@14
      if (ent.$SpaceBase.check(b.parentState)) {
      }
      if (null != null) {
        // isOverBuildLimit@17170
      }
      if (null != null) {
      }
      if (null) {
      }
      !false;
    } else {
      false;
    };
    if (this.craftChoice != null) {
      // set_enable@8663
    }
    if (this.blueprintChoice != null) {
      // set_enable@8663
    }
    var time = b.<field127>();
    // set_duration@23107
    // getProgress@21469
    // set_current@23108
    // isWorking@5755
    // set_active@23109
    if (this.progress.active) {
    }
    if (b.network != null) {
    }
    // set_slow@23110
    if (this.outputCap != null) {
      if (this.outputAccess.storage != null) {
        if (this.outputAccess.storage == null) {
        } else {
          if (this.outputAccess.storage. == null) {
            this.outputAccess.storage. = this.outputAccess.storage;
          }
        }
        // formatStorageCapacity@20778
        // set_text@8414
        if (this.outputAccess.storage == null) {
        } else {
          if (this.outputAccess.storage. == null) {
            this.outputAccess.storage. = this.outputAccess.storage;
          }
        }
        // isStorageFull@20779
        // toggleClass@3797
        this.outputCap.dom.toggleClass("full", isStorageFull(this.outputAccess.storage));
      }
    }
    if (this.inputCap != null) {
      if (this.inputAccess.storage == null) {
      } else {
        if (this.inputAccess.storage. == null) {
          this.inputAccess.storage. = this.inputAccess.storage;
        }
      }
      // formatStorageCapacity@20778
      // set_text@8414
    }
    if (this.addAllBtn != null) {
      // set_enable@8663
    }
    if (this.takeAllBtn != null) {
      if (this.outputAccess.storage != null) {
        // isEmpty@7135
      }
      // set_enable@8663
    }
  }

  function createInputAccess(): ui.win.b.ProductionStorageAccess {
    return null;
  }

  function createOutputAccess(): ui.win.b.ProductionStorageAccess {
    return null;
  }

  function onCraftChoice() {}

  function onBlueprintChoice() {}

  function onTakeAll() {}

  function onAddAll() {}

  function canAdd(): Bool {
    return true;
  }

  function getCraftItem(): st.ItemBase {
    return null;
  }

  function getBlueprintItem(): st.ItemBase {
    return null;
  }

  function canTransfer(count: st.ItemBase, storageId: Int, _: other): Bool {
    if (count > 0) {
      // get_game@8357
      // consumableCount@7141
      if (count > this.get_game().me.storage.consumableCount(item)) {
        return false;
      }
      // canStore@5660
      return canStore(this.building, item, count, storageId, null);
    }
    // canConsume@5658
    return canConsume(this.building, item, -count, storageId, null);
  }

  function transfer(count: st.ItemBase, storageId: Int, _: other) {
    if (count == 0) {
      return;
    }
    if (this.building.<field100>().length <= storageId) {
    }
    var st = if (this.building.<field100>().array[storageId] != null) {
      this.building.<field100>().array[storageId].s;
    } else {
      null;
    };
    if (st == null) {
      return;
    }
    if (count > 0) {
      var l = st.<field48>(item);
      // get_game@8357
      // consumableCount@7141
      var r = this.get_game().me.storage.consumableCount(item);
      if (l > r) {
        l = r;
      }
      if (count > l) {
        count = l;
      }
      if (count == 0) {
        return;
      }
      // playerStore@5688
      playerStore(this.building, item, count, storageId, null);
    } else {
      count = -count;
      // consumableCount@7141
      l = st.consumableCount(item);
      if (count > l) {
        count = l;
      }
      if (count == 0) {
        return;
      }
      // playerTake@5689
      playerTake(this.building, item, count, storageId, null);
    }
  }
}

class ui.win.b.ProductionStorageAccess extends logic.StoragePlayerAccess {
  var storageId: Int;
  var isOutput: Bool;
  var hasDrones: Bool;
  var building: ent.b.ProductionBuilding;
  var items: hl.types.ArrayObj;

  static function __constructor__(st: ui.win.b.ProductionStorageAccess, inAllow: st.Storage, outAllow: other, b: other, storageId: ent.b.ProductionBuilding, isOutput: Int, _: Bool) {
    this.building = b;
    this.storageId = storageId;
    this.isOutput = isOutput;
    if (b.configFlags && 1 << 2 != 0) {
    }
    this.hasDrones = false;
    this.items = this.getItems();
    // __constructor__@19628
    __constructor__(this, st, inAllow, outAllow);
  }

  function getContent(): hl.types.ArrayObj {
    if (this.items == null) {
      // getContent@19617
      return this.getContent();
    }
    // alloc_array@333
    // <none>@334
    var content = <none>(alloc_array([missing expr], 0));
    while (this.items.length > 0) {
      if (this.items.length <= 0) {
        var i = null;
      }
      i = this.items.array[0];
      0++;
      // isItemOfType@20588
      if (isItemOfType(i.kind, "Fluid")) {
        if (i.kind == null) {
        }
        if (isItemOfType(i.kind, "Fluid")) {
        }
        // push@64
      }
      if (i.kind == null) {
      }
      // getCache@17608
      if (i.kind == null) {
      }
      // push@64
    }
    return content;
  }

  function getItems(): hl.types.ArrayObj {
    return null;
  }

  function getRequired(_: st.ItemBase): Int {
    if (this.items == null) {
      return 0;
    }
    while (this.items.length > 0) {
      if (this.items.length <= 0) {
        var i = null;
      }
      i = this.items.array[0];
      0++;
      // getKind@6667
      if (i.kind == it.getKind()) {
        return i.required;
      }
    }
    return 0;
  }

  function canManuallyTransfer(): Bool {
    if (this.items == null) {
      return false;
    }
    var canTransfer = false;
    while (this.items.length > 0) {
      if (this.items.length <= 0) {
        var i = null;
      }
      i = this.items.array[0];
      0++;
      // isItemOfType@20588
      if (!isItemOfType(i.kind, "Fluid")) {
        canTransfer = true;
        break;
      }
    }
    return canTransfer;
  }
}

class ui.win.b.ProductionStorage extends ui.comp.Storage {
  var view: ui.win.b.ProductionBuildingView;
  static var ref: domkit.CompProductionStorage;

  dynamic function getTip(access: st.ItemBase, _: ui.win.b.ProductionStorageAccess): ui.comp.tip.ItemTip {
    return new ui.comp.tip.ItemTip@12389(it, null);
  }

  static function __constructor__(view: ui.win.b.ProductionStorage, s: ui.win.b.ProductionBuildingView, parent: ui.win.b.ProductionStorageAccess, _: h2d.Object) {
    if (this.getTip == null) {
      // closure : getTip@23098
      this.getTip = this.getTip;
    }
    this.view = view;
    if (s == null) {
    } else {
      if (s. == null) {
        s. = s;
      }
    }
    // __constructor__@15881
    __constructor__(this, s, parent);
    // set_small@15479
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var it = _tmp_it;
    var access = this.storage;
    // getRequired@23102
    var req = access.getRequired(it.it);
    // isType@6650
    if (it.it.isType("Fluid")) {
      // check@14
      if (ent.$SpaceBase.check(this.view.building.parentState)) {
      }
      // getKind@6667
      // getAvailableFluidQuantity@17183
      var total = null.getAvailableFluidQuantity(it.it.getKind());
      if (access.isOutput) {
        if (total > 0) {
          // check@14
          if (ent.$SpaceBase.check(this.view.building.parentState)) {
          }
          // getKind@6667
          // getRemainingFluidCapacity@17184
        }
      }
      var isFull = if (null.getRemainingFluidCapacity(it.it.getKind()) == 0) {
        true;
      } else {
        false;
      };
      var tmp = null;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (req > 0) {
        // alloc_array@333
        alloc_array([missing expr], 3)[0] = it.it;
        alloc_array([missing expr], 3)[1] = total;
        alloc_array([missing expr], 3)[2] = req;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fluid-view", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
        // closure capture
        <construct0>().0 = it.it;
        // closure capture
        <construct0>().1 = access;
        // closure capture
        <construct0>().2 = this.getTip;
        // closure : <none>@26080
        tmp.obj.getTipContent = (_: other) -> {
          return reg0.2(reg0.0, reg0.1);
        };
        // appendClasses@3805
        tmp.appendClasses(null, {fullError: isFull});
      }
      if (req <= 0) {
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = it.it;
        alloc_array([missing expr], 2)[1] = total;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fluid-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
        // closure capture
        <construct0>().0 = it.it;
        // closure capture
        <construct0>().1 = access;
        // closure capture
        <construct0>().2 = this.getTip;
        // closure : <none>@26081
        tmp.obj.getTipContent = (_: other) -> {
          return reg0.2(reg0.0, reg0.1);
        };
        // appendClasses@3805
        tmp.appendClasses(null, {fullError: isFull});
      }
      var el = tmp.obj;
    } else {
      var cont = null;
      var item = null;
      cont = null;
      item = null;
      tmp = null;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cont"});
      cont = tmp.obj;
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = it.it;
      alloc_array([missing expr], 4)[1] = it.count;
      alloc_array([missing expr], 4)[2] = access.isOutput;
      alloc_array([missing expr], 4)[3] = req;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("production-item", tmp, alloc(<none>(alloc_array([missing expr], 4)), true), {id: "item"});
      item = tmp.obj;
      // closure capture
      <construct0>().0 = it.it;
      // closure capture
      <construct0>().1 = access;
      // closure capture
      <construct0>().2 = this.getTip;
      // closure : <none>@26082
      tmp.obj.getTipContent = (_: other) -> {
        return reg0.2(reg0.0, reg0.1);
      };
      el = tmp.obj;
      if (access.hasDrones) {
        // check@14
        if (ent.$SpaceBase.check(this.view.building.parentState)) {
        }
        var ds = null.droneSystem;
        var route = if (access.isOutput) {
          // getRoutes@17501
          if (ds.getRoutes(this.view.building, null, it.it).length <= 0) {
            null;
          } else {
            ds.getRoutes(this.view.building, null, it.it).array[0];
          };
        } else {
          // getRoutes@17501
          if (ds.getRoutes(null, this.view.building, it.it).length <= 0) {
            null;
          } else {
            ds.getRoutes(null, this.view.building, it.it).array[0];
          };
        };
        var target = if (access.isOutput) {
          if (route != null) {
            route.to;
          } else {
            null;
          };
        } else {
          if (route != null) {
            route.from;
          } else {
            null;
          };
        };
      }
      var storageId = access.storageId;
      // closure capture
      <construct0>().0 = it;
      // closure capture
      <construct0>().1 = storageId;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@26083
      // closure capture
      <construct0>().0 = it;
      // closure capture
      <construct0>().1 = storageId;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@26084
    }
    return el;
  }

  function init() {
    // init@15874
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("production-storage", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("production-storage", null);
    }
  }
}

class ui.win.b.ProductionItem extends ui.win.ModifiableItem {
  var isOutput: Bool;
  var requiredCount: Int;
  static var ref: domkit.CompProductionItem;

  static function __constructor__(it: ui.win.b.ProductionItem, count: st.ItemBase, isOutput: Int, required: Bool, parent: other, _: h2d.Object) {
    required = if (required == null) {
      0;
    } else {
      required;
    };
    this.requiredCount = required;
    this.isOutput = isOutput;
    // __constructor__@19676
    __constructor__(this, it, count, null, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("production-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("production-item", null);
    }
    if (required > 1) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // set_text@8414
    }
    if (isOutput) {
    }
    // addClass@3794
    this.dom.addClass("input");
  }

  function refreshNumber() {
    // refreshNumber@19650
    this.refreshNumber();
    if (!this.isOutput) {
      if (this.requiredCount > 0) {
        if (this.requiredCount > this.number.value) {
        }
        // toggleClass@3797
        this.dom.toggleClass("unsatisfied", false);
      }
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.ProductionItem {
  return new ui.win.b.ProductionItem@17842(args.array(0), args.array(1), args.array(2), args.array(3), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other): ui.comp.tip.ItemTip {
  return reg0.2(reg0.0, reg0.1);
}

static function <none>(_: other): ui.comp.tip.ItemTip {
  return reg0.2(reg0.0, reg0.1);
}

static function <none>(_: other): ui.comp.tip.ItemTip {
  return reg0.2(reg0.0, reg0.1);
}

static function <none>(val: other, _: Int): Bool {
  // canTransfer@23095
  return val.2.view.canTransfer(val.0.it, reg1 - val.0.count, val.1);
}

static function <none>(val: other, prev: Int, _: Int) {
  // transfer@23096
  val.2.view.transfer(val.0.it, prev - reg2, val.1);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.ProductionStorage {
  return new ui.win.b.ProductionStorage@14947(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

