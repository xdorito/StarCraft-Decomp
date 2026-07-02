// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$Generator extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: ent.b.Generator) {
    // addInt64@5123
    __ctx.addInt64(__this.fuel);
    if (__this.inputStorage == null) {
    } else {
      if (__this.inputStorage. == null) {
        __this.inputStorage. = __this.inputStorage;
      }
    }
    __ctx.input(__this.inputStorage);
    // addBool@5126
    __ctx.addBool(__this.pending);
  }

  dynamic function doUnserialize(__this: ent.b.Generator) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    __this.productionTime = -1;
    if (__this.fuel != v1) {
      // networkSetBit@5031
      __this.networkSetBit(15);
    }
    __this.fuel = v1;
    // set_inputStorage@24194
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_pending@24197
  }

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // __constructor__@21493
    __constructor__(this, base, kind);
    if (this. == null) {
    }
    // set_inputStorage@24194
    // getClass@15771
    if (getClass(this) == ent.b.$Generator) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.Generator extends ent.b.ProductionBuilding {
  var fuel: other;
  var inputStorage: st.Storage;
  var pending: Bool;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.Generator) {
    // addInt64@5123
    __ctx.addInt64(__this.fuel);
    if (__this.inputStorage == null) {
    } else {
      if (__this.inputStorage. == null) {
        __this.inputStorage. = __this.inputStorage;
      }
    }
    __ctx.input(__this.inputStorage);
    // addBool@5126
    __ctx.addBool(__this.pending);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.Generator) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    __this.productionTime = -1;
    if (__this.fuel != v1) {
      // networkSetBit@5031
      __this.networkSetBit(15);
    }
    __this.fuel = v1;
    // set_inputStorage@24194
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_pending@24197
  }

  static function __constructor__(base: ent.b.Generator, kind: ent.SpaceBase, _: <none>) {
    // __constructor__@21493
    __constructor__(this, base, kind);
    if (this. == null) {
    }
    // set_inputStorage@24194
    // getClass@15771
    if (getClass(this) == ent.b.$Generator) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function set_fuel(_: other): other {
    this.productionTime = -1;
    if (this.fuel != f) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    this.fuel = f;
    return f;
  }

  function patch(_: Function) {
    // patch@5077
    this.patch(afterInit);
    if (this.inputStorage == null) {
      if (this. == null) {
      }
      // set_inputStorage@24194
    }
  }

  function init() {
    // init@5716
    this.init();
    // closure : syncServerRegularUpdate@5087
    this.inputStorage.onModified = this.syncServerRegularUpdate;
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
      // closure : <none>@28311
    }
    // getWindow@13701
    var currentWindow = get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.b.$GeneratorView, null.<none>);
    if (currentWindow != null) {
      if (currentWindow != null) {
        if (currentWindow.parent != null) {
          currentWindow.parent.visible(currentWindow);
        }
      }
    }
  }

  function canWork(): Bool {
    // canWork@5754
    if (!this.canWork()) {
      return false;
    }
    if (this.fuel == 0) {
      return false;
    }
    if (!this.pending) {
      // hasEnoughFuel@24176
      if (!this.hasEnoughFuel()) {
        return false;
      }
    }
    return true;
  }

  function getStorageConfig(): hl.types.ArrayObj {
    if (this.fuel != 0) {
      // hasFluidFuel@24175
    }
    var input = if (this.hasFluidFuel()) {
      [unknown enum variant];
    } else {
      // get@1423
      // alloc_array@333
      if (get(this.fuel) != null) {
      }
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      Kind(<none>(alloc_array([missing expr], 1)));
    };
    // alloc_array@333
    // getName@5656
    new dynobj@10325()["name"] = this.getName();
    new dynobj@10325()["s"] = this.inputStorage;
    new dynobj@10325()["allowInput"] = input;
    new dynobj@10325()["allowOutput"] = [unknown enum variant];
    new dynobj@10325()["droneInput"] = input;
    alloc_array([missing expr], 1)[0] = new dynobj@10325();
    // <none>@334
    return <none>(alloc_array([missing expr], 1));
  }

  function getDroneRouteState(isRouteFrom: st.ItemBase, _: Bool): other {
    if (this.inputStorage == null) {
      return [unknown enum variant];
    }
    if (isRouteFrom) {
      return [unknown enum variant];
    }
    if (this.fuel == 0) {
      return [unknown enum variant];
    }
    // isGuid@6649
    if (!routeItem.isGuid(this.fuel)) {
      return [unknown enum variant];
    }
    if (this.inputStorage.<field48>(routeItem) <= 0) {
      return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  function hasFluidFuel(): Bool {
    if (this.fuel == 0) {
      return false;
    }
    // get@1423
    if (get(this.fuel) != null) {
    }
    // isItemOfType@20588
    return isItemOfType(null, "Fluid");
  }

  function hasEnoughFuel(): Bool {
    // hasFluidFuel@24175
    if (this.hasFluidFuel()) {
      // check@14
      if (ent.$SpaceBase.check(this.parentState)) {
      }
      // get@1423
      if (get(this.fuel) != null) {
      }
      // getAvailableFluidQuantity@17183
      if (null.getAvailableFluidQuantity(null) > 0) {
      }
      return false;
    }
    // isEmpty@7135
    return !this.inputStorage.isEmpty();
  }

  function getPowerProduction(): Float {
    if (this.enabled) {
      // canWork@24172
    }
    if (!this.canWork()) {
      return 0;
    }
    // getAttribute@5722
    return this.getAttribute("EnergyOffer");
  }

  function getPowerConsumption(): Float {
    // getAttribute@5722
    return this.getAttribute("FuelConsumption");
  }

  function start() {
    // start@21463
    this.start();
    // set_pending@24197
    // hasFluidFuel@24175
    if (this.hasFluidFuel()) {
      // check@14
      if (ent.$SpaceBase.check(this.parentState)) {
      }
      // get@1423
      if (get(this.fuel) != null) {
      }
      // consumeFluid@17181
    } else {
      // get@1423
      if (get(this.fuel) != null) {
      }
      if (null == null) {
      } else {
        // getCache@17608
      }
      // consume@7145
      this.inputStorage.consume(getCache(null), null);
    }
  }

  function getProduceTime(): Float {
    if (this.fuel == 0) {
      return 0;
    }
    // get@1423
    // getItemBuildingAttribute@20667
    // getPowerConsumption@24178
    return getItemBuildingAttribute(get(this.fuel), this.inf.id, "FuelConversion", null) / this.getPowerConsumption();
  }

  function produce() {
    // set_pending@24197
  }

  function addDebugHudInfo(_: ui.comp.hud.SpaceObjectHud): ui.comp.hud.SpaceObjectHud {
    // addDebugHudInfo@5720
    hud = this.addDebugHudInfo(hud);
    var debugText = new ui.comp.FmtText@1123(hud);
    // closure capture
    <construct0>().0 = debugText;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@28312
    // registerBind@8360
    hud.registerBind((_: other) -> {
      // getPowerProduction@24177
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
    });
    return hud;
  }

  function selectFuel__impl(_: <none>): Bool {
    // fromKind@1425
    if (fromKind(id) == this.fuel) {
      return false;
    }
    // get@532
    // isCompatibleWithBuilding@24224
    if (!isCompatibleWithBuilding($Data.item.byId.get(id), this.inf.id)) {
      return false;
    }
    // getPlayer@5073
    var p = this.getPlayer();
    // allowConfig@5712
    if (!this.allowConfig(p)) {
      return false;
    }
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
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // getService@12765
    // removeAllDroneRoutesTransferringTo@16939
    get_value(st.$State.CURRENT_MODE).0.state.getService(st.service.$Deploy).removeAllDroneRoutesTransferringTo(this, null);
    // fromKind@1425
    this.productionTime = -1;
    if (this.fuel != fromKind(id)) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    this.fuel = fromKind(id);
    // set_pending@24197
    // syncServerRegularUpdate@5087
    this.syncServerRegularUpdate();
    return true;
  }

  function addAllFuel__impl() {
    if (this.fuel == 0) {
      return;
    }
    // getPlayer@5073
    var p = this.getPlayer();
    var items = _hx_new();
    // get@1423
    if (get(this.fuel) != null) {
    }
    var fuelIt = if (null == null) {
      null;
    } else {
      // getCache@17608
      getCache(null);
    };
    // consumableCount@7141
    var count = if (p.storage.consumableCount(fuelIt) > this.inputStorage.<field48>(fuelIt)) {
      this.inputStorage.<field48>(fuelIt);
    } else {
      p.storage.consumableCount(fuelIt);
    };
    // add@20254
    add(items, fuelIt, count);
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
  }

  function getCLID(): Int {
    return ent.b.$Generator.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@21472
    this.serialize(__ctx);
    // doSerialize@24208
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
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$Generator.__clid);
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
        // set_inputStorage@24194
      } else {
        this.inputStorage.__bits2(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@21477
    this.unserialize(__ctx);
    // doUnserialize@24209
    doUnserialize(__ctx, this);
  }

  function __net_mark_fuel(_: other): other {
    if (this.fuel != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    return v;
  }

  function get_networkPropFuel(): Int {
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

  function __net_mark_pending(_: Bool): Bool {
    if (this.pending != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
    }
    return v;
  }

  function set_pending(_: Bool): Bool {
    if (this.pending != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
    }
    this.pending = v;
    return v;
  }

  function get_networkPropPending(): Int {
    return 17;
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
    }
  }

  function selectFuel(onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@24207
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
      // closure : <none>@28313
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
    // selectFuel__impl@24183
    var _v = this.selectFuel__impl(id);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function addAllFuel() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 7, this.__host.self.ownerObject)) {
        // networkGetName@24207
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, null));
      }
      return;
    }
    // addAllFuel__impl@24184
    this.addAllFuel__impl();
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@21487
    this.networkFlush(ctx);
    if (b1 && 32768 != 0) {
      // addInt64@5123
      ctx.addInt64(this.fuel);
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
      // addBool@5126
      ctx.addBool(this.pending);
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
      this.productionTime = -1;
      if (this.fuel != v1) {
        // networkSetBit@5031
        this.networkSetBit(15);
      }
      this.fuel = v1;
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 65536 != 0) {
      this.__host.isSyncingProperty = 16;
      // set_inputStorage@24194
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 131072 != 0) {
      this.__host.isSyncingProperty = 17;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_pending@24197
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@21489
    var mask = this.getVisibilityMask(groups) || 229376;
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
        // selectFuel__impl@24183
        var result = this.selectFuel__impl(v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 7:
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
        // addAllFuel__impl@24184
        this.addAllFuel__impl();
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
        return "fuel";
        return "inputStorage";
        return "pending";
        return "selectFuel";
        return "addAllFuel";
    }
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: other) {
  // getPowerProduction@24177
  // ftos@618
  // __alloc__@16
  // __add__@21
  // set_text@8414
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

