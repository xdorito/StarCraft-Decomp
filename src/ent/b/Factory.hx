// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$Factory extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    this.blueprint = null;
    // __constructor__@21493
    __constructor__(this, base, kind);
    // set_inputStorage@21530
    if (this. == null) {
    }
    // set_outputStorage@21533
    // getClass@15771
    if (getClass(this) == ent.b.$Factory) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: ent.b.Factory) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_currentCraft@21495
    // set_inputStorage@21530
    // set_outputStorage@21533
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    var v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
      null;
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@6700
      doUnserialize(__ctx);
    };
    // set_blueprint@21536
  }

  dynamic function doSerialize(__this: ent.b.Factory) {
    // addInt64@5123
    __ctx.addInt64(__this.currentCraft);
    if (__this.inputStorage == null) {
    } else {
      if (__this.inputStorage. == null) {
        __this.inputStorage. = __this.inputStorage;
      }
    }
    __ctx.input(__this.inputStorage);
    if (__this.outputStorage == null) {
    } else {
      if (__this.outputStorage. == null) {
        __this.outputStorage. = __this.outputStorage;
      }
    }
    __ctx.input(__this.outputStorage);
    var v = __this.blueprint;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    }
  }
}

class ent.b.Factory extends ent.b.ProductionBuilding {
  var currentCraft: other;
  var inputStorage: st.Storage;
  var outputStorage: st.Storage;
  var blueprint: st.ItemBase;
  var cachedStorageConfig: hl.types.ArrayObj;
  var cachedInputItems: hl.types.ArrayObj;
  var cachedOutputItems: hl.types.ArrayObj;
  static var __clid: Int;

  static function __constructor__(base: ent.b.Factory, kind: ent.SpaceBase, _: <none>) {
    this.blueprint = null;
    // __constructor__@21493
    __constructor__(this, base, kind);
    // set_inputStorage@21530
    if (this. == null) {
    }
    // set_outputStorage@21533
    // getClass@15771
    if (getClass(this) == ent.b.$Factory) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.Factory) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_currentCraft@21495
    // set_inputStorage@21530
    // set_outputStorage@21533
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    var v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
      null;
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@6700
      doUnserialize(__ctx);
    };
    // set_blueprint@21536
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.Factory) {
    // addInt64@5123
    __ctx.addInt64(__this.currentCraft);
    if (__this.inputStorage == null) {
    } else {
      if (__this.inputStorage. == null) {
        __this.inputStorage. = __this.inputStorage;
      }
    }
    __ctx.input(__this.inputStorage);
    if (__this.outputStorage == null) {
    } else {
      if (__this.outputStorage. == null) {
        __this.outputStorage. = __this.outputStorage;
      }
    }
    __ctx.input(__this.outputStorage);
    var v = __this.blueprint;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    }
  }

  function get_craft(): other {
    // get@1734
    return get(this.currentCraft);
  }

  function set_currentCraft(_: other): other {
    this.productionTime = -1;
    this.cachedStorageConfig = null;
    this.cachedInputItems = null;
    this.cachedOutputItems = null;
    if (this.currentCraft != c) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    this.currentCraft = c;
    return c;
  }

  function postInit(): Bool {
    // closure : syncServerRegularUpdate@5087
    this.inputStorage.onModified = this.syncServerRegularUpdate;
    // closure : syncServerRegularUpdate@5087
    this.outputStorage.onModified = this.syncServerRegularUpdate;
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    if (null != null) {
      // closure : syncServerRegularUpdate@5087
      // registerFluidTankModifiedCallback@17178
      null.registerFluidTankModifiedCallback(this.syncServerRegularUpdate);
    }
    return true;
  }

  function onRemove() {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    if (null != null) {
      // closure : syncServerRegularUpdate@5087
      // unregisterFluidTankModifiedCallback@17179
      null.unregisterFluidTankModifiedCallback(this.syncServerRegularUpdate);
    }
    // onRemove@5723
    this.onRemove();
  }

  function hasInteraction(): Bool {
    return true;
  }

  function activate() {
    // activate@5370
    this.activate();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (null == null) {
    } else {
      // closure : <none>@28306
    }
    // getWindow@13701
    var currentWindow = get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.b.$FactoryView, null.<none>);
    if (currentWindow != null) {
      if (currentWindow != null) {
        if (currentWindow.parent != null) {
          currentWindow.parent.visible(currentWindow);
        }
      }
    }
  }

  function getStatus(): other {
    // getStatus@5741
    var status = this.getStatus();
    if (status == [unknown enum variant]) {
      if (this.isCraftSet()) {
        // get@1734
        // getOutputItems@20635
        var outputs = getOutputItems(get(this.currentCraft));
        var o = new haxe.iterators.ArrayIterator@8845(outputs);
        while (o.hasNext()) {
          o = o.next();
          // isType@6650
          if (o.it.isType("Fluid")) {
            // check@14
            if (ent.$SpaceBase.check(this.parentState)) {
            }
            // getKind@6667
            // getRemainingFluidCapacity@17184
            var remaining = null.getRemainingFluidCapacity(o.it.getKind());
            if (o.count > remaining) {
              return Custom($Texts.building_no_cistern, 1);
            }
          }
        }
      }
    }
    return status;
  }

  function getStorageConfig(): hl.types.ArrayObj {
    if (this.cachedStorageConfig != null) {
      return this.cachedStorageConfig;
    }
    var inputItemAllow = if (this.isCraftSet()) {
      // alloc_array@333
      // <none>@334
      // get@1734
      while (get(this.currentCraft).inputs.length > 0) {
        if (get(this.currentCraft).inputs.length <= 0) {
        }
        0++;
        // push@64
      }
      Kind(<none>(alloc_array([missing expr], 0)));
    } else {
      [unknown enum variant];
    };
    var outputItemAllow = if (this.isCraftSet()) {
      // alloc_array@333
      // <none>@334
      // get@1734
      while (get(this.currentCraft).outputs.length > 0) {
        if (get(this.currentCraft).outputs.length <= 0) {
        }
        0++;
        // push@64
      }
      Kind(<none>(alloc_array([missing expr], 0)));
    } else {
      [unknown enum variant];
    };
    // alloc_array@333
    // getName@5656
    new dynobj@10325()["name"] = this.getName();
    new dynobj@10325()["s"] = this.inputStorage;
    new dynobj@10325()["allowInput"] = inputItemAllow;
    new dynobj@10325()["allowOutput"] = [unknown enum variant];
    new dynobj@10325()["droneInput"] = inputItemAllow;
    alloc_array([missing expr], 2)[0] = new dynobj@10325();
    // getName@5656
    new dynobj@10325()["name"] = this.getName();
    new dynobj@10325()["s"] = this.outputStorage;
    new dynobj@10325()["allowInput"] = outputItemAllow;
    new dynobj@10325()["allowOutput"] = outputItemAllow;
    new dynobj@10325()["droneOutput"] = outputItemAllow;
    alloc_array([missing expr], 2)[1] = new dynobj@10325();
    // <none>@334
    this.cachedStorageConfig = <none>(alloc_array([missing expr], 2));
    return <none>(alloc_array([missing expr], 2));
  }

  function getDroneRouteState(isRouteFrom: st.ItemBase, _: Bool): other {
    if (this.inputStorage != null) {
    }
    if (this.outputStorage == null) {
      return [unknown enum variant];
    }
    if (isRouteFrom) {
      if (this.cachedOutputItems == null) {
        // get@1734
        // getOutputItems@20635
        this.cachedOutputItems = getOutputItems(get(this.currentCraft));
      }
      while (this.cachedOutputItems.length > 0) {
        if (this.cachedOutputItems.length <= 0) {
        }
        0++;
        if (this.cachedOutputItems.array[0].it.inf(routeItem)) {
          break;
        }
      }
      if (!true) {
        return [unknown enum variant];
      }
      // consumableCount@7141
      if (this.outputStorage.consumableCount(routeItem) == 0) {
        return [unknown enum variant];
      }
    } else {
      if (this.cachedInputItems == null) {
        // get@1734
        // getInputItems@20634
        this.cachedInputItems = getInputItems(get(this.currentCraft));
      }
      while (this.cachedInputItems.length > 0) {
        if (this.cachedInputItems.length <= 0) {
        }
        0++;
        if (this.cachedInputItems.array[0].it.inf(routeItem)) {
          break;
        }
      }
      if (!true) {
        return [unknown enum variant];
      }
      if (this.inputStorage.<field48>(routeItem) <= 0) {
        return [unknown enum variant];
      }
    }
    return [unknown enum variant];
  }

  function getDismantleResult(): hl.types.ArrayObj {
    // getDismantleResult@5769
    var items = this.getDismantleResult();
    if (this.blueprint != null) {
      // add@20254
      add(items, this.blueprint, null);
    }
    return items;
  }

  function canWork(): Bool {
    // canWork@5754
    if (!this.canWork()) {
      return false;
    }
    if (!this.isCraftSet()) {
      return false;
    }
    // isInputStorageMissing@21513
    if (this.isInputStorageMissing(null)) {
      return false;
    }
    // isOutputStorageFull@21514
    if (this.isOutputStorageFull()) {
      return false;
    }
    return true;
  }

  function isPending(): Bool {
    if (!this.isCraftSet()) {
      return false;
    }
    // isInputStorageMissing@21513
    if (this.isInputStorageMissing(null)) {
      return true;
    }
    // isOutputStorageFull@21514
    if (this.isOutputStorageFull()) {
      return true;
    }
    // isPending@5757
    return this.isPending();
  }

  function getPowerUsage(): Float {
    // getEnergyCost@20631
    return getEnergyCost(this.currentCraft);
  }

  function getProduceTime(): Float {
    if (!this.isCraftSet()) {
      return 0;
    }
    // getAttribute@5722
    var factor = this.getAttribute("ProduceTimeFactor");
    if (factor == 0) {
      factor = 1;
    }
    // getAttribute@5722
    var baseTime = if (this.getAttribute("UseManualCraftingTime") != 0) {
      // get@1734
      // getManualTime@20628
      getManualTime(get(this.currentCraft));
    } else {
      // get@1734
      // getAutoTime@20629
      getAutoTime(get(this.currentCraft));
    };
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    return baseTime * factor * get_value(st.$State.CURRENT_MODE).0.state.globalProduceTimeFactor;
  }

  function produce() {
    var bad = false;
    // get@1734
    while (get(this.currentCraft).inputs.length > 0) {
      reg7++;
      if (get(this.currentCraft).inputs.length <= 0) {
        var i = null;
      }
      i = get(this.currentCraft).inputs.array[0];
      // isItemOfType@20588
      if (isItemOfType(i.item, "Fluid")) {
        // check@14
        if (ent.$SpaceBase.check(this.parentState)) {
        }
        // consumeFluid@17181
        if (!null.consumeFluid(i.item, i.qty)) {
          bad = true;
        }
      }
      if (i.item == null) {
      }
      // getCache@17608
      // tryConsume@7146
      if (!this.inputStorage.tryConsume(getCache(i.item), i.qty)) {
        bad = true;
      }
    }
    if (bad) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Invalid produce()");
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Invalid produce()", false, new dynobj@10325(), null, null);
      return;
    }
    // get@1734
    while (get(this.currentCraft).outputs.length > 0) {
      reg8++;
      if (get(this.currentCraft).outputs.length <= 0) {
        var o = null;
      }
      o = get(this.currentCraft).outputs.array[0];
      // isItemOfType@20588
      if (isItemOfType(o.item, "Fluid")) {
        // check@14
        if (ent.$SpaceBase.check(this.parentState)) {
        }
        // storeFluid@17182
        null.storeFluid(o.item, o.qty);
      }
      if (o.item == null) {
      }
      // getCache@17608
      if (o.qty == null) {
      }
      // store@7144
      this.outputStorage.store(getCache(o.item), o.qty);
    }
    // giveTechXP@21509
    this.giveTechXP();
  }

  function giveTechXP() {
    if (this.configFlags && 1 << 9 != 0) {
      // check@14
      if (ent.$SpaceBase.check(this.parentState)) {
      }
      // get@1734
      if (get(this.currentCraft).props.craftTimeFactor != null) {
      }
      // onItemsCrafted@17131
      null.onItemsCrafted(1);
    }
  }

  function isCraftSet(): Bool {
    if (this.currentCraft != 0) {
    }
    return false;
  }

  function getBlueprint(): st.ItemBase {
    return this.blueprint;
  }

  function isCraftCompatible(_: other): Bool {
    // getTag@5655
    var cat = this.getTag(2, null);
    if (craft.where != cat) {
      if (cat == "Workshop_Factory") {
      }
    }
    if (craft.where != "Workshop_Atelier") {
    }
    return true;
  }

  function isInputStorageMissing(_: other): Bool {
    if (c == null) {
      // get@1734
      c = get(this.currentCraft);
    }
    if (c == null) {
      return false;
    }
    while (c.inputs.length > 0) {
      reg8++;
      if (c.inputs.length <= 0) {
        var i = null;
      }
      i = c.inputs.array[0];
      // isItemOfType@20588
      if (isItemOfType(i.item, "Fluid")) {
        // check@14
        if (ent.$SpaceBase.check(this.parentState)) {
        }
        // getAvailableFluidQuantity@17183
        if (i.qty != null) {
        }
        if (1 > null.getAvailableFluidQuantity(i.item)) {
          return true;
        }
      }
      if (this.inputStorage != null) {
        if (i.item == null) {
        }
        // getCache@17608
        // consumableCount@7141
        if (i.qty != null) {
        }
        if (1 > this.inputStorage.consumableCount(getCache(i.item))) {
        }
      }
      if (true) {
        return true;
      }
    }
    return false;
  }

  function isOutputStorageFull(): Bool {
    var outputWeight = 0;
    // get@1734
    if (get(this.currentCraft) != null) {
      // get@1734
      while (get(this.currentCraft).outputs.length > 0) {
        reg6++;
        if (get(this.currentCraft).outputs.length <= 0) {
          var o = null;
        }
        o = get(this.currentCraft).outputs.array[0];
        // isItemOfType@20588
        if (isItemOfType(o.item, "Fluid")) {
          // check@14
          if (ent.$SpaceBase.check(this.parentState)) {
          }
          // getRemainingFluidCapacity@17184
          var remaining = null.getRemainingFluidCapacity(o.item);
          if (o.qty != null) {
          }
          if (1 > remaining) {
            return true;
          }
        }
        // get_item@1800
        if (o.qty != null) {
        }
        outputWeight = outputWeight + get_item(o).storage * 1;
      }
    }
    // storableWeight@7142
    return false;
  }

  function doSelectCraft(_: <none>) {
    // getPlayer@5073
    var p = this.getPlayer();
    if (p.storage == null) {
    } else {
      if (p.storage. == null) {
        p.storage. = p.storage;
      }
    }
    // getContent@7134
    // storeAll@22109
    if (p.storage == null) {
    } else {
      if (p.storage. == null) {
        p.storage. = p.storage;
      }
    }
    // getContent@7134
    // storeAll@22109
    // clear@7143
    this.inputStorage.clear();
    // clear@7143
    this.outputStorage.clear();
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // getService@12765
    // removeAllDroneRoutesTransferringTo@16939
    reg17.getService(st.service.$Deploy).removeAllDroneRoutesTransferringTo(this, null);
    // fromKind@1736
    // set_currentCraft@21495
    // set_progressTime@21481
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // set_lastSyncTime@21468
    // syncServerRegularUpdate@5087
    this.syncServerRegularUpdate();
  }

  function selectCraft__impl(_: <none>): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    // allowConfig@5712
    if (!this.allowConfig(p)) {
      return false;
    }
    // fromKind@1736
    if (fromKind(id) == this.currentCraft) {
      return false;
    }
    if (id != null) {
      // isKnownCraft@11381
      if (!p.progress.isKnownCraft(id, null)) {
        return false;
      }
    }
    // get@532
    // isCraftCompatible@21512
    if (!this.isCraftCompatible($Data.craft.byId.get(id))) {
      return false;
    }
    // doSelectCraft@21515
    this.doSelectCraft(id);
    return true;
  }

  function setBlueprint__impl(_: st.ItemBase): Bool {
    // getPlayer@5073
    var player = this.getPlayer();
    // allowConfig@5712
    if (!this.allowConfig(player)) {
      return false;
    }
    if (newBlueprint == null) {
      if (this.blueprint == null) {
        return false;
      }
      // store@7144
      player.storage.store(this.blueprint, 1);
      // set_blueprint@21536
      // doSelectCraft@21515
      this.doSelectCraft(null);
    } else {
      if (newBlueprint.inf(this.blueprint)) {
        // doSelectCraft@21515
        this.doSelectCraft(this.blueprint.<field4>().id);
        return true;
      }
      var bpCraft = newBlueprint.<field4>();
      if (bpCraft == null) {
        return false;
      }
      // isCraftCompatible@21512
      if (!this.isCraftCompatible(bpCraft)) {
        return false;
      }
      // tryConsume@7146
      if (!player.storage.tryConsume(newBlueprint, 1)) {
        return false;
      }
      if (this.blueprint != null) {
        // store@7144
        player.storage.store(this.blueprint, 1);
      }
      // set_blueprint@21536
      // doSelectCraft@21515
      this.doSelectCraft(bpCraft.id);
    }
    return true;
  }

  function takeAll__impl() {
    // getPlayer@5073
    var p = this.getPlayer();
    if (p.storage == null) {
    } else {
      if (p.storage. == null) {
        p.storage. = p.storage;
      }
    }
    // getContent@7134
    // storeAll@22109
    // clear@7143
    this.outputStorage.clear();
  }

  function addIngredients__impl() {
    if (!this.isCraftSet()) {
      return;
    }
    // getPlayer@5073
    var p = this.getPlayer();
    var items = _hx_new();
    // get@1734
    while (get(this.currentCraft).inputs.length > 0) {
      reg10++;
      if (get(this.currentCraft).inputs.length <= 0) {
        var i = null;
      }
      i = get(this.currentCraft).inputs.array[0];
      if (i.item == null) {
        var it = null;
      }
      // getCache@17608
      it = getCache(i.item);
      // consumableCount@7141
      if (p.storage.consumableCount(it) > this.inputStorage.<field48>(it)) {
        var count = this.inputStorage.<field48>(it);
      }
      count = p.storage.consumableCount(it);
      // add@20254
      add(items, it, count);
    }
    if (p.storage == null) {
    } else {
      if (p.storage. == null) {
        p.storage. = p.storage;
      }
    }
    // consumeAll@23667
    if (this.inputStorage == null) {
    } else {
      if (this.inputStorage. == null) {
        this.inputStorage. = this.inputStorage;
      }
    }
    // storeAll@22109
    // syncServerUpdate@5086
    this.syncServerUpdate();
  }

  function getCLID(): Int {
    return ent.b.$Factory.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@21472
    this.serialize(__ctx);
    // doSerialize@21549
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@21473
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$Factory.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@21474
    this.markReferences(mark, from);
    if (this.inputStorage != null) {
      this.inputStorage.__bits1(mark, from);
    }
    if (this.outputStorage != null) {
      this.outputStorage.__bits1(mark, from);
    }
    if (this.blueprint != null) {
      this.blueprint.<field19>(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@21475
    this.clearReferences(mark);
    if (this.inputStorage != null) {
      if (this.inputStorage.__mark && -2147483648 != 0) {
        // set_inputStorage@21530
      } else {
        this.inputStorage.__bits2(mark);
      }
    }
    if (this.outputStorage != null) {
      if (this.outputStorage.__mark && -2147483648 != 0) {
        // set_outputStorage@21533
      } else {
        this.outputStorage.__bits2(mark);
      }
    }
    if (this.blueprint != null) {
      this.blueprint.<field20>(mark);
    }
  }

  function unserializeInit() {
    // unserializeInit@21476
    this.unserializeInit();
    // set_blueprint@21536
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@21477
    this.unserialize(__ctx);
    // doUnserialize@21550
    doUnserialize(__ctx, this);
  }

  function __net_mark_currentCraft(_: other): other {
    if (this.currentCraft != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    return v;
  }

  function get_networkPropCurrentCraft(): Int {
    return 15;
  }

  function __net_mark_inputStorage(_: st.Storage): st.Storage {
    if (this.inputStorage != v) {
      // networkSetBit@5031
      this.networkSetBit(16);
    }
    return v;
  }

  function set_inputStorage(_: st.Storage): st.Storage {
    if (this.inputStorage != v) {
      // networkSetBit@5031
      this.networkSetBit(16);
    }
    this.inputStorage = v;
    return v;
  }

  function get_networkPropInputStorage(): Int {
    return 16;
  }

  function __net_mark_outputStorage(_: st.Storage): st.Storage {
    if (this.outputStorage != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
    }
    return v;
  }

  function set_outputStorage(_: st.Storage): st.Storage {
    if (this.outputStorage != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
    }
    this.outputStorage = v;
    return v;
  }

  function get_networkPropOutputStorage(): Int {
    return 17;
  }

  function __net_mark_blueprint(_: st.ItemBase): st.ItemBase {
    if (this.blueprint != v) {
      // networkSetBit@5031
      this.networkSetBit(18);
    }
    return v;
  }

  function set_blueprint(_: st.ItemBase): st.ItemBase {
    if (this.blueprint != v) {
      // networkSetBit@5031
      this.networkSetBit(18);
    }
    this.blueprint = v;
    return v;
  }

  function get_networkPropBlueprint(): Int {
    return 18;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@21486
        this.networkSetBitCond(b);
      case 15:
        // networkSetBit@5031
        this.networkSetBit(15);
      case 16:
        // networkSetBit@5031
        this.networkSetBit(16);
      case 17:
        // networkSetBit@5031
        this.networkSetBit(17);
      case 18:
        // networkSetBit@5031
        this.networkSetBit(18);
    }
  }

  function selectCraft(onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        var fieldName = this.networkGetName(6, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 6);
      // closure : <none>@28307
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(id);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>));
      }
      return;
    }
    // selectCraft__impl@21516
    var _v = this.selectCraft__impl(id);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function setBlueprint(onResult: st.ItemBase, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 7, this.__host.self.ownerObject)) {
        var fieldName = this.networkGetName(7, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 7);
      // closure : <none>@28308
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, onResult.<none>.<none>)) {
          continue;
        }
        if (newBlueprint == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, onResult.<none>.<none>));
      }
      return;
    }
    // setBlueprint__impl@21517
    var _v = this.setBlueprint__impl(newBlueprint);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function takeAll() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 8, this.__host.self.ownerObject)) {
        var fieldName = this.networkGetName(8, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 8);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, null));
      }
      return;
    }
    // takeAll__impl@21518
    this.takeAll__impl();
  }

  function addIngredients() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 9, this.__host.self.ownerObject)) {
        var fieldName = this.networkGetName(9, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 9);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 9, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 9, null));
      }
      return;
    }
    // addIngredients__impl@21519
    this.addIngredients__impl();
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@21487
    this.networkFlush(ctx);
    if (b1 && 32768 != 0) {
      // addInt64@5123
      ctx.addInt64(this.currentCraft);
    }
    if (b1 && 65536 != 0) {
      if (this.inputStorage == null) {
      } else {
        if (this.inputStorage. == null) {
          this.inputStorage. = this.inputStorage;
        }
      }
      ctx.input(this.inputStorage);
    }
    if (b1 && 131072 != 0) {
      if (this.outputStorage == null) {
      } else {
        if (this.outputStorage. == null) {
          this.outputStorage. = this.outputStorage;
        }
      }
      ctx.input(this.outputStorage);
    }
    if (b1 && 262144 != 0) {
      var v = this.blueprint;
      if (v == null) {
        // addByte@5118
        ctx.addByte(0);
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@21488
    this.networkSync(ctx);
    if (this.__bits1 && 32768 != 0) {
      this.__host.isSyncingProperty = 15;
      // getInt64@362
      ctx.inPos = ctx.inPos + 8;
      var v1 = ctx.input.getInt64(ctx.inPos);
      // set_currentCraft@21495
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 65536 != 0) {
      this.__host.isSyncingProperty = 16;
      // set_inputStorage@21530
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 131072 != 0) {
      this.__host.isSyncingProperty = 17;
      // set_outputStorage@21533
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 262144 != 0) {
      this.__host.isSyncingProperty = 18;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      var v0 = if (ctx.input.get(ctx.inPos) == 0) {
        null;
      } else {
        ctx.inPos--;
        ctx.inPos = ctx.inPos;
        // doUnserialize@6700
        doUnserialize(ctx);
      };
      // set_blueprint@21536
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@21489
    var mask = this.getVisibilityMask(groups) || 491520;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (6 > __id) {
      // networkRPC@5795
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var id = null;
        // getString@5142
        var v0 = __ctx.getString();
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 6, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // selectCraft__impl@21516
        var result = this.selectCraft__impl(v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 7:
        var newBlueprint = null;
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 7, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // setBlueprint__impl@21517
        result = this.setBlueprint__impl(v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 8:
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 8, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // takeAll__impl@21518
        this.takeAll__impl();
      case 9:
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 9, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // addIngredients__impl@21519
        this.addIngredients__impl();
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5796
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PStruct("st.ItemBase");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    return schema;
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (15 > id) {
      // networkGetName@21490
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "currentCraft";
        return "inputStorage";
        return "outputStorage";
        return "blueprint";
        return "selectCraft";
        return "setBlueprint";
        return "takeAll";
        return "addIngredients";
    }
  }
}

class ent.b.$IngredientsStorage extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(_: ent.b.Factory) {
    // set_factory@28297
    if (factory == null) {
    } else {
      if (factory. == null) {
        factory. = factory;
      }
    }
    // __constructor__@7191
    __constructor__(this, [unknown enum variant], factory);
    // getClass@15771
    if (getClass(this) == ent.b.$IngredientsStorage) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: ent.b.IngredientsStorage) {
    if (__this.factory == null) {
    } else {
      if (__this.factory. == null) {
        __this.factory. = __this.factory;
      }
    }
    __ctx.input(__this.factory);
  }

  dynamic function doUnserialize(__this: ent.b.IngredientsStorage) {
    // set_factory@28297
  }
}

class ent.b.IngredientsStorage extends st.Storage {
  var factory: ent.b.Factory;
  static var __clid: Int;

  static function __constructor__(factory: ent.b.IngredientsStorage, _: ent.b.Factory) {
    // set_factory@28297
    if (factory == null) {
    } else {
      if (factory. == null) {
        factory. = factory;
      }
    }
    // __constructor__@7191
    __constructor__(this, [unknown enum variant], factory);
    // getClass@15771
    if (getClass(this) == ent.b.$IngredientsStorage) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.IngredientsStorage) {
    if (__this.factory == null) {
    } else {
      if (__this.factory. == null) {
        __this.factory. = __this.factory;
      }
    }
    __ctx.input(__this.factory);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.IngredientsStorage) {
    // set_factory@28297
  }

  function storableCount(_: st.ItemBase): Int {
    if (!this.factory.<field130>()) {
      return 0;
    }
    // getAttribute@5722
    var capacityPerItem = this.factory.getAttribute("InputStorage");
    if (capacityPerItem == 0) {
      return 0;
    }
    // get@1734
    while (get(this.factory.currentCraft).inputs.length > 0) {
      reg13++;
      if (get(this.factory.currentCraft).inputs.length <= 0) {
        var input = null;
      }
      input = get(this.factory.currentCraft).inputs.array[0];
      // getKind@6667
      if (input.item == i.getKind()) {
        if (input.storageOverride) {
          // get_storage@6660
          capacityPerItem = input.qty * i.get_storage();
          break;
        }
      }
    }
    // getWeight@21680
    var weight = getWeight(this.content, i);
    // get_storage@6660
    return capacityPerItem - weight / i.get_storage();
  }

  function getCLID(): Int {
    return ent.b.$IngredientsStorage.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@7154
    this.serialize(__ctx);
    // doSerialize@28288
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@7155
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$IngredientsStorage.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@7156
    this.markReferences(mark, from);
    if (this.factory != null) {
      this.factory.__bits1(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@7157
    this.clearReferences(mark);
    if (this.factory != null) {
      if (this.factory.__mark && -2147483648 != 0) {
        // set_factory@28297
      } else {
        // clearReferences@21524
        this.factory.clearReferences(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@7159
    this.unserialize(__ctx);
    // doUnserialize@28304
    doUnserialize(__ctx, this);
  }

  function __net_mark_factory(_: ent.b.Factory): ent.b.Factory {
    if (this.factory != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    return v;
  }

  function set_factory(_: ent.b.Factory): ent.b.Factory {
    if (this.factory != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    this.factory = v;
    return v;
  }

  function get_networkPropFactory(): Int {
    return 3;
  }

  function networkSetBitCond(_: Int) {
    if (b == 3) {
      // networkSetBit@5031
      this.networkSetBit(3);
    } else {
      // networkSetBitCond@7165
      this.networkSetBitCond(b);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@7167
    this.networkFlush(ctx);
    if (b1 && 8 != 0) {
      if (this.factory == null) {
      } else {
        if (this.factory. == null) {
          this.factory. = this.factory;
        }
      }
      ctx.input(this.factory);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@7168
    this.networkSync(ctx);
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // set_factory@28297
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@7169
    var mask = this.getVisibilityMask(groups) || 8;
    return mask;
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (3 > id) {
      // networkGetName@7172
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    if (id == 3) {
      return "factory";
    }
    return null;
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

