// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$ShuttlePad extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: ent.b.ShuttlePad) {
    // getString@5142
    // set_padName@26360
  }

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // __constructor__@26338
    __constructor__(this, base, kind);
    // generateUniqueName@26343
    // set_padName@26360
    // getClass@15771
    if (getClass(this) == ent.b.$ShuttlePad) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function isValidName(): Bool {
    // trim@15799
    if (trim(name) != "") {
    }
    if (256 > name.length) {
    }
    return false;
  }

  dynamic function doSerialize(__this: ent.b.ShuttlePad) {
    // addString@5139
    __ctx.addString(__this.padName);
  }
}

class ent.b.ShuttlePad extends ent.b.Warehouse {
  var padName: <none>;
  var gfxManager: gfx.SpaceShuttleManager;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.ShuttlePad) {
    // getString@5142
    // set_padName@26360
  }

  static function __constructor__(base: ent.b.ShuttlePad, kind: ent.SpaceBase, _: <none>) {
    // __constructor__@26338
    __constructor__(this, base, kind);
    // generateUniqueName@26343
    // set_padName@26360
    // getClass@15771
    if (getClass(this) == ent.b.$ShuttlePad) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function isValidName(name: <none>): Bool {
    // trim@15799
    if (trim(name) != "") {
    }
    if (256 > name.length) {
    }
    return false;
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.ShuttlePad) {
    // addString@5139
    __ctx.addString(__this.padName);
  }

  function init() {
    // init@5716
    this.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      if (this.gfxManager != null) {
        // remove@26370
        this.gfxManager.remove();
      }
      this.gfxManager = new gfx.SpaceShuttleManager@5393(this);
    }
  }

  function dispose() {
    // dispose@5718
    this.dispose();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      if (this.gfxManager != null) {
        // remove@26370
        this.gfxManager.remove();
        this.gfxManager = null;
      }
    }
  }

  function clientRegularUpdate(_: Float) {
    if (this.gfxManager != null) {
      // regularUpdate@26372
      this.gfxManager.regularUpdate();
    }
  }

  function update(_: Float) {
    if (this.gfxManager != null) {
      // update@26373
      this.gfxManager.update(dt);
    }
  }

  function generateUniqueName(_: ent.SpaceBase): <none> {
    // getExistingNames@26344
    var existingNames = this.getExistingNames(base);
    // __add__@21
    // generateIncrementName@20786
    var newName = generateIncrementName(this.inf.name + " ", existingNames);
    // contains@73
    if (!existingNames.contains(newName)) {
      return newName;
    }
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Unreachable code reached");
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
    logError("spacecraft", getVersion(), "Unreachable code reached", false, new dynobj@10325(), null, null);
    return "Error";
  }

  function getExistingNames(_: ent.SpaceBase): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var existingNames = <none>(alloc_array([missing expr], 0));
    if (base.buildings == null) {
    }
    while (base.buildings.array.length > 0) {
      reg10++;
      if (base.buildings.array.length <= 0) {
        var b = null;
      }
      b = base.buildings.array.array[0];
      // check@14
      if (ent.b.$ShuttlePad.check(b)) {
        var sp = b;
      }
      sp = null;
      if (sp != null) {
        if (sp != this) {
          // push@64
        }
      }
    }
    return existingNames;
  }

  function activate() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (null == null) {
    } else {
      // closure : <none>@28372
    }
    // getWindow@13701
    var currentWindow = get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.b.$ShuttlePadView, null.<none>);
    if (currentWindow != null) {
      if (currentWindow != null) {
        if (currentWindow.parent != null) {
          currentWindow.parent.visible(currentWindow);
        }
      }
    }
  }

  function getStorageConfig(): hl.types.ArrayObj {
    // alloc_array@333
    // getName@5656
    alloc_array([missing expr], 1)[0] = {allowInput: [unknown enum variant], allowOutput: [unknown enum variant], droneInput: [unknown enum variant], droneOutput: [unknown enum variant], name: this.getName(), s: this.storage};
    // <none>@334
    return <none>(alloc_array([missing expr], 1));
  }

  function getMaxSlots(): Int {
    // getAttribute@5722
    return this.getAttribute("ShuttleSlots");
  }

  function rename__impl(_: <none>): Bool {
    if (newName == this.padName) {
      return true;
    }
    // isValidName@26407
    if (!isValidName(newName)) {
      return false;
    }
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // getExistingNames@26344
    // contains@73
    if (this.getExistingNames(null).contains(newName)) {
      return false;
    }
    // set_padName@26360
    return true;
  }

  function abandon() {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // cancelRoutesForPadRemoval@17448
    null.spaceRoutes.cancelRoutesForPadRemoval(this, null);
    // abandon@5775
    this.abandon();
  }

  function dismantle(onDone: st.Player, _: Function) {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // closure capture
    <construct0>().0 = p;
    // closure capture
    <construct0>().1 = onDone;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@28373
    // cancelRoutesForPadRemoval@17448
    null.spaceRoutes.cancelRoutesForPadRemoval(this, (shuttleItems: other, _: hl.types.ArrayObj) -> {
      // closure capture
      <construct0>().0 = shuttleItems.1;
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@28374
      // _super_dismantle@26351
      shuttleItems.2._super_dismantle(shuttleItems.0, (items: other, _: hl.types.ArrayObj) -> {
        if (items.1 != null) {
          if (reg1 == null) {
            items = _hx_new();
          }
          // append@21683
          append(items, items.1);
        }
        items.0(items);
      });
    });
  }

  function _super_dismantle(onDone: st.Player, _: Function) {
    // dismantle@5770
    this.dismantle(p, onDone);
  }

  function checkCanDismantle(_: st.Player): other {
    // checkCanDismantle@5767
    var err = this.checkCanDismantle(p);
    if (err != null) {
      return err;
    }
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // getRoutesWithBuilding@17432
    var routes = null.spaceRoutes.getRoutesWithBuilding(this, true);
    while (routes.length > 0) {
      if (routes.length <= 0) {
        var r = null;
      }
      r = routes.array[0];
      0++;
      switch (r.state.constructorIndex) {
        case 0:
        case 2:
          // getName@5656
          return InvalidAction("Dismantle", "ShuttlePadTransit", {name: this.getName()});
          // isStationTrip@26928
          if (r.isStationTrip()) {
            // getName@5656
            return InvalidAction("Dismantle", "ShuttlePadTransit", {name: this.getName()});
          }
      }
    }
    return null;
  }

  function getCLID(): Int {
    return ent.b.$ShuttlePad.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@26323
    this.serialize(__ctx);
    // doSerialize@26408
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@26324
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$ShuttlePad.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@26325
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@26326
    this.clearReferences(mark);
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@26327
    this.unserialize(__ctx);
    // doUnserialize@26409
    doUnserialize(__ctx, this);
  }

  function __net_mark_padName(_: <none>): <none> {
    if (this.padName != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    return v;
  }

  function set_padName(_: <none>): <none> {
    if (this.padName != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    this.padName = v;
    return v;
  }

  function get_networkPropPadName(): Int {
    return 13;
  }

  function networkSetBitCond(_: Int) {
    if (b == 13) {
      // networkSetBit@5031
      this.networkSetBit(13);
    } else {
      // networkSetBitCond@26331
      this.networkSetBitCond(b);
    }
  }

  function rename(onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@26369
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
      // closure : <none>@28375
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
        this.__host.clients.array[0].ctx.addString(newName);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>));
      }
      return;
    }
    // rename__impl@26348
    var _v = this.rename__impl(newName);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@26332
    this.networkFlush(ctx);
    if (b1 && 8192 != 0) {
      // addString@5139
      ctx.addString(this.padName);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@26333
    this.networkSync(ctx);
    if (this.__bits1 && 8192 != 0) {
      this.__host.isSyncingProperty = 13;
      // getString@5142
      // set_padName@26360
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@26334
    var mask = this.getVisibilityMask(groups) || 8192;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (6 > __id) {
      // networkRPC@5795
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    if (__id == 6) {
      var newName = null;
      // getString@5142
      newName = __ctx.getString();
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
      // rename__impl@26348
      var result = this.rename__impl(newName);
      // beginRPCResult@5295
      __clientResult.beginRPCResult();
      // addBool@5126
      __ctx.addBool(result);
    } else {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Unknown RPC identifier " + __id)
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
    if (13 > id) {
      // networkGetName@26335
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "padName";
        return "rename";
    }
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(items: other, _: hl.types.ArrayObj) {
  if (items.1 != null) {
    if (reg1 == null) {
      items = _hx_new();
    }
    // append@21683
    append(items, items.1);
  }
  items.0(items);
}

static function <none>(shuttleItems: other, _: hl.types.ArrayObj) {
  // closure capture
  <construct0>().0 = shuttleItems.1;
  // closure capture
  <construct0>().1 = reg1;
  // closure : <none>@28374
  // _super_dismantle@26351
  shuttleItems.2._super_dismantle(shuttleItems.0, (items: other, _: hl.types.ArrayObj) -> {
    if (items.1 != null) {
      if (reg1 == null) {
        items = _hx_new();
      }
      // append@21683
      append(items, items.1);
    }
    items.0(items);
  });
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

