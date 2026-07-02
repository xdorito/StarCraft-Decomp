// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.Shield extends st.UnitSystem {
  var currentCharge: Float;
  var disrupted: Bool;
  var active: Bool;
  var isRegenerating: Bool;
  var maxCharge: Float;
  var damageNegation: Float;
  var regenDelay: Float;
  var regenSpeed: Float;
  var regenSpeedDeactivated: Float;
  var startRegenTime: Float;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.Shield) {
    // addFloat@5124
    __ctx.addFloat(__this.currentCharge);
    // addBool@5126
    __ctx.addBool(__this.disrupted);
    // addBool@5126
    __ctx.addBool(__this.active);
    if (!__ctx.forSave) {
      // addBool@5126
      __ctx.addBool(__this.isRegenerating);
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.Shield) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_currentCharge@10880
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_disrupted@10883
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_active@10886
    if (!__ctx.forSave) {
      reg6++;
      __ctx.inPos = reg6;
      // get@351
      if (__ctx.input.get(__ctx.inPos) != 0) {
      }
      // set_isRegenerating@10889
    }
  }

  static function __constructor__(unit: st.Shield, _: ent.Unit) {
    // __constructor__@10865
    __constructor__(this, unit);
    // getClass@15771
    if (getClass(this) == st.$Shield) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function initData() {
    // initData@5064
    this.initData();
    // getModule@10905
    var module = this.parentState.modules.getModule("Shield");
    if (module != null) {
      // getAttribute@10723
      this.maxCharge = module.getAttribute("ShieldMaxCharge");
      // getAttribute@10723
      this.damageNegation = module.getAttribute("DamageNegation");
      // getAttribute@10723
      this.regenDelay = module.getAttribute("RegenDelay");
      // getAttribute@10723
      this.regenSpeed = module.getAttribute("RegenSpeed");
      // getAttribute@10723
      this.regenSpeedDeactivated = module.getAttribute("RegenSpeedDeactivated");
    }
  }

  function onModelChanged() {
    // initData@10866
    this.initData();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // set_currentCharge@10880
    }
  }

  function absorbDamage(_: Float): Float {
    if (this.active) {
      if (!this.disrupted) {
        if (this.currentCharge > 0) {
        }
      }
    }
    return damage;
    var damageAfterNegate = 0;
    damageAfterNegate = damage - this.damageNegation;
    var remaining = this.currentCharge - damageAfterNegate;
    // set_currentCharge@10880
    if (this.currentCharge == 0) {
      // set_disrupted@10883
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    this.startRegenTime = get_value(st.$State.CURRENT_MODE).0.state.time + this.regenDelay;
    // set_isRegenerating@10889
    // syncServerUpdate@5086
    this.syncServerUpdate();
    return 0;
    return -reg8;
  }

  function setActive__impl(_: Bool) {
    if (this.active == value) {
      return;
    }
    // set_active@10886
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    this.startRegenTime = get_value(st.$State.CURRENT_MODE).0.state.time + this.regenDelay;
    // set_isRegenerating@10889
    // syncServerUpdate@5086
    this.syncServerUpdate();
  }

  function refreshRegenTime() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    this.startRegenTime = get_value(st.$State.CURRENT_MODE).0.state.time + this.regenDelay;
    // set_isRegenerating@10889
  }

  function hasServerUpdate(): Bool {
    return false;
  }

  function serverUpdate(_: Float) {
    if (!this.disrupted) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
    }
    if (true) {
      // set_isRegenerating@10889
      var speed = if (this.active) {
        this.regenSpeed;
      } else {
        this.regenSpeedDeactivated;
      };
    }
    // set_currentCharge@10880
    if (this.disrupted) {
      if (this.currentCharge == this.maxCharge) {
        // set_disrupted@10883
      }
    }
    // hasServerUpdate@10871
    if (!this.hasServerUpdate()) {
      // set_isRegenerating@10889
      // syncServerUpdate@5086
      this.syncServerUpdate();
    }
  }

  function getCLID(): Int {
    return st.$Shield.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@10900
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5040
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    if (!true) {
      // push@64
      // push@64
    }
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$Shield.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@10864
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5042
    this.clearReferences(mark);
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@10901
    doUnserialize(__ctx, this);
  }

  function __net_mark_currentCharge(_: Float): Float {
    if (this.currentCharge != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_currentCharge(_: Float): Float {
    if (this.currentCharge != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.currentCharge = v;
    return v;
  }

  function get_networkPropCurrentCharge(): Int {
    return 1;
  }

  function __net_mark_disrupted(_: Bool): Bool {
    if (this.disrupted != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    return v;
  }

  function set_disrupted(_: Bool): Bool {
    if (this.disrupted != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    this.disrupted = v;
    return v;
  }

  function get_networkPropDisrupted(): Int {
    return 2;
  }

  function __net_mark_active(_: Bool): Bool {
    if (this.active != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    return v;
  }

  function set_active(_: Bool): Bool {
    if (this.active != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    this.active = v;
    return v;
  }

  function get_networkPropActive(): Int {
    return 3;
  }

  function __net_mark_isRegenerating(_: Bool): Bool {
    if (this.isRegenerating != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
    }
    return v;
  }

  function set_isRegenerating(_: Bool): Bool {
    if (this.isRegenerating != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
    }
    this.isRegenerating = v;
    return v;
  }

  function get_networkPropIsRegenerating(): Int {
    return 4;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5046
        this.networkSetBitCond(b);
      case 1:
        // networkSetBit@5031
        this.networkSetBit(1);
      case 2:
        // networkSetBit@5031
        this.networkSetBit(2);
      case 3:
        // networkSetBit@5031
        this.networkSetBit(3);
      case 4:
        // networkSetBit@5031
        this.networkSetBit(4);
    }
  }

  function setActive(_: Bool) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10858
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@10899
        var fieldName = this.networkGetName(1, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 1);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null)) {
          continue;
        }
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(value);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null));
      }
      return;
    }
    // setActive__impl@10869
    this.setActive__impl(value);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@10861
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      // addFloat@5124
      ctx.addFloat(this.currentCharge);
    }
    if (b1 && 4 != 0) {
      // addBool@5126
      ctx.addBool(this.disrupted);
    }
    if (b1 && 8 != 0) {
      // addBool@5126
      ctx.addBool(this.active);
    }
    if (b1 && 16 != 0) {
      // addBool@5126
      ctx.addBool(this.isRegenerating);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@10862
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_currentCharge@10880
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_disrupted@10883
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_active@10886
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16 != 0) {
      this.__host.isSyncingProperty = 4;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_isRegenerating@10889
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@10863
    var mask = this.getVisibilityMask(groups) || 30;
    return mask;
  }

  function getNoSaveMask(): other {
    var mask = 0 << 32 || 16 && haxe._Int64.$Int64_Impl_.MASK;
    // getNoSaveMask@5050
    mask = mask || this.getNoSaveMask();
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (1 > __id) {
      // networkRPC@5103
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    if (__id == 1) {
      var value = null;
      reg6++;
      __ctx.inPos = reg6;
      // get@351
      if (__ctx.input.get(__ctx.inPos) != 0) {
      }
      value = false;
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
          // networkAllow@10858
        }
      }
      if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
        return false;
      }
      // setActive__impl@10869
      this.setActive__impl(value);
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
    // getRPCSchema@5104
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
    if (1 > id) {
      // networkGetName@5105
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "currentCharge";
        return "disrupted";
        return "active";
        return "isRegenerating";
        return "setActive";
    }
  }
}

class st.$Shield extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: st.Shield) {
    // addFloat@5124
    __ctx.addFloat(__this.currentCharge);
    // addBool@5126
    __ctx.addBool(__this.disrupted);
    // addBool@5126
    __ctx.addBool(__this.active);
    if (!__ctx.forSave) {
      // addBool@5126
      __ctx.addBool(__this.isRegenerating);
    }
  }

  dynamic function doUnserialize(__this: st.Shield) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_currentCharge@10880
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_disrupted@10883
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_active@10886
    if (!__ctx.forSave) {
      reg6++;
      __ctx.inPos = reg6;
      // get@351
      if (__ctx.input.get(__ctx.inPos) != 0) {
      }
      // set_isRegenerating@10889
    }
  }

  dynamic function __constructor__(_: ent.Unit) {
    // __constructor__@10865
    __constructor__(this, unit);
    // getClass@15771
    if (getClass(this) == st.$Shield) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

