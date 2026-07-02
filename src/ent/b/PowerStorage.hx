// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.PowerStorage extends ent.b.BaseBuilding {
  var power: Float;
  var chargeMode: other;
  static var __clid: Int;

  static function __constructor__(base: ent.b.PowerStorage, kind: ent.SpaceBase, _: <none>) {
    this.chargeMode = [unknown enum variant];
    this.power = 0;
    // __constructor__@5800
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$PowerStorage) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.PowerStorage) {
    // addFloat@5124
    __ctx.addFloat(__this.power);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.PowerStorage) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_power@6596
  }

  function get_capacity(): Float {
    // getAttribute@5722
    return this.getAttribute("EnergyStockCapacity");
  }

  function getStorablePower(): Float {
    // getAttribute@5722
    return this.getAttribute("EnergyStockCapacity") - this.power;
  }

  function getConsumablePower(): Float {
    return this.power;
  }

  function storePower(_: Float): Float {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
    if (null) {
    }
    if (!false) {
      // check@14
      if (ent.$SpaceBase.check(this.parentState)) {
      }
      if (null != null) {
        // isOverBuildLimit@17170
      }
      if (null != null) {
      }
      if (null) {
      }
    }
    if (true) {
      return 0;
    }
    var newPower = this.power + value;
    // getAttribute@5722
    var max = newPower;
    max = this.getAttribute("EnergyStockCapacity");
    var effective = max - this.power;
    if (effective != 0) {
      this.chargeMode = [unknown enum variant];
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // set_power@6596
    }
    return effective;
  }

  function consumePower(_: Float): Float {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
    if (null) {
    }
    if (!false) {
      // check@14
      if (ent.$SpaceBase.check(this.parentState)) {
      }
      if (null != null) {
        // isOverBuildLimit@17170
      }
      if (null != null) {
      }
      if (null) {
      }
    }
    if (true) {
      return 0;
    }
    var newPower = this.power - value;
    var min = newPower;
    min = 0;
    var effective = this.power - min;
    if (effective != 0) {
      this.chargeMode = [unknown enum variant];
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // set_power@6596
    }
    return effective;
  }

  function addDebugHudInfo(_: ui.comp.hud.SpaceObjectHud): ui.comp.hud.SpaceObjectHud {
    // addDebugHudInfo@5720
    hud = this.addDebugHudInfo(hud);
    var powerText = new ui.comp.FmtText@1123(hud);
    // closure capture
    <construct0>().0 = powerText;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@28356
    // registerBind@8360
    hud.registerBind((_: other) -> {
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
    });
    return hud;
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
      // closure : <none>@28357
    }
    // getWindow@13701
    var currentWindow = get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.b.$PowerStorageView, null.<none>);
    if (currentWindow != null) {
      if (currentWindow != null) {
        if (currentWindow.parent != null) {
          currentWindow.parent.visible(currentWindow);
        }
      }
    }
  }

  function getCLID(): Int {
    return ent.b.$PowerStorage.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5777
    this.serialize(__ctx);
    // doSerialize@6603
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
    schema.isFinal = isClassFinal(ent.b.$PowerStorage.__clid);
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
    // set_power@6596
    this.chargeMode = [unknown enum variant];
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5782
    this.unserialize(__ctx);
    // doUnserialize@6604
    doUnserialize(__ctx, this);
  }

  function __net_mark_power(_: Float): Float {
    if (this.power != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    return v;
  }

  function set_power(_: Float): Float {
    if (this.power != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    this.power = v;
    return v;
  }

  function get_networkPropPower(): Int {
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
      // addFloat@5124
      ctx.addFloat(this.power);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5793
    this.networkSync(ctx);
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_power@6596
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
      return "power";
    }
    return null;
  }
}

static function <none>(_: other) {
  // ftos@618
  // __alloc__@16
  // __add__@21
  // set_text@8414
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

