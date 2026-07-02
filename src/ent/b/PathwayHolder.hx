// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$PathwayHolder extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: ent.b.PathwayHolder) {
    // getString@5142
    // set_holderName@5821
  }

  dynamic function doSerialize(__this: ent.b.PathwayHolder) {
    // addString@5139
    __ctx.addString(__this.holderName);
  }

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    this.available = false;
    // __constructor__@5800
    __constructor__(this, base, kind);
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // addPathwayHolder@17385
    null.sharedData.addPathwayHolder(this);
    // generateUniqueName@5801
    // set_holderName@5821
    // getClass@15771
    if (getClass(this) == ent.b.$PathwayHolder) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.PathwayHolder extends ent.b.BaseBuilding {
  var holderName: <none>;
  var available: Bool;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.PathwayHolder) {
    // getString@5142
    // set_holderName@5821
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.PathwayHolder) {
    // addString@5139
    __ctx.addString(__this.holderName);
  }

  static function __constructor__(base: ent.b.PathwayHolder, kind: ent.SpaceBase, _: <none>) {
    this.available = false;
    // __constructor__@5800
    __constructor__(this, base, kind);
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // addPathwayHolder@17385
    null.sharedData.addPathwayHolder(this);
    // generateUniqueName@5801
    // set_holderName@5821
    // getClass@15771
    if (getClass(this) == ent.b.$PathwayHolder) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function generateUniqueName(_: ent.SpaceBase): <none> {
    // getExistingNames@5802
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
      if (ent.b.$PathwayHolder.check(b)) {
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
      // closure : <none>@28353
    }
    // getWindow@13701
    var currentWindow = get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.b.$PathwayHolderView, null.<none>);
    if (currentWindow != null) {
      if (currentWindow != null) {
        if (currentWindow.parent != null) {
          currentWindow.parent.visible(currentWindow);
        }
      }
    }
  }

  function abandon() {
    this.available = false;
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // closure : <none>@28354
    // removePathwayHolder@17386
    null.sharedData.removePathwayHolder(this, () -> {
    });
    // abandon@5775
    this.abandon();
  }

  function dismantle(onDone: st.Player, _: Function) {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
    if (null) {
      // _super_dismantle@5807
      this._super_dismantle(p, onDone);
    } else {
      // setEnabled@5730
      this.setEnabled(false);
      // check@14
      if (ent.$SpaceBase.check(this.parentState)) {
      }
      // closure capture
      <construct0>().0 = p;
      // closure capture
      <construct0>().1 = onDone;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@28355
      // removePathwayHolder@17386
      null.sharedData.removePathwayHolder(this, (_: other) -> {
        // _super_dismantle@5807
        reg0.2._super_dismantle(reg0.0, reg0.1);
      });
    }
  }

  function _super_dismantle(onDone: st.Player, _: Function) {
    // dismantle@5770
    this.dismantle(p, onDone);
  }

  function serverRegularUpdate(_: Float) {
    var enoughPower = if (this.network == null) {
      false;
    } else {
      enoughPower = true;
      false;
    };
    if (enoughPower) {
      if (!this.available) {
        this.available = true;
        // check@14
        if (ent.$SpaceBase.check(this.parentState)) {
        }
        // setPathwayHolderAvailable@17388
        null.sharedData.setPathwayHolderAvailable(this, true);
      }
    } else {
      // setEnabled@5730
      this.setEnabled(false);
    }
  }

  function onDisabled() {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    if (null != null) {
    }
    if (null != null) {
      if (null) {
        return;
      }
    }
    this.available = false;
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // setPathwayHolderAvailable@17388
    null.sharedData.setPathwayHolderAvailable(this, false);
  }

  function canWork(): Bool {
    // canWork@5754
    if (!this.canWork()) {
      return false;
    }
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // getPathwayStatus@17387
    switch (null.sharedData.getPathwayStatus(this).constructorIndex) {
      case 0:
        return false;
        return false;
        return true;
    }
    return false;
  }

  function isPending(): Bool {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // getPathwayStatus@17387
    switch (null.sharedData.getPathwayStatus(this).constructorIndex) {
      case 0:
        return true;
        return true;
        return false;
    }
    return false;
  }

  function hasServerRegularUpdate(): Bool {
    return this.enabled;
  }

  function getCLID(): Int {
    return ent.b.$PathwayHolder.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5777
    this.serialize(__ctx);
    // doSerialize@11639
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5778
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$PathwayHolder.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5779
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5780
    this.clearReferences(mark);
  }

  function unserializeInit() {
    // unserializeInit@5781
    this.unserializeInit();
    this.available = false;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5782
    this.unserialize(__ctx);
    // doUnserialize@11640
    doUnserialize(__ctx, this);
  }

  function __net_mark_holderName(_: <none>): <none> {
    if (this.holderName != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    return v;
  }

  function set_holderName(_: <none>): <none> {
    if (this.holderName != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    this.holderName = v;
    return v;
  }

  function get_networkPropHolderName(): Int {
    return 12;
  }

  function networkSetBitCond(_: Int) {
    if (b == 12) {
      // networkSetBit@5031
      this.networkSetBit(12);
    } else {
      // networkSetBitCond@5789
      this.networkSetBitCond(b);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5792
    this.networkFlush(ctx);
    if (b1 && 4096 != 0) {
      // addString@5139
      ctx.addString(this.holderName);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5793
    this.networkSync(ctx);
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // getString@5142
      // set_holderName@5821
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5794
    var mask = this.getVisibilityMask(groups) || 4096;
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
    if (12 > id) {
      // networkGetName@5797
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    if (id == 12) {
      return "holderName";
    }
    return null;
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>() {}

static function <none>(_: other) {
  // _super_dismantle@5807
  reg0.2._super_dismantle(reg0.0, reg0.1);
}

