// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$WarehouseView extends hl.Class {
  var ref: domkit.CompWarehouseView;

  dynamic function __constructor__(_: ent.b.Warehouse) {
    // __constructor__@19740
    __constructor__(this, wh);
    if (this.building.configFlags && 1 << 13 != 0) {
      new dynobj@10325()["speed"] = 1;
      new dynobj@10325()["loop"] = false;
      // play@5774
      this.building.play("Default", new dynobj@10325());
    }
  }
}

class ui.win.b.$WarehouseStorage extends hl.Class {
  var ref: domkit.CompWarehouseStorage;

  dynamic function __constructor__(s: ui.win.b.WarehouseView, parent: other, _: h2d.Object) {
    this.view = view;
    // isOfType@387
    this.isPlayer = isOfType(s, st.$PlayerStorage);
    // __constructor__@15881
    __constructor__(this, s, parent);
  }
}

class ui.win.b.$WarehouseRouteFilter extends hl.Class {
  var ref: domkit.CompWarehouseRouteFilter;

  dynamic function isItemInBaseStorage(spaceBase: ent.SpaceBase, i: st.ItemAmount): Bool {
    if (player.storage == null) {
    } else {
      if (player.storage. == null) {
        player.storage. = player.storage;
      }
    }
    // contains@27573
    if (contains(player.storage, i.it, null)) {
      return true;
    }
    if (spaceBase.buildings == null) {
    }
    while (spaceBase.buildings.array.length > 0) {
      reg13++;
      if (spaceBase.buildings.array.length <= 0) {
        var b = null;
      }
      b = spaceBase.buildings.array.array[0];
      var config = b.<field100>();
      if (config != null) {
      }
      if (config.length == 0) {
        continue;
      }
      while (config.length > 0) {
        if (config.length <= 0) {
          var c = null;
        }
        c = config.array[0];
        0++;
        if (c.s == null) {
        }
        if (c.s. == null) {
          c.s. = c.s;
        }
        // contains@27573
        if (contains(c.s, i.it, null)) {
          return true;
        }
      }
    }
    return false;
  }

  dynamic function __constructor__(parent: ent.b.Warehouse, _: h2d.Object) {
    this.warehouse = w;
    // __constructor__@15474
    __constructor__(this, parent);
  }

  dynamic function isItemUsedInBaseFactories(i: st.ItemAmount): Bool {
    if (spaceBase.buildings == null) {
    }
    while (spaceBase.buildings.array.length > 0) {
      reg6++;
      if (spaceBase.buildings.array.length <= 0) {
        var b = null;
      }
      b = spaceBase.buildings.array.array[0];
      // check@14
      if (ent.b.$Factory.check(b)) {
        var f = b;
      }
      f = null;
      if (f != null) {
        // get@1734
      }
      if (get(f.currentCraft) == null) {
        continue;
      }
      // getKind@6667
      // get@1734
      // isItemInRecipe@20636
      if (isItemInRecipe(i.it.getKind(), get(f.currentCraft))) {
        return true;
      }
    }
    return false;
  }

  dynamic function openSelectItemFilterDialog(spaceBase: ent.SpaceBase, title: <none>, onSelect: Function): ui.win.SelectItem {
    var access = new logic.StorageFilterAccess@15837([missing expr]);
    // alloc_array@333
    // <none>@334
    var categories = <none>(alloc_array([missing expr], 0));
    // get@532
    // closure : <none>@27569
    // push@64
    // get@532
    // closure capture
    <construct0>().0 = player;
    // closure capture
    <construct0>().1 = spaceBase;
    // closure : <none>@27571
    // push@64
    new dynobj@10325()["title"] = title;
    new dynobj@10325()["showCounts"] = false;
    if (access == null) {
    } else {
      if (access. == null) {
      }
    }
    new dynobj@10325()["access"] = access;
    new dynobj@10325()["categories"] = categories;
    return new ui.win.SelectItem@2941(onSelect, new dynobj@10325());
  }

  dynamic function getItems(spaceBase: ent.SpaceBase): hl.types.ArrayObj {
    var items = new haxe.ds.StringMap@137();
    // getKnownItems@11358
    while (player.progress.getKnownItems().length > 0) {
      if (player.progress.getKnownItems().length <= 0) {
        var i = null;
      }
      i = player.progress.getKnownItems().array[0];
      0++;
      // isItemOfType@20588
      if (!isItemOfType(i, "Knowledge")) {
        // isItemOfType@20588
        if (!isItemOfType(i, "Fluid")) {
          // set@533
          items.set(i, true);
        }
      }
    }
    if (spaceBase.buildings == null) {
    }
    while (spaceBase.buildings.array.length > 0) {
      reg7++;
      if (spaceBase.buildings.array.length <= 0) {
        var b = null;
      }
      b = spaceBase.buildings.array.array[0];
      var config = b.<field100>();
      if (config != null) {
      }
      if (config.length == 0) {
        continue;
      }
      while (config.length > 0) {
        if (config.length <= 0) {
          var c = null;
        }
        c = config.array[0];
        0++;
        i = new haxe.iterators.ArrayIterator@8845([missing expr]);
        while (i.hasNext()) {
          i = i.next();
          // getKind@6667
          // set@533
          items.set(i.it.getKind(), true);
        }
      }
      // check@14
      if (ent.b.$Factory.check(b)) {
        var f = b;
      }
      f = null;
      if (f != null) {
        if (f.<field130>()) {
          // get@1734
          while (get(f.currentCraft).inputs.length > 0) {
            reg8++;
            if (get(f.currentCraft).inputs.length <= 0) {
              i = null;
            }
            i = get(f.currentCraft).inputs.array[0];
            // set@533
            items.set(i.item, true);
          }
          // get@1734
          while (get(f.currentCraft).outputs.length > 0) {
            reg8++;
            if (get(f.currentCraft).outputs.length <= 0) {
              i = null;
            }
            i = get(f.currentCraft).outputs.array[0];
            // set@533
            items.set(i.item, true);
          }
        }
      }
    }
    // alloc_array@333
    // <none>@334
    if (items == null) {
    } else {
      if (items. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(items).hasNext()) {
      i = new haxe.iterators.MapKeyValueIterator@12961(items).next().key;
      b = new haxe.iterators.MapKeyValueIterator@12961(items).next().value;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }
}

class ui.win.b.WarehouseView extends ui.win.b.BuildingWindow {
  var storageCapacityText: ui.comp.FmtText;
  var warehouseSubtitle: h2d.Flow;
  var warehouseCapacityInfo: ui.comp.FmtText;
  var logistics: h2d.Flow;
  var storageCapacityInfo: ui.comp.FmtText;
  static var ref: domkit.CompWarehouseView;

  static function __constructor__(wh: ui.win.b.WarehouseView, _: ent.b.Warehouse) {
    // __constructor__@19740
    __constructor__(this, wh);
    if (this.building.configFlags && 1 << 13 != 0) {
      new dynobj@10325()["speed"] = 1;
      new dynobj@10325()["loop"] = false;
      // play@5774
      this.building.play("Default", new dynobj@10325());
    }
  }

  function get_warehouse(): ent.b.Warehouse {
    return this.building;
  }

  function onRemove() {
    // onRemove@19742
    this.onRemove();
    if (this.building.configFlags && 1 << 13 != 0) {
      new dynobj@10325()["speed"] = -1;
      new dynobj@10325()["loop"] = false;
      // play@5774
      this.building.play("Default", new dynobj@10325());
    }
  }

  function init() {
    // init@19741
    this.init();
    // getStorageAccess@26319
    var s = this.building.getStorageAccess();
    // get_game@8357
    // allowConfig@5712
    var hasLogisticsAccess = this.building.allowConfig(this.get_game().me);
    this.warehouseSubtitle = null;
    this.warehouseCapacityInfo = null;
    this.logistics = null;
    this.storageCapacityInfo = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("warehouse-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("warehouse-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh2";
    new dynobj@10325()["id"] = "warehouseSubtitle";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.warehouseSubtitle = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // getWarehouseSubtitle@26897
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "capacity-info";
    new dynobj@10325()["id"] = "warehouseCapacityInfo";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.warehouseCapacityInfo = tmp.obj;
    // getAttribute@5722
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "logistics";
    new dynobj@10325()["id"] = "logistics";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.logistics = tmp.obj;
    if (hasLogisticsAccess) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = this.building;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("warehouse-route-filter", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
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
    new dynobj@10325()["class"] = "capacity-info";
    new dynobj@10325()["id"] = "storageCapacityInfo";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.storageCapacityInfo = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this;
    alloc_array([missing expr], 2)[1] = s;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("warehouse-storage", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // getAttribute@5722
    this.storageCapacityText = this.storageCapacityInfo;
    // check@14
    if (ent.$SpaceBase.check(this.building.parentState)) {
    }
    var ds = null.droneSystem;
    // getRoutes@17501
    var enter = ds.getRoutes(null, this.building, null).length;
    // getRoutes@17501
    var exit = ds.getRoutes(this.building, null, null).length;
    // getAttribute@5722
    // itos@24
    // __alloc__@16
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
    this.storageCapacityText = this.warehouseCapacityInfo;
  }

  function regularUpdate(_: Float) {
    // regularUpdate@10252
    this.regularUpdate(dt);
    // getStorageAccess@26319
    // formatStorageCapacity@20778
    // set_text@8414
  }

  function createInventoryComp(): ui.comp.Storage {
    if ([missing expr].me.storage == null) {
    } else {
      if ([missing expr].me.storage. == null) {
      }
    }
    return new ui.win.b.WarehouseStorage@18957(this, [missing expr].me.storage, this.inventoryCont);
  }

  function getWarehouseSubtitle(): <none> {
    // getAttribute@5722
    return $Texts.building_logistics;
    return $Texts.ui_storage;
  }

  function getSubtitle(): <none> {
    return null;
  }

  function canTransfer(count: st.ItemBase, _: Int): Bool {
    var st = this.building.storage;
    if (count > 0) {
      // consumableCount@7141
      if (count > st.consumableCount(item)) {
        return false;
      }
      // get_game@8357
      // storableCount@11290
      if (count > this.get_game().me.storage.storableCount(item)) {
        return false;
      }
    } else {
      // check@14
      if (ent.$SpaceBase.check(this.building.parentState)) {
      }
      if (null != null) {
      }
      if (null != null) {
        if (null) {
          return false;
        }
      }
      count = -count;
      if (count > st.<field48>(item)) {
        return false;
      }
      // get_game@8357
      // consumableCount@7141
      if (count > this.get_game().me.storage.consumableCount(item)) {
        return false;
      }
    }
    return true;
  }

  function transfer(count: st.ItemBase, _: Int) {
    var st = this.building.storage;
    if (count > 0) {
      // consumableCount@7141
      var l = st.consumableCount(item);
      if (count > l) {
        count = l;
      }
      if (count == 0) {
        return;
      }
      // playerTake@5689
      playerTake(this.building, item, count, 0, null);
    } else {
      count = -count;
      l = st.<field48>(item);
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
      playerStore(this.building, item, count, 0, null);
    }
  }
}

class ui.win.b.WarehouseStorage extends ui.comp.Storage {
  var view: ui.win.b.WarehouseView;
  var isPlayer: Bool;
  static var ref: domkit.CompWarehouseStorage;

  static function __constructor__(view: ui.win.b.WarehouseStorage, s: ui.win.b.WarehouseView, parent: other, _: h2d.Object) {
    this.view = view;
    // isOfType@387
    this.isPlayer = isOfType(s, st.$PlayerStorage);
    // __constructor__@15881
    __constructor__(this, s, parent);
  }

  function init() {
    // init@15874
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("warehouse-storage", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("warehouse-storage", null);
    }
    // getAttribute@5722
    if (!this.isPlayer) {
      var prev = this.onAfterReflow;
      // closure capture
      <construct0>().0 = prev;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@27585
      this.onAfterReflow = (_: other) -> {
        reg0.0();
        // math_round@16697
        // set_maxHeight@8332
      };
    }
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var it = _tmp_it;
    var el = new ui.win.ModifiableItem@12222(it.it, it.count, null, null);
    // closure capture
    <construct0>().0 = it;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@27586
    // closure capture
    <construct0>().0 = it;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@27587
    return el;
  }
}

class ui.win.b.WarehouseRouteFilter extends ui.comp.DynElement {
  var warehouse: ent.b.Warehouse;
  var inputItem: st.ItemBase;
  var outputItem: st.ItemBase;
  static var ref: domkit.CompWarehouseRouteFilter;

  static function isItemInBaseStorage(player: st.Player, spaceBase: ent.SpaceBase, i: st.ItemAmount): Bool {
    if (player.storage == null) {
    } else {
      if (player.storage. == null) {
        player.storage. = player.storage;
      }
    }
    // contains@27573
    if (contains(player.storage, i.it, null)) {
      return true;
    }
    if (spaceBase.buildings == null) {
    }
    while (spaceBase.buildings.array.length > 0) {
      reg13++;
      if (spaceBase.buildings.array.length <= 0) {
        var b = null;
      }
      b = spaceBase.buildings.array.array[0];
      var config = b.<field100>();
      if (config != null) {
      }
      if (config.length == 0) {
        continue;
      }
      while (config.length > 0) {
        if (config.length <= 0) {
          var c = null;
        }
        c = config.array[0];
        0++;
        if (c.s == null) {
        }
        if (c.s. == null) {
          c.s. = c.s;
        }
        // contains@27573
        if (contains(c.s, i.it, null)) {
          return true;
        }
      }
    }
    return false;
  }

  static function __constructor__(w: ui.win.b.WarehouseRouteFilter, parent: ent.b.Warehouse, _: h2d.Object) {
    this.warehouse = w;
    // __constructor__@15474
    __constructor__(this, parent);
  }

  static function isItemUsedInBaseFactories(spaceBase: ent.SpaceBase, i: st.ItemAmount): Bool {
    if (spaceBase.buildings == null) {
    }
    while (spaceBase.buildings.array.length > 0) {
      reg6++;
      if (spaceBase.buildings.array.length <= 0) {
        var b = null;
      }
      b = spaceBase.buildings.array.array[0];
      // check@14
      if (ent.b.$Factory.check(b)) {
        var f = b;
      }
      f = null;
      if (f != null) {
        // get@1734
      }
      if (get(f.currentCraft) == null) {
        continue;
      }
      // getKind@6667
      // get@1734
      // isItemInRecipe@20636
      if (isItemInRecipe(i.it.getKind(), get(f.currentCraft))) {
        return true;
      }
    }
    return false;
  }

  static function openSelectItemFilterDialog(player: st.Player, spaceBase: ent.SpaceBase, title: <none>, onSelect: Function): ui.win.SelectItem {
    var access = new logic.StorageFilterAccess@15837([missing expr]);
    // alloc_array@333
    // <none>@334
    var categories = <none>(alloc_array([missing expr], 0));
    // get@532
    // closure : <none>@27569
    // push@64
    // get@532
    // closure capture
    <construct0>().0 = player;
    // closure capture
    <construct0>().1 = spaceBase;
    // closure : <none>@27571
    // push@64
    new dynobj@10325()["title"] = title;
    new dynobj@10325()["showCounts"] = false;
    if (access == null) {
    } else {
      if (access. == null) {
      }
    }
    new dynobj@10325()["access"] = access;
    new dynobj@10325()["categories"] = categories;
    return new ui.win.SelectItem@2941(onSelect, new dynobj@10325());
  }

  static function getItems(player: st.Player, spaceBase: ent.SpaceBase): hl.types.ArrayObj {
    var items = new haxe.ds.StringMap@137();
    // getKnownItems@11358
    while (player.progress.getKnownItems().length > 0) {
      if (player.progress.getKnownItems().length <= 0) {
        var i = null;
      }
      i = player.progress.getKnownItems().array[0];
      0++;
      // isItemOfType@20588
      if (!isItemOfType(i, "Knowledge")) {
        // isItemOfType@20588
        if (!isItemOfType(i, "Fluid")) {
          // set@533
          items.set(i, true);
        }
      }
    }
    if (spaceBase.buildings == null) {
    }
    while (spaceBase.buildings.array.length > 0) {
      reg7++;
      if (spaceBase.buildings.array.length <= 0) {
        var b = null;
      }
      b = spaceBase.buildings.array.array[0];
      var config = b.<field100>();
      if (config != null) {
      }
      if (config.length == 0) {
        continue;
      }
      while (config.length > 0) {
        if (config.length <= 0) {
          var c = null;
        }
        c = config.array[0];
        0++;
        i = new haxe.iterators.ArrayIterator@8845([missing expr]);
        while (i.hasNext()) {
          i = i.next();
          // getKind@6667
          // set@533
          items.set(i.it.getKind(), true);
        }
      }
      // check@14
      if (ent.b.$Factory.check(b)) {
        var f = b;
      }
      f = null;
      if (f != null) {
        if (f.<field130>()) {
          // get@1734
          while (get(f.currentCraft).inputs.length > 0) {
            reg8++;
            if (get(f.currentCraft).inputs.length <= 0) {
              i = null;
            }
            i = get(f.currentCraft).inputs.array[0];
            // set@533
            items.set(i.item, true);
          }
          // get@1734
          while (get(f.currentCraft).outputs.length > 0) {
            reg8++;
            if (get(f.currentCraft).outputs.length <= 0) {
              i = null;
            }
            i = get(f.currentCraft).outputs.array[0];
            // set@533
            items.set(i.item, true);
          }
        }
      }
    }
    // alloc_array@333
    // <none>@334
    if (items == null) {
    } else {
      if (items. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(items).hasNext()) {
      i = new haxe.iterators.MapKeyValueIterator@12961(items).next().key;
      b = new haxe.iterators.MapKeyValueIterator@12961(items).next().value;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function init() {
    // init@15471
    reg1.init();
    // getAttribute@5722
    var count = this.warehouse.getAttribute("DroneRouteCount");
    // check@14
    if (ent.$SpaceBase.check(this.warehouse.parentState)) {
    }
    var ds = null.droneSystem;
    // getRoutes@17501
    var enteringRoutes = ds.getRoutes(null, this.warehouse, null);
    // getRoutes@17501
    var exitingRoutes = ds.getRoutes(this.warehouse, null, null);
    var remaining = if (count - enteringRoutes.length + exitingRoutes.length > 0) {
      true;
    } else {
      false;
    };
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("warehouse-route-filter", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("warehouse-route-filter", null);
    }
    if (exitingRoutes.length <= 0) {
    }
    if (remaining) {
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
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (exitingRoutes.length > 0) {
      if (exitingRoutes.length <= 0) {
        var r = null;
      }
      r = exitingRoutes.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = r.item;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = r.from;
      alloc_array([missing expr], 4)[1] = r.to;
      alloc_array([missing expr], 4)[2] = r.item;
      alloc_array([missing expr], 4)[3] = true;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("drone-slot", tmp, alloc(<none>(alloc_array([missing expr], 4)), true), null);
      // closure : <none>@27578
      tmp.obj.onRouteRemove = this.<none>;
    }
    if (remaining) {
      if (this.outputItem == null) {
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        alloc_array([missing expr], 2)[1] = $Texts.building_filter_drone_item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {class: "filter"});
        // closure : <none>@27579
        tmp.obj.onClick = this.<none>;
      }
    }
    if (remaining) {
      if (this.outputItem != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = this.outputItem;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // alloc_array@333
        alloc_array([missing expr], 4)[0] = this.warehouse;
        alloc_array([missing expr], 4)[1] = null;
        alloc_array([missing expr], 4)[2] = this.outputItem;
        alloc_array([missing expr], 4)[3] = true;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("drone-slot", tmp, alloc(<none>(alloc_array([missing expr], 4)), true), null);
      }
    }
    if (enteringRoutes.length <= 0) {
    }
    if (remaining) {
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
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (enteringRoutes.length > 0) {
      if (enteringRoutes.length <= 0) {
        r = null;
      }
      r = enteringRoutes.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = r.item;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = r.to;
      alloc_array([missing expr], 4)[1] = r.from;
      alloc_array([missing expr], 4)[2] = r.item;
      alloc_array([missing expr], 4)[3] = false;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("drone-slot", tmp, alloc(<none>(alloc_array([missing expr], 4)), true), null);
      // closure : <none>@27580
      tmp.obj.onRouteRemove = this.<none>;
    }
    if (remaining) {
      if (this.inputItem == null) {
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        alloc_array([missing expr], 2)[1] = $Texts.building_filter_drone_item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {class: "filter"});
        // closure : <none>@27581
        tmp.obj.onClick = this.<none>;
      }
    }
    if (remaining) {
      if (this.inputItem != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = this.inputItem;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // alloc_array@333
        alloc_array([missing expr], 4)[0] = this.warehouse;
        alloc_array([missing expr], 4)[1] = null;
        alloc_array([missing expr], 4)[2] = this.inputItem;
        alloc_array([missing expr], 4)[3] = false;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("drone-slot", tmp, alloc(<none>(alloc_array([missing expr], 4)), true), null);
      }
    }
  }

  function openSelectItem(_: Bool) {
    // get_game@8357
    // check@14
    if (ent.$SpaceBase.check(this.warehouse.parentState)) {
    }
    // closure capture
    <construct0>().0 = isOutput;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@27582
    // openSelectItemFilterDialog@27292
  }
}

static function <none>(it: ent.SpaceBase, _: st.ItemAmount): Bool {
  // isItemUsedInBaseFactories@27570
  return isItemUsedInBaseFactories(it, reg1);
}

static function <none>(it: other, _: st.ItemAmount): Bool {
  // isItemInBaseStorage@27572
  return isItemInBaseStorage(it.0, it.1, reg1);
}

static function <none>(_: ui.win.b.WarehouseRouteFilter) {
  // getWindow@8358
  reg0.getWindow(null).lineHeight();
}

static function <none>(_: ui.win.b.WarehouseRouteFilter) {
  // openSelectItem@27576
  reg0.openSelectItem(true);
}

static function <none>(_: ui.win.b.WarehouseRouteFilter) {
  // getWindow@8358
  reg0.getWindow(null).lineHeight();
}

static function <none>(_: ui.win.b.WarehouseRouteFilter) {
  // openSelectItem@27576
  reg0.openSelectItem(false);
}

static function <none>(it: other, _: st.ItemBase) {
  if (it.0) {
    it.1.outputItem = reg1;
  } else {
    it.1.inputItem = reg1;
  }
  // rebuild@15473
  it.1.rebuild();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.WarehouseRouteFilter {
  return new ui.win.b.WarehouseRouteFilter@19696(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  reg0.0();
  // math_round@16697
  // set_maxHeight@8332
}

static function <none>(val: other, _: Int): Bool {
  var count = if (val.1.isPlayer) {
    reg1 - val.0.count;
  } else {
    val.0.count - reg1;
  };
  // canTransfer@26899
  return val.1.view.canTransfer(val.0.it, count);
}

static function <none>(val: other, prev: Int, _: Int) {
  val.1.enableAutoRebuildAfterSeconds = $Const.NumberPushTimeDelay * 1.1;
  val.1.autoRebuild = false;
  var count = if (val.1.isPlayer) {
    prev - reg2;
  } else {
    reg2 - prev;
  };
  // transfer@26900
  val.1.view.transfer(val.0.it, count);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.WarehouseStorage {
  return new ui.win.b.WarehouseStorage@18957(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

