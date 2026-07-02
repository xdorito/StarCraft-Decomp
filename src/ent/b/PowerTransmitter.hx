// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.PowerTransmitter extends ent.b.BaseBuilding {
  var target: ent.b.PowerTransmitter;
  var isImport: Bool;
  var amount: Int;
  static var __clid: Int;

  static function __constructor__(base: ent.b.PowerTransmitter, kind: ent.SpaceBase, _: <none>) {
    // __constructor__@5800
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$PowerTransmitter) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.PowerTransmitter) {
    // set_target@26041
    reg10++;
    __ctx.inPos = reg10;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_isImport@26044
    // getInt@5133
    // set_amount@26047
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.PowerTransmitter) {
    if (__this.target == null) {
    } else {
      if (__this.target. == null) {
        __this.target. = __this.target;
      }
    }
    __ctx.input(__this.target);
    // addBool@5126
    __ctx.addBool(__this.isImport);
    // addInt@5121
    __ctx.addInt(__this.amount);
  }

  function get_capacity(): Int {
    // getAttribute@5722
    return this.getAttribute("EnergyTransferCapacity");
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
      // closure : <none>@28358
    }
    // getWindow@13701
    var currentWindow = get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.b.$PowerTransmitterView, null.<none>);
    if (currentWindow != null) {
      if (currentWindow != null) {
        if (currentWindow.parent != null) {
          currentWindow.parent.visible(currentWindow);
        }
      }
    }
  }

  function getPowerProduction(): Float {
    if (this.target != null) {
    }
    if (!this.isImport) {
      return 0;
    }
    return this.amount;
  }

  function getPowerUsage(): Float {
    if (this.target != null) {
    }
    if (this.isImport) {
      return 0;
    }
    return this.amount;
  }

  function requiresEnergy(): Bool {
    if (this.target != null) {
      if (!this.isImport) {
      }
    }
    if (this.amount > 0) {
    }
    return false;
  }

  function produceEnergy(): Bool {
    if (this.target != null) {
      if (this.isImport) {
      }
    }
    if (this.amount > 0) {
    }
    return false;
  }

  function isValidTarget(player: ent.b.PowerTransmitter, _: st.Player): Bool {
    if (t == null) {
      return false;
    }
    if (t.target != null) {
      return false;
    }
    // check@14
    if (ent.$SpaceBase.check(t.parentState)) {
    }
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    if (null == null) {
      return false;
    }
    // get_system@5483
    // get_system@5483
    if (t.get_system() != this.get_system()) {
      return false;
    }
    // getBases@6909
    var bases = player.getBases(null);
    var found = false;
    while (bases.length > 0) {
      if (bases.length <= 0) {
        var b = null;
      }
      b = bases.array[0];
      0++;
      // check@14
      if (ent.$SpaceBase.check(t.parentState)) {
      }
      if (null == b) {
        found = true;
        break;
      }
    }
    if (!found) {
      return false;
    }
    return true;
  }

  function setTarget__impl(_: ent.b.PowerTransmitter): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    // allowConfig@5712
    if (!this.allowConfig(p)) {
      return false;
    }
    // isValidTarget@26029
    if (!this.isValidTarget(t, p)) {
      return false;
    }
    // set_target@26041
    // set_amount@26047
    // set_target@26041
    // set_isImport@26044
    // set_amount@26047
    return true;
  }

  function clearTarget__impl(): Bool {
    // getPlayer@5073
    // allowConfig@5712
    if (!this.allowConfig(this.getPlayer())) {
      return false;
    }
    if (this.target != null) {
      // set_target@26041
      // set_amount@26047
    }
    // set_target@26041
    // set_amount@26047
    return true;
  }

  function setFlux__impl(_: Bool): Bool {
    // getPlayer@5073
    // allowConfig@5712
    if (!this.allowConfig(this.getPlayer())) {
      return false;
    }
    if (this.target == null) {
      return false;
    }
    // set_isImport@26044
    // set_isImport@26044
    return true;
  }

  function setAmount__impl(_: Int): Bool {
    // getPlayer@5073
    // allowConfig@5712
    if (!this.allowConfig(this.getPlayer())) {
      return false;
    }
    if (this.target == null) {
      return false;
    }
    // getAttribute@5722
    // getAttribute@5722
    if (this.getAttribute("EnergyTransferCapacity") > this.target.getAttribute("EnergyTransferCapacity")) {
    }
    if (0 > amt) {
      amt = 0;
    } else {
      if (amt > this.getAttribute("EnergyTransferCapacity")) {
        amt = this.getAttribute("EnergyTransferCapacity");
      }
    }
    // set_amount@26047
    // set_amount@26047
    return true;
  }

  function getCLID(): Int {
    return ent.b.$PowerTransmitter.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5777
    this.serialize(__ctx);
    // doSerialize@26060
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5778
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$PowerTransmitter.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5779
    this.markReferences(mark, from);
    if (this.target != null) {
      // markReferences@26037
      this.target.markReferences(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5780
    this.clearReferences(mark);
    if (this.target != null) {
      if (this.target.__mark && -2147483648 != 0) {
        // set_target@26041
      } else {
        // clearReferences@26038
        this.target.clearReferences(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5782
    this.unserialize(__ctx);
    // doUnserialize@26061
    doUnserialize(__ctx, this);
  }

  function __net_mark_target(_: ent.b.PowerTransmitter): ent.b.PowerTransmitter {
    if (this.target != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    return v;
  }

  function set_target(_: ent.b.PowerTransmitter): ent.b.PowerTransmitter {
    if (this.target != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    this.target = v;
    return v;
  }

  function get_networkPropTarget(): Int {
    return 12;
  }

  function __net_mark_isImport(_: Bool): Bool {
    if (this.isImport != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    return v;
  }

  function set_isImport(_: Bool): Bool {
    if (this.isImport != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    this.isImport = v;
    return v;
  }

  function get_networkPropIsImport(): Int {
    return 13;
  }

  function __net_mark_amount(_: Int): Int {
    if (this.amount != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    return v;
  }

  function set_amount(_: Int): Int {
    if (this.amount != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    this.amount = v;
    return v;
  }

  function get_networkPropAmount(): Int {
    return 14;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5789
        this.networkSetBitCond(b);
      case 12:
        // networkSetBit@5031
        this.networkSetBit(12);
      case 13:
        // networkSetBit@5031
        this.networkSetBit(13);
      case 14:
        // networkSetBit@5031
        this.networkSetBit(14);
    }
  }

  function setTarget(onResult: ent.b.PowerTransmitter, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@26059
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
      // closure : <none>@28359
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
        if (t == null) {
        }
        if (t. == null) {
          t. = t;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(t);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>));
      }
      return;
    }
    // setTarget__impl@26030
    var _v = this.setTarget__impl(t);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function clearTarget(_: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 7, this.__host.self.ownerObject)) {
        // networkGetName@26059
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
      // closure : <none>@28360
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
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, onResult.<none>.<none>));
      }
      return;
    }
    // clearTarget__impl@26031
    var _v = this.clearTarget__impl();
    if (onResult != null) {
      onResult(_v);
    }
  }

  function setFlux(onResult: Bool, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 8, this.__host.self.ownerObject)) {
        // networkGetName@26059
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
      // closure : <none>@28361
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>)) {
          continue;
        }
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(b);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>));
      }
      return;
    }
    // setFlux__impl@26032
    var _v = this.setFlux__impl(b);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function setAmount(onResult: Int, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 9, this.__host.self.ownerObject)) {
        // networkGetName@26059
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
      // closure : <none>@28362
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 9, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(amt);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 9, onResult.<none>.<none>));
      }
      return;
    }
    // setAmount__impl@26033
    var _v = this.setAmount__impl(amt);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5792
    this.networkFlush(ctx);
    if (b1 && 4096 != 0) {
      if (this.target == null) {
      } else {
        if (this.target. == null) {
          this.target. = this.target;
        }
      }
      ctx.input(this.target);
    }
    if (b1 && 8192 != 0) {
      // addBool@5126
      ctx.addBool(this.isImport);
    }
    if (b1 && 16384 != 0) {
      // addInt@5121
      ctx.addInt(this.amount);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5793
    this.networkSync(ctx);
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // set_target@26041
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8192 != 0) {
      this.__host.isSyncingProperty = 13;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_isImport@26044
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16384 != 0) {
      this.__host.isSyncingProperty = 14;
      // getInt@5133
      // set_amount@26047
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5794
    var mask = this.getVisibilityMask(groups) || 28672;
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
        var t = null;
        // getRef@5162
        t = __ctx.getRef(ent.b.$PowerTransmitter, ent.b.$PowerTransmitter.__clid);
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
        // setTarget__impl@26030
        var result = this.setTarget__impl(t);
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
        // clearTarget__impl@26031
        result = this.clearTarget__impl();
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 8:
        var b = null;
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        b = false;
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
        // setFlux__impl@26032
        result = this.setFlux__impl(b);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 9:
        var amt = null;
        // getInt@5133
        amt = __ctx.getInt();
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
        // setAmount__impl@26033
        result = this.setAmount__impl(amt);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5796
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PSerializable("ent.b.PowerTransmitter");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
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
    if (12 > id) {
      // networkGetName@5797
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "target";
        return "isImport";
        return "amount";
        return "setTarget";
        return "clearTarget";
        return "setFlux";
        return "setAmount";
    }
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

